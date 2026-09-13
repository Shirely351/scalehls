// Native pre-HLS LUT accounting. Included by QoREstimation.cpp so the formal
// build and the isolated native replay use exactly the same implementation.
#include <map>
#include <set>
#include <cmath>
#include <algorithm>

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
  SmallVector<Attribute,16> gaps,regionAttrs,memoryAttrs;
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
  std::map<int,std::map<std::string,int64_t>> raw;
  std::map<Value,int64_t,LutValueLess> banks;std::map<Value,unsigned,LutValueLess> stableMemoryIds;
  std::map<Value,std::set<int>,LutValueLess> readOwners,writeOwners;
  std::map<std::pair<int,Value>,int64_t,LutAccessLess> reads,writes,muxWidths;
  std::map<std::pair<int,Value>,std::set<std::string>,LutAccessLess> readExpressions;
  std::map<int,int64_t> regionCounterBits;
  for(auto &item:ownerIds) if(item.second>0) {
    auto l=cast<AffineForOp>(item.first);int64_t bits=0;
    while(l) {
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
      ++raw[id][key.str()];return;
    }
    if(op->getName().getStringRef()=="arith.maxf") {
      // maxf is compare-and-select, not an uncounted free operation. The
      // NaN/constant-zero lowering remains a separately recorded assumption.
      ++maxOps;selectBits+=op->getResult(0).getType().getIntOrFloatBitWidth();
      if(!op->getResult(0).getType().isF32())gap("maxf_precision_not_calibrated");
      ++raw[id]["fcmp"];return;
    }
    if(isa<AffineLoadOp,AffineStoreOp>(op)) {
      MemRefAccess a(op);auto t=a.memref.getType().cast<MemRefType>();
      if(!banks.count(a.memref)) {
        banks[a.memref]=std::max<int64_t>(1,getPartitionFactors(t));
        stableMemoryIds[a.memref]=stableMemoryIds.size();
        gap("internal_storage_mapping_not_modelled");
      }
      auto k=std::make_pair(id,a.memref);
      if(auto load=dyn_cast<AffineLoadOp>(op)) {
        ++reads[k];readOwners[a.memref].insert(memoryOwner(op,id));
        auto map=load.getAffineMap();SmallVector<Value,8> operands(load.getMapOperands());
        fullyComposeAffineMapAndOperands(&map,&operands);
        canonicalizeMapAndOperands(&map,&operands);map=simplifyAffineMap(map);
        std::string key;llvm::raw_string_ostream os(key);os<<map;
        for(auto operand:operands)os<<"/"<<operand.getAsOpaquePointer();os.flush();
        readExpressions[k].insert(key);
      }
      else {++writes[k];writeOwners[a.memref].insert(memoryOwner(op,id));}
      if(auto m=op->getAttrOfType<IntegerAttr>("max_mux_size")) {
        // Record a demand, not a physical instance: accesses may share ports.
        muxWidths[k]=std::max(muxWidths[k],m.getInt());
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
      calibratedPipeline+=19.84648220184185*(uniqueReads+nw)+46.22097723895645*regionCounterBits[r.first];
    regionAttrs.push_back(b.getDictionaryAttr({b.getNamedAttr("owner_id",b.getI64IntegerAttr(r.first)),b.getNamedAttr("requested_ii",b.getI64IntegerAttr(ownerII[r.first])),b.getNamedAttr("read_ops",b.getI64IntegerAttr(nr)),b.getNamedAttr("unique_read_ops",b.getI64IntegerAttr(uniqueReads)),b.getNamedAttr("counter_bits",b.getI64IntegerAttr(regionCounterBits[r.first])),b.getNamedAttr("write_ops",b.getI64IntegerAttr(nw)),b.getNamedAttr("operator_units",b.getDictionaryAttr(ops)),b.getNamedAttr("lut",b.getF64FloatAttr(value))}));
  }
  for(auto &kv:peak)peakOps+=kv.second*cost(kv.first);
  if(auto pool=f->getAttrOfType<DictionaryAttr>("native_operator_pool")) {
    for(auto kv:pool) nativePoolOps+=kv.getValue().cast<IntegerAttr>().getInt()*cost(kv.getName().strref());
    nativePoolOps+=maxOps*cost("fcmp");
  } else {gap("native_schedule_operator_pool_missing");nativePoolOps=peakOps;}
  // Explicit endpoints: an array argument represents external storage, not
  // LUT RAM. Count its bank-side control and cross-owner port steering once.
  double endpoints=0,portMux=0,dynamicMux=0;int64_t bankTotal=0;
  for(auto &kv:banks){Value v=kv.first;auto t=v.getType().cast<MemRefType>();
    int64_t nb=kv.second,width=t.getElementTypeBitWidth();bankTotal+=nb;
    int64_t nr=readOwners[v].size(),nw=writeOwners[v].size();
    endpoints+=nb*((nr?1:0)+(nw?1:0));
    // LUT6 implements a 4:1 single-bit mux. Address and write-data are
    // separately steered; endpoint calibration does not include this mux.
    int64_t address=lutBits(std::max<int64_t>(1,t.getNumElements()/nb)-1);
    portMux+=nb*(address*((std::max<int64_t>(0,nr-1)+2)/3)+
                   (width+address)*((std::max<int64_t>(0,nw-1)+2)/3));
    memoryAttrs.push_back(b.getDictionaryAttr({b.getNamedAttr("memory_id",b.getI64IntegerAttr(stableMemoryIds[v])),b.getNamedAttr("banks",b.getI64IntegerAttr(nb)),b.getNamedAttr("read_owners",b.getI64IntegerAttr(nr)),b.getNamedAttr("write_owners",b.getI64IntegerAttr(nw)),b.getNamedAttr("element_bits",b.getI64IntegerAttr(width)),b.getNamedAttr("address_bits",b.getI64IntegerAttr(address))}));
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
  }
  // Initial transfer estimate. Cross-owner arithmetic reuse and multi-reader
  // port binding are unproven: keep the independent and shared scenarios.
  if(raw.size()>1)gap("cross_owner_operator_binding_unproven");
  if(dynamicMux && pipelineCount>1)gap("cross_owner_read_port_binding_unproven");
  // Developed from separately identifiable AXI-Lite submodule rows, not
  // application totals: no scalar=40; one 32-bit scalar=104; two=168 LUT.
  // 32-bit scalar register read/write decode adds two LUT per bit.
  // This coefficient is explicitly development evidence, not fresh validation.
  double interfaceLut=40+2*scalarBits;
  if(scalarBits%32)gap("non_word_scalar_interface_not_calibrated");
  if(maxOps)gap("maxf_nan_constant_specialization_not_proven");
  // Exclusive nonprimitive pipeline component: replaces, rather than adds to,
  // the legacy per-stage/controller and pipeline endpoint estimates. Two
  // nonnegative coefficients come from 19 exact mapped child reports; this
  // is declared development calibration and is not independent validation.
  // Pure copy pipelines have no arithmetic entry in raw: count them too.
  for(auto &id:ownerII) if(id.first>0 && !raw.count(id.first)) {
    int64_t io=0;
    for(auto &a:reads)if(a.first.first==id.first)io+=writes[a.first]?a.second:readExpressions[a.first].size();
    for(auto &a:writes)if(a.first.first==id.first)io+=a.second;
    calibratedPipeline+=19.84648220184185*io+46.22097723895645*regionCounterBits[id.first];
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
  double total=nativePoolOps+controller+memControl+portMux+dynamicMux+integerLogic+interfaceLut+operatorSteering;
  auto component=[&](StringRef k,double x){components.push_back(b.getNamedAttr(k,b.getF64FloatAttr(x)));};
  component("primitive_independent",independentOps);component("primitive_shared_scenario",peakOps);
  component("primitive_native_schedule_pool",nativePoolOps);component("axi_lite_interface",interfaceLut);
  component("shared_operator_input_steering",operatorSteering);
  component("legacy_controller_diagnostic",ctrl*pipelineCount+1.5*loopCounterBits);
  component("legacy_endpoint_diagnostic",mem*endpoints);
  component("pipeline_and_loop_control",controller);component("memory_endpoint_control",memControl);
  component("cross_owner_port_mux",portMux);component("dynamic_read_mux",dynamicMux);component("integer_and_select",integerLogic);
  auto feature=[&](StringRef k,int64_t x){features.push_back(b.getNamedAttr(k,b.getI64IntegerAttr(x)));};
  feature("pipeline_regions",pipelineCount);feature("loops",loopCount);feature("counter_bits",loopCounterBits);feature("array_banks",bankTotal);feature("scalar_bits",scalarBits);feature("integer_ops",integerOps);feature("select_bits",selectBits);feature("unknown_ops",unknownOps);feature("maxf_ops",maxOps);
  f->setAttr("native_lut_top",b.getI64IntegerAttr(static_cast<int64_t>(std::ceil(total))));
  f->setAttr("native_lut_complete",b.getBoolAttr(gaps.empty()));
  f->setAttr("native_lut_components",b.getDictionaryAttr(components));
  f->setAttr("native_lut_features",b.getDictionaryAttr(features));
  f->setAttr("native_lut_regions",b.getArrayAttr(regionAttrs));
  f->setAttr("native_lut_memories",b.getArrayAttr(memoryAttrs));
  f->setAttr("native_lut_gaps",b.getArrayAttr(gaps));
  f->setAttr("native_lut_semantics",b.getStringAttr(gaps.empty()
      ? "top_scope_count_estimate_under_declared_component_model"
      : "conditional_top_transfer_estimate_not_complete_count"));
}
}} // namespace mlir::scalehls
