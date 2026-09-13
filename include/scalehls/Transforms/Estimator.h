//===----------------------------------------------------------------------===//
//
// Copyright 2020-2021 The ScaleHLS Authors.
//
//===----------------------------------------------------------------------===//

#ifndef SCALEHLS_TRANSFORMS_ESTIMATOR_H
#define SCALEHLS_TRANSFORMS_ESTIMATOR_H

#include "mlir/Dialect/Affine/Analysis/AffineAnalysis.h"
#include "mlir/IR/Dominance.h"
#include "scalehls/Dialect/HLS/Visitor.h"
#include "scalehls/Transforms/Utils.h"
#include "llvm/Support/JSON.h"

namespace mlir {
namespace scalehls {

// Get the operator name to latency/DSP usage mapping.
void getLatencyMap(llvm::json::Object *config,
                   llvm::StringMap<int64_t> &latencyMap);
void getDspUsageMap(llvm::json::Object *config,
                    llvm::StringMap<int64_t> &dspUsageMap);

// Resource-only top-level LUT extraction. It consumes emitted IR and the
// platform payload, never a backend report, and does not change the scheduler.
void estimateNativeTopLut(FuncOp func, llvm::json::Object *config);

//===----------------------------------------------------------------------===//
// ScaleHLSEstimator Class Declaration
//===----------------------------------------------------------------------===//

class ScaleHLSEstimator
    : public HLSVisitorBase<ScaleHLSEstimator, bool, int64_t> {
public:
  explicit ScaleHLSEstimator(llvm::StringMap<int64_t> &latencyMap,
                             llvm::StringMap<int64_t> &dspUsageMap,
                             bool depAnalysis)
      : latencyMap(latencyMap), dspUsageMap(dspUsageMap),
        depAnalysis(depAnalysis) {}

  // Entry for estimating function and loop.
  void estimateFunc(FuncOp func);
  void estimateLoop(AffineForOp loop, FuncOp func);

  using HLSVisitorBase::visitOp;
  bool visitUnhandledOp(Operation *op, int64_t begin) {
    // Default latency of any unhandled operation is 0.
    return setTiming(op, begin, begin, 0, 0), true;
  }

  bool visitOp(AffineForOp op, int64_t begin);
  bool visitOp(AffineIfOp op, int64_t begin);
  bool visitOp(scf::IfOp op, int64_t begin);
  bool visitOp(func::CallOp op, int64_t begin);
  bool visitOp(AffineLoadOp op, int64_t begin) {
    return estimateLoadStoreTiming(op, begin), true;
  }
  bool visitOp(AffineStoreOp op, int64_t begin) {
    return estimateLoadStoreTiming(op, begin), true;
  }
  bool visitOp(memref::LoadOp op, int64_t begin) {
    return setTiming(op, begin, begin + 2, 2, 1), true;
  }
  bool visitOp(memref::StoreOp op, int64_t begin) {
    return setTiming(op, begin, begin + 1, 1, 1), true;
  }
  bool visitOp(memref::CopyOp op, int64_t begin) {
    auto type = op.target().getType().cast<MemRefType>();
    return setTiming(op, begin, begin + type.getNumElements(), 1, 1), true;
  }

  /// Handle operations with profiled latency.
#define HANDLE_RESOURCE(OPTYPE, KEYNAME, RESOURCEKEY)                          \
  bool visitOp(OPTYPE op, int64_t begin) {                                     \
    auto latency = latencyMap[KEYNAME] + 1;                                    \
    setTiming(op, begin, begin + latency, latency, 1);                         \
    for (unsigned i = 0; i < latency; ++i)                                     \
      ++numOperatorMap[begin + i][RESOURCEKEY];                                \
    ++totalNumOperatorMap[RESOURCEKEY];                                        \
    return true;                                                               \
  }
  HANDLE_RESOURCE(arith::AddFOp, "fadd", "fadd");
  // Frozen latency alias retained; resource lookup is separately explicit.
  HANDLE_RESOURCE(arith::SubFOp, "fadd", "fsub");
  HANDLE_RESOURCE(arith::MulFOp, "fmul", "fmul");
  HANDLE_RESOURCE(arith::DivFOp, "fdiv", "fdiv");
  HANDLE_RESOURCE(arith::CmpFOp, "fcmp", "fcmp");
  HANDLE_RESOURCE(math::ExpOp, "fexp", "fexp");
#undef HANDLE_RESOURCE

private:
  /// LoadOp and StoreOp related methods.
  void getPartitionIndices(Operation *op);
  void estimateLoadStoreTiming(Operation *op, int64_t begin);

  /// AffineForOp related methods.
  int64_t getResMinII(int64_t begin, int64_t end, MemAccessesMap &map);
  int64_t getDepMinII(int64_t II, FuncOp func, MemAccessesMap &map);
  int64_t getDepMinII(int64_t II, AffineForOp forOp, MemAccessesMap &map);

  /// Block scheduler and estimator.
  ResourceAttr calculateResource(Operation *funcOrLoop);
  TimingAttr estimateBlock(Block &block, int64_t begin = 0);
  void reverseTiming(Block &block);
  void initEstimator(Block &block);

  // Hold the memory ports information.
  struct MemPortInfo {
    unsigned rdPort = 0;
    unsigned wrPort = 0;
    unsigned rdwrPort = 0;

    SmallVector<MemRefAccess, 2> rdAccesses;
  };

  // For storing memory port information of all partitions indexed by the
  // {schedule_level, memref}.
  using MemPortInfos = std::vector<MemPortInfo>;
  using MemPortInfosMap = DenseMap<int64_t, DenseMap<Value, MemPortInfos>>;
  MemPortInfosMap memPortInfosMap;

  // For storing the number of each operator indexed by the schedule level.
  using NumOperatorMap = DenseMap<int64_t, llvm::StringMap<int64_t>>;
  NumOperatorMap numOperatorMap;
  llvm::StringMap<int64_t> totalNumOperatorMap;
  // Resource-only state; never used to change timing or dependency analysis.
  struct DspRegion {
    Operation *owner = nullptr;
    int64_t requestedII = 1, predictedII = 1, value = 0;
    bool complete = true;
    llvm::StringMap<int64_t> rawOperations;
  };
  SmallVector<DspRegion, 8> dspRegions;
  bool dspCostCoverageComplete = true;

  // Store the operator name to latency/DSP usage mapping.
  llvm::StringMap<int64_t> &latencyMap;
  llvm::StringMap<int64_t> &dspUsageMap;

  DominanceInfo DT;
  bool depAnalysis = true;
};

} // namespace scalehls
} // namespace mlir

#endif // SCALEHLS_TRANSFORMS_ESTIMATOR_H
