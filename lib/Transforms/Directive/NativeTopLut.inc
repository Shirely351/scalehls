// Native pre-HLS LUT accounting. Included by QoREstimation.cpp so the formal
// build and the isolated native replay use exactly the same implementation.
#include <map>
#include <set>
#include <cmath>
#include <algorithm>
#include <tuple>
#include <numeric>
#include <functional>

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
// Resource domain only: exact bounded enumeration of the values used in an
// affine max/min boundary. No application names, backend values or new II
// rule. Runtime scalars and domains beyond the cap remain explicitly unknown.
struct LutLoopDomain {
  bool exact=false, dynamic=false;
  int64_t ivMin=0,ivMax=-1,minTrips=0,maxTrips=0,samples=0,bits=0;
};
LutLoopDomain lutLoopDomain(AffineForOp loop) {
  LutLoopDomain result;
  if(loop.hasConstantLowerBound()&&loop.hasConstantUpperBound()) {
    result.exact=true;result.ivMin=loop.getConstantLowerBound();
    result.ivMax=loop.getConstantUpperBound()-1;
    result.maxTrips=std::max<int64_t>(0,(result.ivMax-result.ivMin+loop.getStep())/loop.getStep());
    result.minTrips=result.maxTrips;result.samples=1;
    result.bits=lutBits(std::max<int64_t>(1,loop.getConstantUpperBound()-result.ivMin));return result;
  }
  result.dynamic=true;
  auto lb=loop.getLowerBoundMap(),ub=loop.getUpperBoundMap();
  SmallVector<Value,8> lo(loop.getLowerBoundOperands()),hi(loop.getUpperBoundOperands());
  fullyComposeAffineMapAndOperands(&lb,&lo);canonicalizeMapAndOperands(&lb,&lo);
  fullyComposeAffineMapAndOperands(&ub,&hi);canonicalizeMapAndOperands(&ub,&hi);
  std::map<Value,std::vector<int64_t>,LutValueLess> domains;
  for(Value value:lo)domains[value]={};for(Value value:hi)domains[value]={};
  uint64_t combinations=1;
  for(auto &item:domains) {
    if(auto c=item.first.getDefiningOp<arith::ConstantIndexOp>())item.second.push_back(c.value());
    else if(isForInductionVar(item.first)) {
      auto parent=getForInductionVarOwner(item.first);
      if(!parent.hasConstantLowerBound()||!parent.hasConstantUpperBound())return result;
      int64_t count=std::max<int64_t>(0,(parent.getConstantUpperBound()-parent.getConstantLowerBound()+parent.getStep()-1)/parent.getStep());
      if(!count||count>65536||combinations>65536/static_cast<uint64_t>(count))return result;
      for(int64_t x=parent.getConstantLowerBound();x<parent.getConstantUpperBound();x+=parent.getStep())item.second.push_back(x);
    } else return result;
    combinations*=item.second.size();if(combinations>65536)return result;
  }
  std::map<Value,int64_t,LutValueLess> assignment;
  std::function<llvm::Optional<int64_t>(AffineExpr,AffineMap,ArrayRef<Value>)> eval;
  eval=[&](AffineExpr e,AffineMap map,ArrayRef<Value> args)->llvm::Optional<int64_t>{
    if(auto c=e.dyn_cast<AffineConstantExpr>())return c.getValue();
    if(auto d=e.dyn_cast<AffineDimExpr>())return assignment.at(args[d.getPosition()]);
    if(auto s=e.dyn_cast<AffineSymbolExpr>())return assignment.at(args[map.getNumDims()+s.getPosition()]);
    auto bin=e.dyn_cast<AffineBinaryOpExpr>();if(!bin)return llvm::None;
    auto a=eval(bin.getLHS(),map,args),b=eval(bin.getRHS(),map,args);if(!a||!b)return llvm::None;
    __int128 n=0;
    if(e.getKind()==AffineExprKind::Add)n=static_cast<__int128>(*a)+*b;
    else if(e.getKind()==AffineExprKind::Mul)n=static_cast<__int128>(*a)* *b;
    else {
      if(*b<=0)return llvm::None;
      int64_t q=*a/ *b,r=*a% *b;
      if(e.getKind()==AffineExprKind::FloorDiv)n=q-(r<0);
      else if(e.getKind()==AffineExprKind::CeilDiv)n=q+(r>0);
      else if(e.getKind()==AffineExprKind::Mod)n=r<0?r+*b:r;
      else return llvm::None;
    }
    if(n<INT64_MIN||n>INT64_MAX)return llvm::None;return static_cast<int64_t>(n);
  };
  std::vector<Value> variables;for(auto &d:domains)variables.push_back(d.first);
  bool valid=true,nonempty=false;
  result.ivMin=INT64_MAX;result.ivMax=INT64_MIN;result.minTrips=INT64_MAX;
  std::function<void(unsigned)> enumerate=[&](unsigned depth){
    if(depth<variables.size()) {auto v=variables[depth];for(auto x:domains[v]){assignment[v]=x;enumerate(depth+1);}return;}
    int64_t lower=INT64_MIN,upper=INT64_MAX;
    for(auto e:lb.getResults()){auto n=eval(e,lb,lo);if(!n){valid=false;return;}lower=std::max(lower,*n);}
    for(auto e:ub.getResults()){auto n=eval(e,ub,hi);if(!n){valid=false;return;}upper=std::min(upper,*n);}
    __int128 span=static_cast<__int128>(upper)-lower;
    __int128 trip=span>0?(span+loop.getStep()-1)/loop.getStep():0;
    if(trip>INT64_MAX||lower==INT64_MIN||upper==INT64_MAX){valid=false;return;}
    int64_t trips=static_cast<int64_t>(trip);
    ++result.samples;result.minTrips=std::min(result.minTrips,trips);result.maxTrips=std::max(result.maxTrips,trips);
    if(trips){nonempty=true;result.ivMin=std::min(result.ivMin,lower);result.ivMax=std::max(result.ivMax,lower+(trips-1)*loop.getStep());}
  };
  enumerate(0);result.exact=valid&&nonempty;
  if(result.exact)result.bits=lutBits(std::max(std::abs(result.ivMin),std::abs(result.ivMax)))+(result.ivMin<0);
  return result;
}
TimingAttr lutResourceTiming(Operation *op) {
  if(auto t=op->getAttrOfType<TimingAttr>("native_lut_resource_timing"))return t;
  return getTiming(op);
}
// Recoverable, independent mem_P{1,2,4,8,16,32,64} calibration on this
// platform: total LUT / P selectors = {0,9,17,33,65,148,273}.
// Retain the <=16-input calibrated affine law. A larger non-power-of-two
// selector uses the next calibrated padded template;
// >64 inputs use an explicit 64-ary composition, not the old LUT6 fallback.
// Padding/composition are structural approximations, not a physical bound.
double lutSelector32(int64_t n) {
  if(n<=1)return 0;
  if(n<=16)return 4*n+1;
  if(n<=32)return 148;
  if(n<=64)return 273;
  int64_t full=n/64,tail=n%64;
  return full*273+lutSelector32(tail)+lutSelector32(full+(tail!=0));
}
double lutSelectorTree32(const std::vector<int64_t>& dimensions) {
  double value=0;int64_t outputs=1;
  // The last bank dimension is selected first. Each remaining combination
  // owns one such selector; upper levels select their outputs.
  for(auto n:dimensions)outputs*=n;
  for(auto it=dimensions.rbegin();it!=dimensions.rend();++it) {
    outputs/=*it;value+=outputs*lutSelector32(*it);
  }
  return value;
}
struct LutBankSpace {
  std::vector<std::vector<int64_t>> coordinates;
  std::vector<int64_t> dimensionCounts;
  std::map<int64_t,std::set<std::string>> conditionedAddresses;
  bool exact=true;
};
// Unlike partition_indices=-1, affine residues preserve stride and correlated
// dimensions. This is resource-only; the legacy II scheduler is unchanged.
LutBankSpace lutReachableBanks(Operation *op,MemRefType type,
    const std::map<Value,int64_t,LutValueLess>& stableIds,
    const std::map<Value,int64_t,LutValueLess>& fixedValues={},
    const std::set<Value,LutValueLess>& nextValues={}) {
  SmallVector<int64_t,8> factors;getPartitionFactors(type,&factors);
  MemRefAccess access(op);AffineValueMap av;access.getAccessMap(&av);
  auto map=av.getAffineMap();SmallVector<Value,8> operands(av.getOperands().begin(),av.getOperands().end());
  fullyComposeAffineMapAndOperands(&map,&operands);canonicalizeMapAndOperands(&map,&operands);
  auto layout=type.getLayout().getAffineMap();
  LutBankSpace result;
  if(layout.isIdentity()){result.coordinates.push_back(std::vector<int64_t>(type.getRank(),0));result.dimensionCounts.assign(type.getRank(),1);return result;}
  map=simplifyAffineMap(layout.compose(map));
  struct Linear {int64_t constant=0;std::vector<int64_t> coeff;};
  std::vector<Linear> lines;
  for(unsigned dim=0;dim<factors.size();++dim) {
    std::function<bool(AffineExpr,Linear&,int64_t)> parse=[&](AffineExpr e,Linear &l,int64_t modulus)->bool {
      l.coeff.assign(operands.size(),0);
      if(modulus==1){l.constant=0;return true;}
      if(auto c=e.dyn_cast<AffineConstantExpr>()){l.constant=c.getValue();return true;}
      if(auto d=e.dyn_cast<AffineDimExpr>()){l.coeff[d.getPosition()]=1;return true;}
      if(auto s=e.dyn_cast<AffineSymbolExpr>()){l.coeff[map.getNumDims()+s.getPosition()]=1;return true;}
      auto binary=e.dyn_cast<AffineBinaryOpExpr>();if(!binary)return false;
      auto rhs=binary.getRHS().dyn_cast<AffineConstantExpr>();
      if(e.getKind()==AffineExprKind::Mod&&rhs&&rhs.getValue()%modulus==0)return parse(binary.getLHS(),l,modulus);
      // MLIR canonicalizes (16*i) mod64 to 16*(i mod4). The inner
      // residue is equivalent at the reduced modulus, not at modulus64.
      if(e.getKind()==AffineExprKind::Mul&&rhs) {
        Linear a;if(!parse(binary.getLHS(),a,modulus/std::gcd(std::abs(rhs.getValue()),modulus)))return false;
        l.constant=a.constant*rhs.getValue();for(unsigned i=0;i<l.coeff.size();++i)l.coeff[i]=a.coeff[i]*rhs.getValue();return true;
      }
      Linear a,c;if(!parse(binary.getLHS(),a,modulus)||!parse(binary.getRHS(),c,modulus))return false;
      if(e.getKind()==AffineExprKind::Add){l.constant=a.constant+c.constant;for(unsigned i=0;i<l.coeff.size();++i)l.coeff[i]=a.coeff[i]+c.coeff[i];return true;}
      if(e.getKind()==AffineExprKind::Mul&&rhs){l.constant=a.constant*rhs.getValue();for(unsigned i=0;i<l.coeff.size();++i)l.coeff[i]=a.coeff[i]*rhs.getValue();return true;}
      if(e.getKind()==AffineExprKind::FloorDiv&&rhs&&rhs.getValue()>0){
        int64_t div=rhs.getValue();if(a.constant%div)return false;
        for(auto v:a.coeff)if(v%div)return false;
        l.constant=a.constant/div;for(unsigned i=0;i<l.coeff.size();++i)l.coeff[i]=a.coeff[i]/div;return true;
      }
      return false;
    };
    Linear line;if(!parse(map.getResult(dim),line,factors[dim])){
      if(std::getenv("POM_LUT_DIAGNOSTIC_MAP"))llvm::errs()<<"LUT_BANK_PARSE_FALLBACK "<<map.getResult(dim)<<" modulus="<<factors[dim]<<"\n";
      result.exact=false;break;
    }lines.push_back(line);
  }
  auto mod=[](int64_t n,int64_t m){n%=m;return n<0?n+m:n;};
  if(result.exact) {
    struct Domain {int64_t start,step,trips,period;};std::vector<Domain> domains;
    std::set<std::vector<int64_t>> states;
    std::vector<int64_t> initial;for(unsigned d=0;d<factors.size();++d)initial.push_back(mod(lines[d].constant,factors[d]));states.insert(initial);
    for(unsigned v=0;v<operands.size();++v) {
      int64_t step=1,start=0,trips=-1;
      auto fixed=fixedValues.find(operands[v]);
      if(fixed!=fixedValues.end()) {start=fixed->second;trips=1;}
      else if(isForInductionVar(operands[v])) {
        auto loop=getForInductionVarOwner(operands[v]);step=loop.getStep();
        if(loop.hasConstantLowerBound()&&loop.hasConstantUpperBound()) {
          start=loop.getConstantLowerBound();trips=std::max<int64_t>(0,(loop.getConstantUpperBound()-start+step-1)/step);
          // The carry phase only exists when a successor iteration exists.
          // Its value is old-IV+step, never an out-of-range final iteration.
          if(nextValues.count(operands[v])){start+=step;trips=std::max<int64_t>(0,trips-1);}
        } else result.exact=false;
      } else if(auto c=operands[v].getDefiningOp<arith::ConstantIndexOp>()){start=c.value();trips=1;}
      else result.exact=false;
      int64_t period=1;
      for(unsigned d=0;d<factors.size();++d)period=std::lcm(period,factors[d]/std::gcd(std::abs(lines[d].coeff[v]*step),factors[d]));
      if(trips>=0)period=std::min(period,trips);
      domains.push_back({start,step,trips,period});
      std::set<std::vector<int64_t>> next;
      for(auto state:states)for(int64_t k=0;k<period;++k) {
        auto n=state;for(unsigned d=0;d<factors.size();++d)n[d]=mod(n[d]+lines[d].coeff[v]*(start+k*step),factors[d]);next.insert(n);
      }
      states=std::move(next);
    }
    result.coordinates.assign(states.begin(),states.end());
    // Preserve quotient variables while enumerating only bank residues:
    // x = start + step*(period*q + residue). Conditioning the local address
    // on the bank collapses equivalent clients (e.g. a finite stencil window
    // has i/i+1 at wrap banks, not one physical address per window iteration).
    // No measured schedule, RTL or report value enters this normalization.
    int64_t combinations=1;for(auto &d:domains)combinations*=std::max<int64_t>(1,d.period);
    if(result.exact&&combinations<=65536&&map.getNumResults()>=2*type.getRank()) {
      SmallVector<AffineExpr,8> replacements(operands.size());std::vector<int64_t> residues(operands.size());
      std::function<void(unsigned)> enumerate=[&](unsigned v) {
        if(v<domains.size()) {
          auto &d=domains[v];for(int64_t r=0;r<d.period;++r) {
            residues[v]=d.start+d.step*r;
            auto c=getAffineConstantExpr(residues[v],op->getContext());
            replacements[v]=d.trips>d.period ? getAffineDimExpr(v,op->getContext())*(d.step*d.period)+c : c;
            enumerate(v+1);
          }return;
        }
        int64_t bank=0;for(unsigned d=0;d<factors.size();++d) {
          int64_t n=lines[d].constant;for(unsigned j=0;j<residues.size();++j)n+=lines[d].coeff[j]*residues[j];
          bank=bank*factors[d]+mod(n,factors[d]);
        }
        SmallVector<AffineExpr,4> offsets;
        auto dims=ArrayRef<AffineExpr>(replacements).take_front(map.getNumDims());
        auto symbols=ArrayRef<AffineExpr>(replacements).drop_front(map.getNumDims());
        for(unsigned d=type.getRank();d<map.getNumResults();++d)
          offsets.push_back(map.getResult(d).replaceDimsAndSymbols(dims,symbols));
        auto local=simplifyAffineMap(AffineMap::get(operands.size(),0,offsets,op->getContext()));
        SmallVector<bool,8> used(operands.size(),false);
        for(auto e:local.getResults())e.walk([&](AffineExpr x){if(auto dim=x.dyn_cast<AffineDimExpr>())used[dim.getPosition()]=true;});
        SmallVector<AffineExpr,8> compressed;std::string variables;unsigned active=0;
        for(unsigned j=0;j<operands.size();++j) {
          compressed.push_back(used[j]?getAffineDimExpr(active++,op->getContext()):getAffineConstantExpr(0,op->getContext()));
          if(used[j]) {auto &d=domains[j];variables+="/qv"+std::to_string(stableIds.at(operands[j]))+":"+std::to_string(d.start)+":"+std::to_string(d.step*d.period);}
        }
        local=local.replaceDimsAndSymbols(compressed,{},active,0);
        std::string text;llvm::raw_string_ostream os(text);os<<local<<variables;os.flush();
        result.conditionedAddresses[bank].insert(text);
      };
      enumerate(0);
    }
  } else {
    // Explicit conservative rectangular fallback for non-affine/divided
    // bounds. It is exported as such, never mislabeled exact reachability.
    auto indices=op->getAttrOfType<ArrayAttr>("partition_indices");result.coordinates={{}};
    for(unsigned d=0;d<factors.size();++d){
      int64_t fixed=-1;if(indices&&d<indices.size())fixed=indices[d].cast<IntegerAttr>().getInt();
      std::vector<std::vector<int64_t>> next;
      for(auto p:result.coordinates)for(int64_t n=0;n<factors[d];++n)if(fixed<0||fixed==n){auto q=p;q.push_back(n);next.push_back(q);}
      result.coordinates=std::move(next);
    }
  }
  for(unsigned d=0;d<factors.size();++d){std::set<int64_t> x;for(auto &p:result.coordinates)x.insert(p[d]);result.dimensionCounts.push_back(x.size());}
  return result;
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
  SmallVector<Attribute,16> gaps,regionAttrs,memoryAttrs,bindingAttrs,assumptions,portScheduleAttrs,selectorAttrs,dynamicDomains,controlRegionAttrs;
  f->removeAttr("native_lut_dynamic_domains");
  if(f->hasAttr("native_lut_resource_envelope"))assumptions.push_back(b.getStringAttr(
    "resource_only_bounded_affine_envelope_native_pool_and_port_plan_not_original_II_or_latency_not_hardware_binding_proof"));
  auto gap=[&](StringRef why){gaps.push_back(b.getStringAttr(why));};
  // The rectangular analysis envelope contains iterations absent from a
  // nonrectangular original domain. Even exact extremal bounds cannot prove
  // that its modulo schedule, dependencies or operator binding transfer back.
  // Keep this independent from pricing runtime boundary arithmetic: adding a
  // boundary cost later must not silently certify the conditional clone plan.
  if(f->hasAttr("native_lut_resource_envelope"))
    gap("dynamic_domain_schedule_transfer_not_proven");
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
  std::map<Operation*,int> ownerIds,nonpipelineMemoryOwnerIds;std::map<int,int64_t> ownerII,ownerScheduleII;
  ownerIds[f.getOperation()]=0;ownerII[0]=1;
  int pipelineCount=0,loopCount=0;int64_t loopCounterBits=0;
  f.walk([&](AffineForOp l){
    ++loopCount;
    nonpipelineMemoryOwnerIds[l.getOperation()]=-loopCount;
    if(l.hasConstantLowerBound() && l.hasConstantUpperBound())
      loopCounterBits+=lutBits(std::max<int64_t>(1,l.getConstantUpperBound()-l.getConstantLowerBound()));
    else {
      auto domain=lutLoopDomain(l);
      if(domain.exact) {
        loopCounterBits+=domain.bits;
        dynamicDomains.push_back(b.getDictionaryAttr({
          b.getNamedAttr("iv_min",b.getI64IntegerAttr(domain.ivMin)),
          b.getNamedAttr("iv_max",b.getI64IntegerAttr(domain.ivMax)),
          b.getNamedAttr("min_trips",b.getI64IntegerAttr(domain.minTrips)),
          b.getNamedAttr("max_trips",b.getI64IntegerAttr(domain.maxTrips)),
          b.getNamedAttr("domain_samples",b.getI64IntegerAttr(domain.samples)),
          b.getNamedAttr("counter_bits",b.getI64IntegerAttr(domain.bits))}));
      }
      else gap("dynamic_loop_bounds_not_statically_bounded");
      // Exact bounds provide counter widths, not a calibrated cost for the
      // extra runtime max/min/subtract boundary network. Do not price it zero.
      gap("dynamic_bound_arithmetic_cost_not_calibrated");
    }
    auto d=getLoopDirective(l);
    if(d && d.getPipeline()) {
      ownerIds[l]=++pipelineCount;ownerII[pipelineCount]=std::max<int64_t>(1,d.getTargetII());
      auto info=getLoopInfo(l);
      ownerScheduleII[pipelineCount]=std::max<int64_t>(ownerII[pipelineCount],info?info.getMinII():ownerII[pipelineCount]);
      if(auto period=l->getAttrOfType<IntegerAttr>("native_lut_resource_period"))
        ownerScheduleII[pipelineCount]=std::max(ownerII[pipelineCount],period.getInt());
    }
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
  std::map<Value,int64_t,LutValueLess> stableValueIds;
  std::map<Operation*,int64_t> stableOperationIds;
  for(auto value:f.getArguments())stableValueIds[value]=stableValueIds.size();
  f.walk([&](Operation *op){
    stableOperationIds[op]=stableOperationIds.size();
    for(auto value:op->getOperands())if(!stableValueIds.count(value))stableValueIds[value]=stableValueIds.size();
    for(auto value:op->getResults())if(!stableValueIds.count(value))stableValueIds[value]=stableValueIds.size();
  });
  std::map<Value,std::set<int>,LutValueLess> readOwners,writeOwners;
  std::map<std::pair<int,Value>,int64_t,LutAccessLess> reads,writes,muxWidths;
  std::map<std::pair<int,Value>,std::set<std::string>,LutAccessLess> readExpressions;
  std::map<std::pair<int,Value>,std::map<std::string,std::vector<int64_t>>,LutAccessLess> readSelectorTrees;
  std::map<int,int64_t> regionCounterBits;
  std::set<Operation*> outlinedPipelineLoops;
  struct PortDemand { std::set<std::string> reads; int64_t writes=0; };
  // Pre-HLS scheduled access demand, indexed by memory/bank/client/cycle.
  // This is separately observable before replacing any union-port rule.
  std::map<std::tuple<unsigned,int64_t,int,int64_t>,PortDemand> portDemands;
  std::map<std::tuple<unsigned,int64_t,int,int64_t>,PortDemand> requestedPortDemands;
  struct AddressClient { std::string address,data; int64_t cycle; bool write; };
  std::map<std::tuple<unsigned,int64_t,int>,std::vector<AddressClient>> bankAddressClients;
  struct FlattenedRead {
    int owner; Value memory; std::string expression;
    std::vector<int64_t> banks; int64_t loadLatency, loopDepth, operationId;
    std::map<int64_t,std::set<std::string>> resetAddresses;
    std::vector<int64_t> resetDimensions;
  };
  std::vector<FlattenedRead> flattenedReads;
  std::map<std::tuple<unsigned,int64_t,int>,std::string> lookaheadReadBanks;
  std::map<std::pair<int,unsigned>,std::set<int64_t>> physicalWriteBanks;
  std::map<std::pair<int,unsigned>,int64_t> logicalWriteCount;
  std::map<std::pair<int,unsigned>,std::set<int64_t>> physicalReadBanks,waitingReadBanks;
  std::map<std::pair<int,unsigned>,std::set<std::string>> logicalReadClients,waitingReadClients;
  std::map<std::pair<int,unsigned>,int64_t> longestReadWait;
  struct ReadLifetime {std::pair<int,unsigned> key;std::string expression;std::vector<int64_t> banks;int64_t ready,consume,valueId,bits;};
  std::vector<ReadLifetime> readLifetimes;
  std::map<std::pair<int,unsigned>,std::set<int64_t>> prefetchedReadBanks;
  std::map<std::pair<int,unsigned>,std::set<std::string>> prefetchedReadClients;
  std::map<std::pair<int,unsigned>,int64_t> longestPrefetchWait;
  std::map<std::pair<int,unsigned>,std::map<int64_t,int64_t>> postMuxHeldValues;
  for(auto &item:ownerIds) if(item.second>0) {
    auto l=cast<AffineForOp>(item.first);int64_t bits=0;
    while(l) {
      outlinedPipelineLoops.insert(l.getOperation());
      if(l.hasConstantLowerBound()&&l.hasConstantUpperBound())
        bits+=lutBits(std::max<int64_t>(1,l.getConstantUpperBound()-l.getConstantLowerBound()));
      else {auto domain=lutLoopDomain(l);if(domain.exact)bits+=domain.bits;}
      auto p=dyn_cast_or_null<AffineForOp>(l->getParentOp());if(!p)break;
      // A unique loop child does not prove a rectangular flattenable nest.
      // Dynamic inner bounds depending on an outer IV retain their own
      // counter owner; enclosing counters remain in root control. The exact
      // domain envelope is for bit widths, not hardware replication/flattening.
      if(!l.hasConstantLowerBound()||!l.hasConstantUpperBound()||
         !p.hasConstantLowerBound()||!p.hasConstantUpperBound())break;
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
        for(auto operand:operands)os<<"/v"<<stableValueIds[operand];os.flush();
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
      auto bankSpace=lutReachableBanks(op,t,stableValueIds);
      if(!bankSpace.exact)assumptions.push_back(b.getStringAttr("nonlinear_or_dynamic_bank_domain_uses_explicit_conservative_residue_envelope"));
      if(isa<AffineLoadOp>(op)) {
        std::vector<int64_t> dimensions;
        int64_t rectangular=1;for(auto count:bankSpace.dimensionCounts){rectangular*=count;if(count>1)dimensions.push_back(count);}
        if(rectangular!=static_cast<int64_t>(bankSpace.coordinates.size()))dimensions={static_cast<int64_t>(bankSpace.coordinates.size())};
        // One materialized read-selection network per address expression;
        // unrelated users of one SSA load do not create copies. A writer in
        // the same region prevents an unsupported load CSE assumption.
        if(!dimensions.empty()) {
          bool localWriter=false;
          for(Operation *user:a.memref.getUsers())
            if(isa<AffineStoreOp>(user)&&owner(user)==id)localWriter=true;
          std::string expression=accessExpression;
          if(localWriter)expression+="/read_op_"+std::to_string(stableOperationIds[op]);
          readSelectorTrees[k][expression]=dimensions;
        }
      }
      std::vector<int64_t> touched;
      for(auto &coordinate:bankSpace.coordinates){int64_t id=0;for(unsigned d=0;d<factors.size();++d)id=id*factors[d]+coordinate[d];touched.push_back(id);}
      int client=memoryOwner(op,id);int64_t cycle=0;
      if(auto timing=lutResourceTiming(op))cycle=timing.getBegin();
      if(auto load=dyn_cast<AffineLoadOp>(op)) {
        auto memoryKey=std::make_pair(id,stableMemoryIds[a.memref]);
        logicalReadClients[memoryKey].insert(accessExpression);
        // A rectangular flattened pipeline can issue the next outer-row
        // invariant read while the current row finishes. A static address
        // expression is not, in that lowering, the complete port client set.
        // Recover eligibility from the unchanged source domain and native
        // load latency. This is a backend mapping model, not a required port
        // count for every possible binding, and is exported as an assumption.
        SmallVector<AffineForOp,4> nest;
        for(Operation *p=op->getParentOp();p;p=p->getParentOp()) {
          auto l=dyn_cast<AffineForOp>(p);if(!l)break;
          if(!outlinedPipelineLoops.count(p)||!l.hasConstantLowerBound()||
             !l.hasConstantUpperBound())break;
          nest.push_back(l);
        }
        if(id>0&&nest.size()>1&&touched.size()>1)if(auto timing=lutResourceTiming(op)) {
          auto map=load.getAffineMap();SmallVector<Value,8> operands(load.getMapOperands());
          fullyComposeAffineMapAndOperands(&map,&operands);
          canonicalizeMapAndOperands(&map,&operands);
          bool inner=false,outer=false;
          for(auto v:operands)for(unsigned depth=0;depth<nest.size();++depth)
            if(v==nest[depth].getInductionVar()) {if(depth==0)inner=true;else outer=true;}
          int64_t latency=timing.getEnd()-timing.getBegin();
          if(!inner&&outer&&latency>ownerII[id]) {
            FlattenedRead read{id,a.memref,accessExpression,touched,latency,
                               static_cast<int64_t>(nest.size()),stableOperationIds[op],{}, {}};
            // A three-level rectangular flattening has another address phase
            // when the middle IV resets while its parent advances. Recover
            // that slice from the ORIGINAL affine domain, without cloning or
            // changing its schedule. Only charge a distinct local address
            // and bank-data tree where the reset really changes a bank's
            // local address. Fully partitioned memories with identical local
            // addresses must not acquire another copy merely for a new label.
            bool middle=false,parent=false;
            if(nest.size()==3)for(auto v:operands) {
              middle|=v==nest[1].getInductionVar();
              parent|=v==nest[2].getInductionVar();
            }
            if(middle&&parent&&bankSpace.exact) {
              std::map<Value,int64_t,LutValueLess> resetIV;
              resetIV[nest[1].getInductionVar()]=nest[1].getConstantLowerBound();
              std::set<Value,LutValueLess> nextIV{nest[2].getInductionVar()};
              auto reset=lutReachableBanks(op,t,stableValueIds,resetIV,nextIV);
              if(reset.exact&&reset.coordinates.size()<bankSpace.coordinates.size()) {
                for(auto &address:reset.conditionedAddresses) {
                  auto current=bankSpace.conditionedAddresses.find(address.first);
                  if(current==bankSpace.conditionedAddresses.end())continue;
                  for(auto &value:address.second)
                    if(!current->second.count(value))read.resetAddresses[address.first].insert(value);
                }
                // Do not assume a Cartesian selector from a partial or
                // correlated footprint. Reuse the existing explicit tree
                // definition only if every reset bank owns a changed address.
                if(read.resetAddresses.size()==reset.coordinates.size()) {
                  int64_t rectangular=1;
                  for(auto count:reset.dimensionCounts) {
                    rectangular*=count;if(count>1)read.resetDimensions.push_back(count);
                  }
                  if(rectangular!=static_cast<int64_t>(reset.coordinates.size()))
                    read.resetDimensions={static_cast<int64_t>(reset.coordinates.size())};
                } else {read.resetAddresses.clear();read.resetDimensions.clear();}
              }
            }
            flattenedReads.push_back(std::move(read));
          }
        }
        int64_t wait=0;
        if(auto timing=lutResourceTiming(op)) {
          int64_t lastConsume=-1;
          for(Operation *user:load.getResult().getUsers())
            if(owner(user)==id&&!lutOpName(user).empty())if(auto consume=lutResourceTiming(user)) {
              wait=std::max<int64_t>(wait,consume.getBegin()-timing.getEnd());
              lastConsume=std::max(lastConsume,consume.getBegin());
            }
          if(lastConsume>=0)readLifetimes.push_back({memoryKey,accessExpression,touched,timing.getEnd(),lastConsume,stableValueIds[load.getResult()],t.getElementTypeBitWidth()});
        }
        for(auto bank:touched)physicalReadBanks[memoryKey].insert(bank);
        if(wait>0){for(auto bank:touched)waitingReadBanks[memoryKey].insert(bank);waitingReadClients[memoryKey].insert(accessExpression);}
        longestReadWait[memoryKey]=std::max(longestReadWait[memoryKey],wait);
      }
      AffineValueMap addressMap; a.getAccessMap(&addressMap);
      auto logicalAddress=addressMap.getAffineMap();
      SmallVector<Value,8> addressOperands(addressMap.getOperands().begin(),addressMap.getOperands().end());
      auto layout=t.getLayout().getAffineMap();
      if(!layout.isIdentity()) {
        auto composed=layout.compose(logicalAddress);
        SmallVector<AffineExpr,4> offsets;
        for(unsigned dim=t.getRank();dim<composed.getNumResults();++dim)offsets.push_back(composed.getResult(dim));
        logicalAddress=AffineMap::get(composed.getNumDims(),composed.getNumSymbols(),offsets,f.getContext());
      }
      fullyComposeAffineMapAndOperands(&logicalAddress,&addressOperands);
      canonicalizeMapAndOperands(&logicalAddress,&addressOperands);
      logicalAddress=simplifyAffineMap(logicalAddress);
      std::string addressKey;llvm::raw_string_ostream addressOut(addressKey);addressOut<<logicalAddress;
      for(auto operand:addressOperands)addressOut<<"/v"<<stableValueIds[operand];addressOut.flush();
      for(auto bank:touched) {
        std::string dataKey;
        if(auto store=dyn_cast<AffineStoreOp>(op))dataKey="v"+std::to_string(stableValueIds[store.getValueToStore()]);
        auto conditional=bankSpace.conditionedAddresses.find(bank);
        if(conditional==bankSpace.conditionedAddresses.end())
          bankAddressClients[{stableMemoryIds[a.memref],bank,client}].push_back({addressKey,dataKey,cycle,isa<AffineStoreOp>(op)});
        else for(auto &key:conditional->second)
          bankAddressClients[{stableMemoryIds[a.memref],bank,client}].push_back({key,dataKey,cycle,isa<AffineStoreOp>(op)});
        if(isa<AffineStoreOp>(op))physicalWriteBanks[{id,stableMemoryIds[a.memref]}].insert(bank);
        // A request below the already inferred native minII must not fold
        // unrelated scheduled cycles into a fictitious multiport RAM. Retain
        // that requested-schedule violation independently from the physical
        // port plan; never read achieved HLS II and never change directives.
        int64_t scheduled=id>0 ? cycle%ownerScheduleII[id] : cycle;
        int64_t requested=id>0 ? cycle%ownerII[id] : cycle;
        auto &d=portDemands[{stableMemoryIds[a.memref],bank,client,scheduled}];
        if(isa<AffineLoadOp>(op))d.reads.insert(accessExpression);else ++d.writes;
        auto &rd=requestedPortDemands[{stableMemoryIds[a.memref],bank,client,requested}];
        if(isa<AffineLoadOp>(op))rd.reads.insert(accessExpression);else ++rd.writes;
      }
      if(isa<AffineStoreOp>(op))++logicalWriteCount[{id,stableMemoryIds[a.memref]}];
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
  // Observe the actual control inputs at both charging sites, including
  // arithmetic-free copy/init pipelines absent from the arithmetic regions.
  // Support is not inferred from a small total error or from application names.
  auto recordControl=[&](int id,int64_t io,int64_t bits,double value,StringRef kind) {
    controlRegionAttrs.push_back(b.getDictionaryAttr({
      b.getNamedAttr("owner_id",b.getI64IntegerAttr(id)),
      b.getNamedAttr("kind",b.getStringAttr(kind)),
      b.getNamedAttr("io",b.getI64IntegerAttr(io)),
      b.getNamedAttr("counter_bits",b.getI64IntegerAttr(bits)),
      b.getNamedAttr("control_lut",b.getF64FloatAttr(value)),
      b.getNamedAttr("io_within_calibration_range",b.getBoolAttr(io>=48&&io<=552)),
      b.getNamedAttr("counter_within_calibration_range",b.getBoolAttr(bits>=8&&bits<=32))}));
  };
  std::map<std::string,int64_t> peak,nativeUnits;std::map<std::string,std::map<int,int64_t>> operatorUsers;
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
    if(r.first>0) {
      double value=7.759654937505454*(uniqueReads+nw)+60.20401174991821*regionCounterBits[r.first];
      calibratedPipeline+=value;
      recordControl(r.first,uniqueReads+nw,regionCounterBits[r.first],value,"arithmetic_pipeline");
    }
    regionAttrs.push_back(b.getDictionaryAttr({b.getNamedAttr("owner_id",b.getI64IntegerAttr(r.first)),b.getNamedAttr("requested_ii",b.getI64IntegerAttr(ownerII[r.first])),b.getNamedAttr("read_ops",b.getI64IntegerAttr(nr)),b.getNamedAttr("unique_read_ops",b.getI64IntegerAttr(uniqueReads)),b.getNamedAttr("counter_bits",b.getI64IntegerAttr(regionCounterBits[r.first])),b.getNamedAttr("write_ops",b.getI64IntegerAttr(nw)),b.getNamedAttr("operator_units",b.getDictionaryAttr(ops)),b.getNamedAttr("lut",b.getF64FloatAttr(value))}));
  }
  for(auto &kv:peak)peakOps+=kv.second*cost(kv.first);
  auto pool=f->getAttrOfType<DictionaryAttr>("native_operator_pool");
  if(!pool)pool=f->getAttrOfType<DictionaryAttr>("native_lut_resource_operator_pool");
  if(pool) {
    std::map<std::string,int64_t> allocated;
    for(auto kv:pool)allocated[kv.getName().strref().str()]=kv.getValue().cast<IntegerAttr>().getInt();
    // maxf was absent from the legacy DSP scheduler. Extend only the LUT
    // binding plan: distinct sequential max clients share a compare class;
    // simultaneously materialized lanes within a pipeline are retained.
    if(maxOps)allocated["fcmp"]=std::max(allocated["fcmp"],peak["fcmp"]);
    nativeUnits=allocated;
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
  } else {gap("native_schedule_operator_pool_missing");nativePoolOps=peakOps;nativeUnits=peak;}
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
  for(auto &kv:readSelectorTrees) {
    auto key=kv.first;auto t=key.second.getType().cast<MemRefType>();
    int64_t n=1;double value=0;
    if(t.getElementTypeBitWidth()!=32)gap("read_mux_width_not_calibrated");
    for(auto &expression:kv.second) {
      int64_t joint=1;for(auto dim:expression.second)joint*=dim;
      n=std::max(n,joint);value+=lutSelectorTree32(expression.second);
    }
    // Do NOT divide selectors by arithmetic target II. The emitted access
    // expressions are separate mux instances, not a scheduled operator pool.
    dynamicMux+=value;
    selectorAttrs.push_back(b.getDictionaryAttr({
      b.getNamedAttr("owner_id",b.getI64IntegerAttr(key.first)),
      b.getNamedAttr("memory_id",b.getI64IntegerAttr(stableMemoryIds[key.second])),
      b.getNamedAttr("selectors",b.getI64IntegerAttr(kv.second.size())),
      b.getNamedAttr("fanin",b.getI64IntegerAttr(n)),
      b.getNamedAttr("legacy_max_dimension_fanin",b.getI64IntegerAttr(muxWidths[key])),
      b.getNamedAttr("data_bits",b.getI64IntegerAttr(t.getElementTypeBitWidth())),
      b.getNamedAttr("policy",b.getStringAttr("private_unique_access_joint_bank_tree_no_II_division")),
      b.getNamedAttr("lut",b.getF64FloatAttr(value))}));
  }
  if(!readSelectorTrees.empty())assumptions.push_back(b.getStringAttr("padded_calibrated_mux_templates_and_cartesian_joint_bank_trees_are_structural_estimates_not_physical_bounds"));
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
  // nonnegative coefficients come from the same 19 exact mapped child reports,
  // after removing explicitly modelled operand/address/write-enable selectors;
  // Register LUT remains in the disjoint control target. This
  // is declared development calibration and is not independent validation.
  // Pure copy pipelines have no arithmetic entry in raw: count them too.
  for(auto &id:ownerII) if(id.first>0 && !raw.count(id.first)) {
    int64_t io=0;
    for(auto &a:reads)if(a.first.first==id.first)io+=writes[a.first]?a.second:readExpressions[a.first].size();
    for(auto &a:writes)if(a.first.first==id.first)io+=a.second;
    double value=7.759654937505454*io+60.20401174991821*regionCounterBits[id.first];
    calibratedPipeline+=value;
    recordControl(id.first,io,regionCounterBits[id.first],value,"non_arithmetic_pipeline");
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
  auto controlSelector=[&](int64_t n)->double{return n<=1?0:(n<=16?4*n+1:lutSelector32(n));};
  for(auto &pool:nativeUnits) {
    int64_t units=pool.second;if(units<=0)continue;
    for(int64_t lane=0;lane<units;++lane) {
      int64_t owners=0,clients=0;
      for(auto &r:raw) {
        auto it=r.second.find(pool.first);if(it==r.second.end())continue;
        int64_t count=it->second>lane?(it->second-lane+units-1)/units:0;
        owners+=count>0;clients+=count;
      }
      // Each operand selects logical operation clients, including time-shared
      // operations in one owner. CE selects activation owners, not operations.
      if(clients>1)operatorSteering+=2*controlSelector(clients+1);
      if(owners>1)operatorSteering+=controlSelector(owners+1);
    }
  }
  double bankExpansionWriteEnable=0,bankWriteEnable=0;
  double rmwAddressHold=0,rmwPrefetchHold=0;
  SmallVector<Attribute,16> holdDiagnostics;
  for(auto &access:readLifetimes) {
    // A value cannot be available at some other load's earlier issue time.
    // Native readiness and consumption belong to this very SSA definition.
    int64_t wait=access.consume-access.ready;
    if(wait>0) {
      for(auto bank:access.banks)prefetchedReadBanks[access.key].insert(bank);
      prefetchedReadClients[access.key].insert(access.expression);
      longestPrefetchWait[access.key]=std::max(longestPrefetchWait[access.key],wait);
      postMuxHeldValues[access.key][access.valueId]=access.bits;
    }
  }
  for(auto &kv:physicalWriteBanks) {
    // WEN is now explicit and has been removed from the old pipeline target.
    // Keep the bank-expansion-only subset as a diagnostic, not another addend.
    // The 2:1 enable template is the independently checked existing cost 9.
    int64_t extra=std::max<int64_t>(0,static_cast<int64_t>(kv.second.size())-logicalWriteCount[kv.first]);
    bankExpansionWriteEnable+=9*extra;
    bankWriteEnable+=9*kv.second.size();
    if(kv.first.first>0&&physicalReadBanks.count(kv.first)) {
      int64_t extraReads=std::max<int64_t>(0,static_cast<int64_t>(waitingReadBanks[kv.first].size())-static_cast<int64_t>(waitingReadClients[kv.first].size()));
      int64_t legacyBankPrefetch=std::max<int64_t>(0,static_cast<int64_t>(prefetchedReadBanks[kv.first].size())-static_cast<int64_t>(prefetchedReadClients[kv.first].size()));
      int64_t heldBits=0;for(auto &v:postMuxHeldValues[kv.first])heldBits+=v.second;
      // RMW private bank channels are different from the shared row-address
      // vector of a read-only input / separate output memory. Count only the
      // expansion beyond logical accesses covered by the pipeline component.
      // Address channels are bank-private. A scalar load result, however,
      // exists AFTER its read selector and is one SSA data value, not one
      // value per reachable bank. Straight-line pipeline delay uses FFs;
      // it creates no additional data-selection client. Existing read mux,
      // explicit selects, and pipeline control already own their logic.
      // This is not a zero-cost rule for address/feedback/conditional holds.
      // The latter retain their own modeled terms or unsupported-structure gap.
      rmwAddressHold+=32*extra;
      holdDiagnostics.push_back(b.getDictionaryAttr({
        b.getNamedAttr("owner_id",b.getI64IntegerAttr(kv.first.first)),b.getNamedAttr("memory_id",b.getI64IntegerAttr(kv.first.second)),
        b.getNamedAttr("write_banks",b.getI64IntegerAttr(kv.second.size())),b.getNamedAttr("logical_writes",b.getI64IntegerAttr(logicalWriteCount[kv.first])),
        b.getNamedAttr("read_banks",b.getI64IntegerAttr(physicalReadBanks[kv.first].size())),b.getNamedAttr("logical_reads",b.getI64IntegerAttr(logicalReadClients[kv.first].size())),
        b.getNamedAttr("waiting_read_banks",b.getI64IntegerAttr(waitingReadBanks[kv.first].size())),b.getNamedAttr("waiting_read_clients",b.getI64IntegerAttr(waitingReadClients[kv.first].size())),
        b.getNamedAttr("max_native_read_wait",b.getI64IntegerAttr(longestReadWait[kv.first])),
        b.getNamedAttr("prefetch_read_banks",b.getI64IntegerAttr(prefetchedReadBanks[kv.first].size())),
        b.getNamedAttr("prefetch_read_clients",b.getI64IntegerAttr(prefetchedReadClients[kv.first].size())),
        b.getNamedAttr("max_prefetch_wait",b.getI64IntegerAttr(longestPrefetchWait[kv.first])),
        b.getNamedAttr("extra_address_channels_candidate",b.getI64IntegerAttr(extra)),b.getNamedAttr("extra_read_hold_channels_candidate",b.getI64IntegerAttr(extraReads)),
        b.getNamedAttr("legacy_bank_prefetch_channels_diagnostic",b.getI64IntegerAttr(legacyBankPrefetch)),
        b.getNamedAttr("extra_prefetch_channels",b.getI64IntegerAttr(0)),
        b.getNamedAttr("post_mux_held_ssa_values",b.getI64IntegerAttr(postMuxHeldValues[kv.first].size())),
        b.getNamedAttr("post_mux_held_value_bits_diagnostic_not_top_FF",b.getI64IntegerAttr(heldBits)),
        b.getNamedAttr("data_hold_ownership",b.getStringAttr("one_post_mux_SSA_value_not_reachable_bank_copies")),
        b.getNamedAttr("address_hold_lut",b.getF64FloatAttr(32*extra)),
        b.getNamedAttr("prefetch_hold_lut",b.getF64FloatAttr(0)),
        b.getNamedAttr("applied_to_prediction",b.getBoolAttr(true))}));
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
  struct PortClients {
    std::set<int> read[2],write[2];
    std::set<std::pair<int,std::string>> addresses[2];
    std::set<std::pair<int,std::string>> data[2];
    int64_t overflow=0;
  };
  std::map<std::pair<unsigned,int64_t>,PortClients> plannedPorts;
  std::map<unsigned,int64_t> maxOwnerAddresses,multiAddressBanks;
  SmallVector<Attribute,8> flattenedPrefetchAttrs;
  double flattenedLookaheadReadMux=0,flattenedResetReadMux=0;
  std::map<std::tuple<unsigned,int64_t,int>,std::set<std::string>> resetReadAddresses;
  std::set<std::pair<int,unsigned>> plannedLookaheadOwners;
  for(auto &read:flattenedReads) {
    auto key=std::make_pair(read.owner,read.memory);
    // Only the recovered cross-region mutable-memory template is supported:
    // one readonly address in this owner, at least one different writer.
    // Same-owner writes require a dependence/prefetch proof not provided here.
    if(writes[key]||writeOwners[read.memory].empty()||readExpressions[key].size()!=1)continue;
    unsigned memid=stableMemoryIds[read.memory];
    if(!plannedLookaheadOwners.insert({read.owner,memid}).second)continue;
    for(auto bank:read.banks)lookaheadReadBanks[{memid,bank,read.owner}]=read.expression;
    // A/B current/next data are distinct inputs to the flattened consumer.
    // The ordinary SSA read already owns the current tree; add exactly one
    // next-port tree, not one tree per use, iteration, or reachable bank.
    double nextTree=0;
    for(auto &tree:readSelectorTrees[key])nextTree+=lutSelectorTree32(tree.second);
    flattenedLookaheadReadMux+=nextTree;
    double resetTree=lutSelectorTree32(read.resetDimensions);
    flattenedResetReadMux+=resetTree;
    SmallVector<Attribute,8> resetBankIds;
    for(auto &address:read.resetAddresses)
      {resetReadAddresses[{memid,address.first,read.owner}]=address.second;
       resetBankIds.push_back(b.getI64IntegerAttr(address.first));}
    flattenedPrefetchAttrs.push_back(b.getDictionaryAttr({
      b.getNamedAttr("owner_id",b.getI64IntegerAttr(read.owner)),
      b.getNamedAttr("memory_id",b.getI64IntegerAttr(memid)),
      b.getNamedAttr("read_operation_id",b.getI64IntegerAttr(read.operationId)),
      b.getNamedAttr("banks",b.getI64IntegerAttr(read.banks.size())),
      b.getNamedAttr("rectangular_loop_depth",b.getI64IntegerAttr(read.loopDepth)),
      b.getNamedAttr("requested_ii",b.getI64IntegerAttr(ownerII[read.owner])),
      b.getNamedAttr("native_load_latency",b.getI64IntegerAttr(read.loadLatency)),
      b.getNamedAttr("additional_next_port_tree_lut",b.getF64FloatAttr(nextTree)),
      b.getNamedAttr("reset_address_banks",b.getI64IntegerAttr(read.resetAddresses.size())),
      b.getNamedAttr("reset_bank_ids",b.getArrayAttr(resetBankIds)),
      b.getNamedAttr("additional_reset_port_tree_lut",b.getF64FloatAttr(resetTree)),
      b.getNamedAttr("reset_ownership",b.getStringAttr("middle_IV_lower_bound_parent_IV_plus_step_with_legal_successor_distinct_current_port_address")),
      b.getNamedAttr("address_relation",b.getStringAttr("inner_invariant_outer_varying_readonly_in_owner")),
      b.getNamedAttr("port_plan",b.getStringAttr("current_A_next_outer_iteration_B")),
      b.getNamedAttr("status",b.getStringAttr("observed_lowering_template_transfer_not_binding_guarantee"))}));
  }
  // Resource-only minimum port binding under the unchanged requested issue
  // period. Distinct expressions sharing an owner are NOT one address client.
  // Requested throughput, native cycle order, and read/write ownership stay
  // separate; an unsatisfied request is recorded, never silently rescheduled
  // in the input IR. More than two physical ports remains unsupported.
  for(auto &kv:bankAddressClients) {
    auto memory=std::get<0>(kv.first);auto bank=std::get<1>(kv.first);auto client=std::get<2>(kv.first);
    auto &p=plannedPorts[{memory,bank}];
    std::map<std::tuple<bool,std::string,std::string>,AddressClient> distinct;
    for(auto &a:kv.second) {
      auto k=std::make_tuple(a.write,a.address,a.data);
      auto it=distinct.find(k);if(it==distinct.end()||a.cycle<it->second.cycle)distinct[k]=a;
    }
    std::set<std::string> addressUnion;for(auto &a:kv.second)addressUnion.insert(a.address);
    maxOwnerAddresses[memory]=std::max<int64_t>(maxOwnerAddresses[memory],addressUnion.size());
    multiAddressBanks[memory]+=addressUnion.size()>1;
    int64_t request=client>0?ownerII[client]:1;
    int64_t inferred=client>0?ownerScheduleII[client]:1;
    int64_t wanted=(distinct.size()+request-1)/request;
    int64_t ports=std::min<int64_t>(2,std::max<int64_t>(1,wanted));
    if((distinct.size()+inferred-1)/inferred>2)++p.overflow;
    std::vector<AddressClient> ordered;
    for(auto &a:distinct)ordered.push_back(a.second);
    std::sort(ordered.begin(),ordered.end(),[](const AddressClient& a,const AddressClient& c){
      return std::tie(a.write,a.cycle,a.address)>std::tie(c.write,c.cycle,c.address);
    });
    unsigned index=0;
    for(auto &a:ordered) {
      unsigned port=(index++)%ports;
      if(a.write)p.write[port].insert(client);else p.read[port].insert(client);
      p.addresses[port].insert({client,a.address});
      if(a.write)p.data[port].insert({client,a.data});
    }
    if(lookaheadReadBanks.count(kv.first)) {
      // Preserve both lifetime phases even though the affine source has only
      // one load. This adds the owner to B's shared ADDRESS/ENABLE selectors;
      // it does not duplicate load data, write clients, or operator instances.
      p.read[0].insert(client);p.read[1].insert(client);
      const auto &address=ordered.front().address;
      p.addresses[0].insert({client,address});p.addresses[1].insert({client,address});
    }
    auto reset=resetReadAddresses.find(kv.first);
    if(reset!=resetReadAddresses.end())for(auto &address:reset->second)
      p.addresses[0].insert({client,address});
  }
  assumptions.push_back(b.getStringAttr("external_bank_minimum_port_binding_uses_requested_period_and_native_accesses_not_measured_HLS_binding"));
  if(!flattenedPrefetchAttrs.empty())assumptions.push_back(b.getStringAttr("rectangular_flattened_readonly_outer_invariant_prefetch_uses_current_and_next_ports_under_observed_lowering_template"));
  if(flattenedResetReadMux)assumptions.push_back(b.getStringAttr("middle_counter_reset_phase_uses_distinct_current_port_address_and_bank_tree_under_observed_flattening_template_not_binding_guarantee"));
  std::map<unsigned,double> phaseMux,secondaryEnable;std::map<unsigned,int64_t> secondPorts,overflows;
  std::map<unsigned,double> localAddressMux,localWriteDataMux;
  std::map<unsigned,int64_t> requestedOverflows;
  for(auto &kv:requestedPortDemands)
    if(kv.second.reads.size()+kv.second.writes>2)++requestedOverflows[std::get<0>(kv.first)];
  for(auto &item:plannedPorts) {
    auto memid=item.first.first;auto &p=item.second;
    secondPorts[memid]+=!p.read[1].empty()||!p.write[1].empty();overflows[memid]+=p.overflow;
    for(unsigned port=0;port<2;++port) {
      auto clients=p.read[port];clients.insert(p.write[port].begin(),p.write[port].end());
      auto n=clients.size(),nw=p.write[port].size();
      if(n>1)phaseMux[memid]+=2*(4*(n+1)+1)+(nw?4*(nw+1)+1:0)+(nw>1?4*(nw+1)+1:0);
      // Only the address signal gains a client for different addresses in one
      // owner. Its shared enable must not be duplicated (single-owner BiCG).
      // Internal owner-local address/data selection and the outer owner
      // selector are separate levels. The former is removed from the old
      // exclusive pipeline calibration target when accounted explicitly.
      std::map<int,int64_t> addressCounts,dataCounts;
      for(auto &a:p.addresses[port])++addressCounts[a.first];
      for(auto &a:p.data[port])++dataCounts[a.first];
      for(auto &a:addressCounts)if(a.second>1)localAddressMux[memid]+=controlSelector(a.second+1);
      for(auto &a:dataCounts)if(a.second>1)localWriteDataMux[memid]+=controlSelector(a.second+1);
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
    b.getNamedAttr("max_addresses_per_owner_bank",b.getI64IntegerAttr(maxOwnerAddresses[m.second])),
    b.getNamedAttr("owner_banks_with_multiple_addresses",b.getI64IntegerAttr(multiAddressBanks[m.second])),
    b.getNamedAttr("second_port_banks",b.getI64IntegerAttr(secondPorts[m.second])),
    b.getNamedAttr("phase_overflow_slots",b.getI64IntegerAttr(overflows[m.second])),
    b.getNamedAttr("requested_ii_overflow_slots",b.getI64IntegerAttr(requestedOverflows[m.second])),
    b.getNamedAttr("schedule_source",b.getStringAttr(f->hasAttr("native_lut_resource_envelope")
      ? "resource_only_bounded_envelope_schedule_not_original_predicted_minII"
      : "existing_native_predicted_minII_not_HLS_achieved_II")),
    b.getNamedAttr("phase_port_mux_lut",b.getF64FloatAttr(phaseMux[m.second])),
    b.getNamedAttr("owner_local_address_mux_lut",b.getF64FloatAttr(localAddressMux[m.second])),
    b.getNamedAttr("owner_local_write_data_mux_lut",b.getF64FloatAttr(localWriteDataMux[m.second])),
    b.getNamedAttr("secondary_read_enable_lut",b.getF64FloatAttr(secondaryEnable[m.second]))}));
  double scheduledPortMux=0,secondaryReadEnable=0;
  double internalAddressMux=0,internalWriteDataMux=0;
  for(auto &m:phaseMux)scheduledPortMux+=m.second;
  for(auto &m:localAddressMux)internalAddressMux+=m.second;
  for(auto &m:localWriteDataMux)internalWriteDataMux+=m.second;
  for(auto &m:secondaryEnable)secondaryReadEnable+=m.second;
  for(auto &m:overflows)if(m.second)gap("predicted_memory_phase_exceeds_dual_port_model");
  if(rmwAddressHold)assumptions.push_back(b.getStringAttr("outlined_RMW_bank_private_address_hold_transfer_not_binding_guarantee"));
  if(!postMuxHeldValues.empty())assumptions.push_back(b.getStringAttr("post_mux_scalar_pipeline_data_delay_is_FF_storage_not_bank_private_LUT_selection"));
  double total=nativePoolOps+controller+memControl+scheduledPortMux+internalAddressMux+internalWriteDataMux+secondaryReadEnable+dynamicMux+flattenedLookaheadReadMux+flattenedResetReadMux+integerLogic+interfaceLut+operatorSteering+globalActivation+globalCounterHold+bankWriteEnable+rmwAddressHold+rmwPrefetchHold;
  auto component=[&](StringRef k,double x){components.push_back(b.getNamedAttr(k,b.getF64FloatAttr(x)));};
  component("primitive_independent",independentOps);component("primitive_shared_scenario",peakOps);
  component("primitive_native_schedule_pool",nativePoolOps);component("axi_lite_interface",interfaceLut);
  component("shared_operator_input_steering",operatorSteering);
  component("bank_expansion_write_enable_diagnostic",bankExpansionWriteEnable);
  component("bank_write_enable",bankWriteEnable);
  component("incremental_rmw_address_hold",rmwAddressHold);component("incremental_rmw_prefetch_hold",rmwPrefetchHold);
  component("global_activation_fsm",globalActivation);component("global_counter_hold_mux",globalCounterHold);
  component("legacy_controller_diagnostic",ctrl*pipelineCount+1.5*loopCounterBits);
  component("legacy_endpoint_diagnostic",mem*endpoints);
  component("pipeline_and_loop_control",controller);component("memory_endpoint_control",memControl);
  component("cross_owner_port_union_diagnostic",portMux);
  component("cross_owner_port_mux",scheduledPortMux);component("secondary_read_enable_mux",secondaryReadEnable);
  component("within_owner_address_mux",internalAddressMux);component("within_owner_write_data_mux",internalWriteDataMux);
  component("dynamic_read_mux",dynamicMux);component("integer_and_select",integerLogic);
  component("flattened_lookahead_read_mux",flattenedLookaheadReadMux);
  component("flattened_reset_read_mux",flattenedResetReadMux);
  auto feature=[&](StringRef k,int64_t x){features.push_back(b.getNamedAttr(k,b.getI64IntegerAttr(x)));};
  feature("pipeline_regions",pipelineCount);feature("loops",loopCount);feature("counter_bits",loopCounterBits);feature("array_banks",bankTotal);feature("scalar_bits",scalarBits);feature("integer_ops",integerOps);feature("select_bits",selectBits);feature("unknown_ops",unknownOps);feature("maxf_ops",maxOps);
  feature("orchestration_loops",orchestrationLoops);feature("modelled_activation_states",activationStates);
  if(!dynamicDomains.empty())f->setAttr("native_lut_dynamic_domains",b.getArrayAttr(dynamicDomains));
  f->setAttr("native_lut_top",b.getI64IntegerAttr(static_cast<int64_t>(std::ceil(total))));
  f->setAttr("native_lut_complete",b.getBoolAttr(gaps.empty()));
  f->setAttr("native_lut_components",b.getDictionaryAttr(components));
  f->setAttr("native_lut_features",b.getDictionaryAttr(features));
  f->setAttr("native_lut_regions",b.getArrayAttr(regionAttrs));
  f->setAttr("native_lut_control_regions",b.getArrayAttr(controlRegionAttrs));
  f->setAttr("native_lut_flattened_prefetch",b.getArrayAttr(flattenedPrefetchAttrs));
  f->setAttr("native_lut_memories",b.getArrayAttr(memoryAttrs));
  f->setAttr("native_lut_bindings",b.getArrayAttr(bindingAttrs));
  f->setAttr("native_lut_binding_assumptions",b.getArrayAttr(assumptions));
  f->setAttr("native_lut_binding_hardware_verified",b.getBoolAttr(false));
  f->setAttr("native_lut_port_schedule_diagnostic",b.getArrayAttr(portScheduleAttrs));
  f->setAttr("native_lut_port_plan",b.getArrayAttr(portScheduleAttrs));
  f->setAttr("native_lut_read_selectors",b.getArrayAttr(selectorAttrs));
  f->setAttr("native_lut_rmw_hold_candidates",b.getArrayAttr(holdDiagnostics));
  f->setAttr("native_lut_gaps",b.getArrayAttr(gaps));
  f->setAttr("native_lut_semantics",b.getStringAttr(gaps.empty()
      ? "top_scope_count_estimate_under_declared_component_model"
      : "conditional_top_transfer_estimate_not_complete_count"));
}
}} // namespace mlir::scalehls
