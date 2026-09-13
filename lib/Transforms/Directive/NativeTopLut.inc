// Native pre-HLS LUT accounting. Included by QoREstimation.cpp so the formal
// build and the isolated native replay use exactly the same implementation.
#include <map>
#include <set>
#include <cmath>
#include <algorithm>
#include <tuple>

namespace mlir { namespace scalehls {
namespace {
struct LutValueLess { bool operator()(Value a,Value c) const {
  return std::less<const void*>()(a.getAsOpaquePointer(),c.getAsOpaquePointer());
}};
struct LutAccessLess { bool operator()(const std::pair<int,Value>& a,const std::pair<int,Value>& c) const {
  return a.first!=c.first ? a.first<c.first : LutValueLess()(a.second,c.second);
}};
int64_t lutBits(int64_t n) {
  int64_t b=0; do {++b;n>>=1;} while(n>0);return b;
}
StringRef lutOpName(Operation *op) {
  if(isa<arith::AddFOp>(op))return "fadd";
  if(isa<arith::SubFOp>(op))return "fsub";
  if(isa<arith::MulFOp>(op))return "fmul";
  if(isa<arith::DivFOp>(op))return "fdiv";
  if(isa<arith::CmpFOp>(op))return "fcmp";
  if(isa<math::ExpOp>(op))return "fexp";
  return "";
}
}
void estimateNativeTopLut(FuncOp f, llvm::json::Object *config) {
  Builder b(f);SmallVector<NamedAttribute,16> components,features;
  SmallVector<Attribute,16> gaps,regionAttrs,memoryAttrs,bindingAttrs,assumptions,portScheduleAttrs,selectorAttrs;
  auto gap=[&](StringRef why){gaps.push_back(b.getStringAttr(why));};
  auto usage=config ? config->getObject("lut_usage") : nullptr;
  if(!config || config->getString("board").getValueOr("")!="xc7a100t-csg324-1" ||
     config->getString("frequency").getValueOr("")!="100MHz")
    gap("component_calibration_target_or_clock_mismatch");
  auto coeff=config ? config->getObject("lut_struct_coeffs") : nullptr;
  auto cost=[&](StringRef key)->double {
    if(!usage){gap("missing_lut_usage");return 0;}
    auto x=usage->getNumber(key);
    // Existing frozen floating-point subtract/add implementation alias.
    if(!x && key=="fsub") x=usage->getNumber("fadd");
    if(!x||*x<0){gap(("missing_cost_"+key).str());return 0;}
    return *x;
  };
  double ctrl=0,mem=0;
  if(coeff && coeff->getNumber("c_ctrl") && coeff->getNumber("c_mem")) {
    ctrl=*coeff->getNumber("c_ctrl");mem=*coeff->getNumber("c_mem");
  } else gap("missing_structural_calibration");
  // Stable owner identities are lexical pipeline-loop indices. Nonpipeline
  // arithmetic remains in the explicit root domain; no last-stage II state.
  std::map<Operation*,int> ownerIds,nonpipelineMemoryOwnerIds;std::map<int,int64_t> ownerII;
  ownerIds[f.getOperation()]=0;ownerII[0]=1;
  int pipelineCount=0,loopCount=0;int64_t loopCounterBits=0;
  f.walk([&](AffineForOp l){
    ++loopCount;
    nonpipelineMemoryOwnerIds[l.getOperation()]=-loopCount;
    if(l.hasConstantLowerBound() && l.hasConstantUpperBound())
      loopCounterBits+=lutBits(std::max<int64_t>(1,l.getConstantUpperBound()-l.getConstantLowerBound()));
    else gap("dynamic_loop_bounds");
    auto d=getLoopDirective(l);
    if(d && d.getPipeline()) {ownerIds[l]=++pipelineCount;ownerII[pipelineCount]=std::max<int64_t>(1,d.getTargetII());}
    if(d && d.getDataflow())gap("dataflow_ownership_not_modelled");
  });
  auto owner=[&](Operation *op){
    for(Operation *p=op->getParentOp();p;p=p->getParentOp()) {
      if(ownerIds.count(p))return ownerIds[p];
    }
    return 0;
  };
  auto memoryOwner=[&](Operation *op,int pipelineOwner) {
    if(pipelineOwner>0)return pipelineOwner;
    for(Operation *p=op->getParentOp();p;p=p->getParentOp())
      if(nonpipelineMemoryOwnerIds.count(p))return nonpipelineMemoryOwnerIds[p];
    return 0;
  };
  // Resource-only serial allocation plan. Non-pipelined loops are distinct
  // clients, not one fictitious root loop issuing all operations together.
  // Reuse is a calibrated model rule for this sequential, inlined code class;
  // it is not a claim about a guaranteed physical Vitis binding.
  auto arithmeticOwner=[&](Operation *op) {
    int id=owner(op);
    if(id==0)id=memoryOwner(op,id);
    if(!ownerII.count(id))ownerII[id]=1;
    return id;
  };
  bool sequentialBindingClass=true;
  if(auto d=getFuncDirective(f))if(d.getDataflow()||d.getPipeline())sequentialBindingClass=false;
  f.walk([&](Operation *op){
    if(isa<func::CallOp,AffineParallelOp>(op))sequentialBindingClass=false;
    if(auto l=dyn_cast<AffineForOp>(op)) if(auto d=getLoopDirective(l)) {
      if(d.getDataflow())sequentialBindingClass=false;
      if(d.getPipeline())for(auto p=l->getParentOp();p&&p!=f.getOperation();p=p->getParentOp())
        if(auto parent=dyn_cast<AffineForOp>(p))if(auto pd=getLoopDirective(parent))
          if(pd.getPipeline())sequentialBindingClass=false;
    }
  });
  std::map<int,std::map<std::string,int64_t>> raw;
  std::map<Value,int64_t,LutValueLess> banks;std::map<Value,unsigned,LutValueLess> stableMemoryIds;
  std::map<Value,std::set<int>,LutValueLess> readOwners,writeOwners;
  std::map<std::pair<int,Value>,int64_t,LutAccessLess> reads,writes,muxWidths;
  std::map<std::pair<int,Value>,std::set<std::string>,LutAccessLess> readExpressions;
  std::map<int,int64_t> regionCounterBits;
  std::set<Operation*> outlinedPipelineLoops;
  struct PortDemand { std::set<std::string> reads; int64_t writes=0; };
  // Pre-HLS scheduled access demand, indexed by memory/bank/client/cycle.
  // This is separately observable before replacing any union-port rule.
  std::map<std::tuple<unsigned,int64_t,int,int64_t>,PortDemand> portDemands;
  for(auto &item:ownerIds) if(item.second>0) {
    auto l=cast<AffineForOp>(item.first);int64_t bits=0;
    while(l) {
      outlinedPipelineLoops.insert(l.getOperation());
      if(l.hasConstantLowerBound()&&l.hasConstantUpperBound())
        bits+=lutBits(std::max<int64_t>(1,l.getConstantUpperBound()-l.getConstantLowerBound()));
      auto p=dyn_cast_or_null<AffineForOp>(l->getParentOp());if(!p)break;
      unsigned children=0;for(auto &op:*p.getBody())if(isa<AffineForOp>(op))++children;
      if(children!=1)break;l=p;
    }
    regionCounterBits[item.second]=bits;
  }
  int64_t scalarBits=0,integerOps=0,selectBits=0,unknownOps=0,maxOps=0;
  for(auto a:f.getArguments()) {
    if(auto t=a.getType().dyn_cast<MemRefType>()) {
      if(!t.hasStaticShape()){gap("dynamic_memory_shape");continue;}
      banks[a]=std::max<int64_t>(1,getPartitionFactors(t));
      stableMemoryIds[a]=stableMemoryIds.size();
    } else if(a.getType().isIntOrFloat()) scalarBits+=a.getType().getIntOrFloatBitWidth();
    else gap("unsupported_scalar_interface");
  }
  f.walk([&](Operation *op){
    if(op==f.getOperation())return;
    StringRef key=lutOpName(op);int id=owner(op);
    if(!key.empty()) {
      if(op->getNumOperands()==0 || !op->getOperand(0).getType().isF32())
        gap("floating_operator_precision_not_calibrated");
      ++raw[arithmeticOwner(op)][key.str()];return;
    }
    if(op->getName().getStringRef()=="arith.maxf") {
      // The translator emits generic max(lhs,rhs), including a runtime scalar
      // rhs in the fixed network. Do not assume a ReLU zero specialization.
      ++maxOps;selectBits+=op->getResult(0).getType().getIntOrFloatBitWidth();
      if(!op->getResult(0).getType().isF32())gap("maxf_precision_not_calibrated");
      ++raw[arithmeticOwner(op)]["fcmp"];return;
    }
    if(isa<AffineLoadOp,AffineStoreOp>(op)) {
      MemRefAccess a(op);auto t=a.memref.getType().cast<MemRefType>();
      if(!banks.count(a.memref)) {
        banks[a.memref]=std::max<int64_t>(1,getPartitionFactors(t));
        stableMemoryIds[a.memref]=stableMemoryIds.size();
        gap("internal_storage_mapping_not_modelled");
      }
      auto k=std::make_pair(id,a.memref);
      std::string accessExpression;
      if(auto load=dyn_cast<AffineLoadOp>(op)) {
        ++reads[k];readOwners[a.memref].insert(memoryOwner(op,id));
        auto map=load.getAffineMap();SmallVector<Value,8> operands(load.getMapOperands());
        fullyComposeAffineMapAndOperands(&map,&operands);
        canonicalizeMapAndOperands(&map,&operands);map=simplifyAffineMap(map);
        std::string key;llvm::raw_string_ostream os(key);os<<map;
        for(auto operand:operands)os<<"/"<<operand.getAsOpaquePointer();os.flush();
        accessExpression=key;
        readExpressions[k].insert(key);
      }
      else {++writes[k];writeOwners[a.memref].insert(memoryOwner(op,id));}
      if(auto m=op->getAttrOfType<IntegerAttr>("max_mux_size")) {
        // Record a demand, not a physical instance: accesses may share ports.
        muxWidths[k]=std::max(muxWidths[k],m.getInt());
      }
      SmallVector<int64_t,8> factors;getPartitionFactors(t,&factors);
      auto indices=op->getAttrOfType<ArrayAttr>("partition_indices");
      std::vector<int64_t> touched{0};
      for(unsigned dim=0;dim<factors.size();++dim) {
        int64_t fixed=-1;
        if(indices&&dim<indices.size())fixed=indices[dim].cast<IntegerAttr>().getInt();
        std::vector<int64_t> next;
        for(auto base:touched)for(int64_t bank=0;bank<factors[dim];++bank)
          if(fixed<0||fixed==bank)next.push_back(base*factors[dim]+bank);
        touched=std::move(next);
      }
      int client=memoryOwner(op,id);int64_t cycle=0;
      if(auto timing=getTiming(op))cycle=timing.getBegin();
      if(id>0)cycle%=ownerII[id];
      for(auto bank:touched) {
        auto &d=portDemands[{stableMemoryIds[a.memref],bank,client,cycle}];
        if(isa<AffineLoadOp>(op))d.reads.insert(accessExpression);else ++d.writes;
      }
      return;
    }
    if(isa<arith::SelectOp>(op)) {auto t=op->getResult(0).getType();if(t.isIntOrFloat())selectBits+=t.getIntOrFloatBitWidth();return;}
    if(isa<arith::AddIOp,arith::SubIOp,arith::MulIOp,arith::CmpIOp,arith::AndIOp,arith::OrIOp,arith::XOrIOp>(op)){++integerOps;return;}
    auto n=op->getName().getStringRef();
    if(n=="affine.for"||n=="affine.yield"||n=="affine.apply"||n=="arith.constant"||n=="arith.index_cast"||n=="func.return")return;
    if(n=="affine.if"||n=="scf.if"||n=="scf.yield"){gap("conditional_control_not_modelled");return;}
    ++unknownOps;gap(("unsupported_operation_"+n).str());
  });
  double independentOps=0,peakOps=0,nativePoolOps=0;
  double calibratedPipeline=0;
  std::map<std::string,int64_t> peak;std::map<std::string,std::map<int,int64_t>> operatorUsers;
  for(const auto &r:raw) {
    double value=0;SmallVector<NamedAttribute,8> ops;
    for(const auto &kv:r.second){int64_t units=(kv.second+ownerII[r.first]-1)/ownerII[r.first];
      peak[kv.first]=std::max(peak[kv.first],units);value+=units*cost(kv.first);
      operatorUsers[kv.first][r.first]=units;
      ops.push_back(b.getNamedAttr(kv.first,b.getI64IntegerAttr(units)));}
    independentOps+=value;
    int64_t nr=0,nw=0,uniqueReads=0;
    for(auto &access:reads)if(access.first.first==r.first) {
      nr+=access.second;
      uniqueReads+=writes[access.first] ? access.second : readExpressions[access.first].size();
    }
    for(auto &access:writes)if(access.first.first==r.first)nw+=access.second;
    if(r.first>0)
      calibratedPipeline+=20.05185853785098*(uniqueReads+nw)+44.33210675907817*regionCounterBits[r.first];
    regionAttrs.push_back(b.getDictionaryAttr({b.getNamedAttr("owner_id",b.getI64IntegerAttr(r.first)),b.getNamedAttr("requested_ii",b.getI64IntegerAttr(ownerII[r.first])),b.getNamedAttr("read_ops",b.getI64IntegerAttr(nr)),b.getNamedAttr("unique_read_ops",b.getI64IntegerAttr(uniqueReads)),b.getNamedAttr("counter_bits",b.getI64IntegerAttr(regionCounterBits[r.first])),b.getNamedAttr("write_ops",b.getI64IntegerAttr(nw)),b.getNamedAttr("operator_units",b.getDictionaryAttr(ops)),b.getNamedAttr("lut",b.getF64FloatAttr(value))}));
  }
  for(auto &kv:peak)peakOps+=kv.second*cost(kv.first);
  if(auto pool=f->getAttrOfType<DictionaryAttr>("native_operator_pool")) {
    std::map<std::string,int64_t> allocated;
    for(auto kv:pool)allocated[kv.getName().strref().str()]=kv.getValue().cast<IntegerAttr>().getInt();
    // maxf was absent from the legacy DSP scheduler. Extend only the LUT
    // binding plan: distinct sequential max clients share a compare class;
    // simultaneously materialized lanes within a pipeline are retained.
    if(maxOps)allocated["fcmp"]=std::max(allocated["fcmp"],peak["fcmp"]);
    for(auto &kv:allocated) {
      nativePoolOps+=kv.second*cost(kv.first);
      SmallVector<Attribute,16> clients;
      for(auto &u:operatorUsers[kv.first])clients.push_back(b.getI64IntegerAttr(u.first));
      int64_t shared=0;std::map<int,int64_t> privateUnits;
      for(int64_t lane=0;lane<kv.second;++lane) {
        int ownerCount=0,lastOwner=0;
        for(auto &u:operatorUsers[kv.first])if(u.second>lane){++ownerCount;lastOwner=u.first;}
        if(ownerCount>1)++shared;else if(ownerCount==1)++privateUnits[lastOwner];
      }
      SmallVector<Attribute,16> exclusive;
      for(auto &u:privateUnits)exclusive.push_back(b.getDictionaryAttr({
        b.getNamedAttr("owner_id",b.getI64IntegerAttr(u.first)),b.getNamedAttr("units",b.getI64IntegerAttr(u.second))}));
      if(kv.second<peak[kv.first])gap("native_pool_below_explicit_region_demand");
      bindingAttrs.push_back(b.getDictionaryAttr({
        b.getNamedAttr("operator",b.getStringAttr(kv.first)),
        b.getNamedAttr("units",b.getI64IntegerAttr(kv.second)),
        b.getNamedAttr("client_regions",b.getArrayAttr(clients)),
        b.getNamedAttr("shared_units",b.getI64IntegerAttr(shared)),
        b.getNamedAttr("private_units",b.getArrayAttr(exclusive)),
        b.getNamedAttr("policy",b.getStringAttr("native_scheduled_serial_pool_with_explicit_max_clients"))}));
    }
  } else {gap("native_schedule_operator_pool_missing");nativePoolOps=peakOps;}
  // Explicit endpoints: an array argument represents external storage, not
  // LUT RAM. Count its bank-side control and cross-owner port steering once.
  double endpoints=0,portMux=0,dynamicMux=0;int64_t bankTotal=0;
  for(auto &kv:banks){Value v=kv.first;auto t=v.getType().cast<MemRefType>();
    int64_t nb=kv.second,width=t.getElementTypeBitWidth();bankTotal+=nb;
    int64_t nr=readOwners[v].size(),nw=writeOwners[v].size();
    endpoints+=nb*((nr?1:0)+(nw?1:0));
    // Read and write clients share ADDRESS and ENABLE, not separate address
    // networks. In particular one writer plus one reader is a two-client
    // port, even though neither the read-only nor write-only count exceeds 1.
    // Model the formal HLS selector class (4*fanin+1 for <=16 inputs), not a
    // post-route LUT6 width estimate. Default/idle is an additional input.
    std::set<int> portOwners=readOwners[v];
    portOwners.insert(writeOwners[v].begin(),writeOwners[v].end());
    int64_t clients=portOwners.size();
    int64_t address=lutBits(std::max<int64_t>(1,t.getNumElements()/nb)-1);
    double addressAndEnable=0,writeEnable=0,writeData=0;
    if(clients>1) {
      if(clients+1>16)gap("shared_memory_port_fanin_not_calibrated");
      addressAndEnable=2*(4*(clients+1)+1);
      if(nw)writeEnable=4*(nw+1)+1;
      if(nw>1)writeData=4*(nw+1)+1;
      portMux+=nb*(addressAndEnable+writeEnable+writeData);
    }
    memoryAttrs.push_back(b.getDictionaryAttr({b.getNamedAttr("memory_id",b.getI64IntegerAttr(stableMemoryIds[v])),b.getNamedAttr("banks",b.getI64IntegerAttr(nb)),b.getNamedAttr("read_owners",b.getI64IntegerAttr(nr)),b.getNamedAttr("write_owners",b.getI64IntegerAttr(nw)),b.getNamedAttr("port_owners",b.getI64IntegerAttr(clients)),b.getNamedAttr("address_enable_selector_lut_per_bank",b.getF64FloatAttr(addressAndEnable)),b.getNamedAttr("write_enable_selector_lut_per_bank",b.getF64FloatAttr(writeEnable)),b.getNamedAttr("write_data_selector_lut_per_bank",b.getF64FloatAttr(writeData)),b.getNamedAttr("element_bits",b.getI64IntegerAttr(width)),b.getNamedAttr("address_bits",b.getI64IntegerAttr(address))}));
  }
  for(auto &kv:muxWidths) {
    auto key=kv.first;auto t=key.second.getType().cast<MemRefType>();
    int64_t ports=std::min(banks[key.second],(reads[key]+ownerII[key.first]-1)/ownerII[key.first]);
    // Component calibration, not application-total fitting: mem_P{1,2,4,8,
    // 16,32} has P output selectors. Dividing its recorded LUT by P yields
    // {0,9,17,33,65,148} LUT per 32-bit selector. Keep the measured P32 corner;
    // do not extrapolate the low-fanin formula across it.
    double one=0;int64_t n=kv.second;
    if(t.getElementTypeBitWidth()!=32) {gap("read_mux_width_not_calibrated");one=t.getElementTypeBitWidth()*((std::max<int64_t>(0,n-1)+2)/3);}
    else if(n<=1)one=0;
    else if(n<=16)one=4*n+1;
    else if(n==32)one=148;
    else {gap("read_mux_fanin_not_calibrated");one=32*((n-1+2)/3);}
    dynamicMux+=ports*one;
    selectorAttrs.push_back(b.getDictionaryAttr({
      b.getNamedAttr("owner_id",b.getI64IntegerAttr(key.first)),
      b.getNamedAttr("memory_id",b.getI64IntegerAttr(stableMemoryIds[key.second])),
      b.getNamedAttr("selectors",b.getI64IntegerAttr(ports)),
      b.getNamedAttr("fanin",b.getI64IntegerAttr(n)),
      b.getNamedAttr("lut",b.getF64FloatAttr(ports*one))}));
  }
  // Coverage and binding fidelity are different. Every client is now assigned
  // to an explicit serial pool or private per-region read selector. Validate
  // the source class, retain the binding hypothesis in exported provenance,
  // and fail coverage for concurrency/calls/nested pipelines, not merely for
  // having several modeled clients. No HLS response is read by this routine.
  if(!sequentialBindingClass)gap("operator_ownership_class_not_supported");
  if(pipelineCount==0&&loopCount)gap("standalone_nonpipeline_control_class_not_calibrated");
  if(integerOps)gap("integer_datapath_class_not_calibrated");
  if(raw.size()>1)assumptions.push_back(b.getStringAttr("sequential_inlined_operator_sharing_is_a_calibrated_prediction_not_binding_guarantee"));
  if(dynamicMux && pipelineCount>1)assumptions.push_back(b.getStringAttr("outlined_pipeline_read_selectors_are_private_root_memory_clients_share_external_ports"));
  // Developed from separately identifiable AXI-Lite submodule rows, not
  // application totals: no scalar=40; one 32-bit scalar=104; two=168 LUT.
  // 32-bit scalar register read/write decode adds two LUT per bit.
  // This coefficient is explicitly development evidence, not fresh validation.
  double interfaceLut=40+2*scalarBits;
  if(scalarBits%32)gap("non_word_scalar_interface_not_calibrated");
  if(maxOps)assumptions.push_back(b.getStringAttr("generic_max_compare_select_no_constant_zero_specialization_no_DSP_or_II_change"));
  // Exclusive nonprimitive pipeline component: replaces, rather than adds to,
  // the legacy per-stage/controller and pipeline endpoint estimates. Two
  // nonnegative coefficients come from 19 exact mapped child reports; this
  // is declared development calibration and is not independent validation.
  // Pure copy pipelines have no arithmetic entry in raw: count them too.
  for(auto &id:ownerII) if(id.first>0 && !raw.count(id.first)) {
    int64_t io=0;
    for(auto &a:reads)if(a.first.first==id.first)io+=writes[a.first]?a.second:readExpressions[a.first].size();
    for(auto &a:writes)if(a.first.first==id.first)io+=a.second;
    calibratedPipeline+=20.05185853785098*io+44.33210675907817*regionCounterBits[id.first];
  }
  int64_t containedBits=0;for(auto &r:regionCounterBits)containedBits+=r.second;
  double controller=calibratedPipeline+1.5*std::max<int64_t>(0,loopCounterBits-containedBits);
  // Nonpipeline endpoints are outside the pipeline calibration target.
  double rootEndpoints=0;
  for(auto &a:banks) {
    bool rootRead=false,rootWrite=false;
    for(auto id:readOwners[a.first])rootRead|=id<=0;
    for(auto id:writeOwners[a.first])rootWrite|=id<=0;
    rootEndpoints+=a.second*(int(rootRead)+int(rootWrite));
  }
  double memControl=mem*rootEndpoints;
  double operatorSteering=0;
  for(auto &u:operatorUsers) if(u.second.size()>1) {
    for(int64_t lane=0;lane<peak[u.first];++lane) {
      unsigned users=0;for(auto &r:u.second)users+=r.second>lane;
      if(users<=1)continue;
      auto fanin=users+1; // idle/default input is part of the generated selector
      if(fanin>16)gap("operator_steering_fanin_not_calibrated");
      // HLS report-estimator mux cost is calibrated for this formal tool's
      // selector template, including CE and two operand selectors. It must
      // not be described as post-route LUT6 area. Per-lane active owners avoid
      // charging low-II lanes for stages which cannot use those units.
      operatorSteering+=3*(4*fanin+1);
    }
  }
  double integerLogic=integerOps*16+selectBits;
  // Explicit orchestration outside the exclusive pipeline component target.
  // A modeled outlined region contributes an activation/wait pair; each
  // remaining nonempty loop adds loop control and a counter-hold selector.
  // The 2:1 selector cost (9) and fan-in law (4*n+1) are the existing formal
  // HLS mux-template calibration, not a fitted whole-program correction.
  // These components replace an omission; they do not replace the arithmetic
  // loop-counter expression cost already represented by 1.5*counter_bits.
  int64_t orchestrationLoops=0;
  f.walk([&](AffineForOp loop) {
    if(outlinedPipelineLoops.count(loop.getOperation())||owner(loop)>0)return;
    bool observable=false;
    loop.walk([&](Operation *op){observable|=isa<AffineStoreOp,func::CallOp>(op);});
    if(observable)++orchestrationLoops;
  });
  int64_t activationStates=pipelineCount>1 ? 1+2*(pipelineCount+orchestrationLoops) : 0;
  double globalActivation=activationStates ? 4*activationStates+1 : 0;
  double globalCounterHold=pipelineCount>1 ? 9*orchestrationLoops : 0;
  struct PortClients { std::set<int> read[2],write[2]; int64_t overflow=0; };
  std::map<std::pair<unsigned,int64_t>,PortClients> plannedPorts;
  for(auto &kv:portDemands) {
    auto memory=std::get<0>(kv.first);auto bank=std::get<1>(kv.first);auto client=std::get<2>(kv.first);
    auto &p=plannedPorts[{memory,bank}];auto &d=kv.second;
    int64_t nw=d.writes,nr=d.reads.size();
    if(nw+nr>2)++p.overflow;
    for(int64_t i=0;i<std::min<int64_t>(2,nw);++i)p.write[i].insert(client);
    for(int64_t i=0;i<std::min<int64_t>(2-nw,nr);++i)p.read[nw+i].insert(client);
  }
  std::map<unsigned,double> phaseMux,secondaryEnable;std::map<unsigned,int64_t> secondPorts,overflows;
  for(auto &item:plannedPorts) {
    auto memid=item.first.first;auto &p=item.second;
    secondPorts[memid]+=!p.read[1].empty()||!p.write[1].empty();overflows[memid]+=p.overflow;
    for(unsigned port=0;port<2;++port) {
      auto clients=p.read[port];clients.insert(p.write[port].begin(),p.write[port].end());
      auto n=clients.size(),nw=p.write[port].size();
      if(n>1)phaseMux[memid]+=2*(4*(n+1)+1)+(nw?4*(nw+1)+1:0)+(nw>1?4*(nw+1)+1:0);
      // A private secondary read port still requires activation gating when
      // its stage is entered from an outer orchestration loop. This is an
      // enable/idle selector, separate from an address/data ownership mux.
      // A flat sequence has no such outer-loop gate. Model this with the
      // existing 2:1 HLS selector cost, not an application correction.
      if(port==1&&n==1&&nw==0&&orchestrationLoops>0)secondaryEnable[memid]+=9;
    }
  }
  for(auto &m:stableMemoryIds)portScheduleAttrs.push_back(b.getDictionaryAttr({
    b.getNamedAttr("memory_id",b.getI64IntegerAttr(m.second)),
    b.getNamedAttr("second_port_banks",b.getI64IntegerAttr(secondPorts[m.second])),
    b.getNamedAttr("phase_overflow_slots",b.getI64IntegerAttr(overflows[m.second])),
    b.getNamedAttr("phase_port_mux_lut",b.getF64FloatAttr(phaseMux[m.second])),
    b.getNamedAttr("secondary_read_enable_lut",b.getF64FloatAttr(secondaryEnable[m.second]))}));
  double scheduledPortMux=0,secondaryReadEnable=0;
  for(auto &m:phaseMux)scheduledPortMux+=m.second;
  for(auto &m:secondaryEnable)secondaryReadEnable+=m.second;
  for(auto &m:overflows)if(m.second)gap("predicted_memory_phase_exceeds_dual_port_model");
  double total=nativePoolOps+controller+memControl+scheduledPortMux+secondaryReadEnable+dynamicMux+integerLogic+interfaceLut+operatorSteering+globalActivation+globalCounterHold;
  auto component=[&](StringRef k,double x){components.push_back(b.getNamedAttr(k,b.getF64FloatAttr(x)));};
  component("primitive_independent",independentOps);component("primitive_shared_scenario",peakOps);
  component("primitive_native_schedule_pool",nativePoolOps);component("axi_lite_interface",interfaceLut);
  component("shared_operator_input_steering",operatorSteering);
  component("global_activation_fsm",globalActivation);component("global_counter_hold_mux",globalCounterHold);
  component("legacy_controller_diagnostic",ctrl*pipelineCount+1.5*loopCounterBits);
  component("legacy_endpoint_diagnostic",mem*endpoints);
  component("pipeline_and_loop_control",controller);component("memory_endpoint_control",memControl);
  component("cross_owner_port_union_diagnostic",portMux);
  component("cross_owner_port_mux",scheduledPortMux);component("secondary_read_enable_mux",secondaryReadEnable);
  component("dynamic_read_mux",dynamicMux);component("integer_and_select",integerLogic);
  auto feature=[&](StringRef k,int64_t x){features.push_back(b.getNamedAttr(k,b.getI64IntegerAttr(x)));};
  feature("pipeline_regions",pipelineCount);feature("loops",loopCount);feature("counter_bits",loopCounterBits);feature("array_banks",bankTotal);feature("scalar_bits",scalarBits);feature("integer_ops",integerOps);feature("select_bits",selectBits);feature("unknown_ops",unknownOps);feature("maxf_ops",maxOps);
  feature("orchestration_loops",orchestrationLoops);feature("modelled_activation_states",activationStates);
  f->setAttr("native_lut_top",b.getI64IntegerAttr(static_cast<int64_t>(std::ceil(total))));
  f->setAttr("native_lut_complete",b.getBoolAttr(gaps.empty()));
  f->setAttr("native_lut_components",b.getDictionaryAttr(components));
  f->setAttr("native_lut_features",b.getDictionaryAttr(features));
  f->setAttr("native_lut_regions",b.getArrayAttr(regionAttrs));
  f->setAttr("native_lut_memories",b.getArrayAttr(memoryAttrs));
  f->setAttr("native_lut_bindings",b.getArrayAttr(bindingAttrs));
  f->setAttr("native_lut_binding_assumptions",b.getArrayAttr(assumptions));
  f->setAttr("native_lut_binding_hardware_verified",b.getBoolAttr(false));
  f->setAttr("native_lut_port_schedule_diagnostic",b.getArrayAttr(portScheduleAttrs));
  f->setAttr("native_lut_port_plan",b.getArrayAttr(portScheduleAttrs));
  f->setAttr("native_lut_read_selectors",b.getArrayAttr(selectorAttrs));
  f->setAttr("native_lut_gaps",b.getArrayAttr(gaps));
  f->setAttr("native_lut_semantics",b.getStringAttr(gaps.empty()
      ? "top_scope_count_estimate_under_declared_component_model"
      : "conditional_top_transfer_estimate_not_complete_count"));
}
}} // namespace mlir::scalehls
