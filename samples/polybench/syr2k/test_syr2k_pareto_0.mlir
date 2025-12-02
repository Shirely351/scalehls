func @test_syr2k(%arg0: f32, %arg1: f32, %arg2: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>, %arg3: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>, %arg4: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=8, bram=0>, timing = #hls.t<0 -> 137438953496, 137438953496, 137438953496>, top_func} {
  affine.for %arg5 = 0 to 4096 {
    affine.for %arg6 = 0 to 4096 {
      affine.for %arg7 = 0 to 4096 {
        affine.if affine_set<(d0, d1) : (d0 - d1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6, %arg7] {partition_indices = [0, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0) : (d0 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6, %arg7] {partition_indices = [0, 0], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          } {timing = #hls.t<20 -> 22, 2, 0>}
          %2 = affine.load %arg3[%arg6, %arg5] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %3 = affine.load %arg4[%arg7, %arg5] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %5 = affine.load %arg4[%arg6, %arg5] {partition_indices = [0, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %6 = affine.load %arg3[%arg7, %arg5] {partition_indices = [0, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %10 = affine.load %arg2[%arg6, %arg7] {partition_indices = [0, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %11, %arg2[%arg6, %arg7] {partition_indices = [0, 0], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
        } {timing = #hls.t<0 -> 22, 22, 0>}
      } {loop_directive = #hls.ld<pipeline=true, targetII=2, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=4096, iterLatency=22, minII=2>, parallel, timing = #hls.t<0 -> 8214, 8214, 8214>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=16777216, iterLatency=22, minII=2>, parallel, timing = #hls.t<0 -> 33554454, 33554454, 33554454>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=68719476736, iterLatency=22, minII=2>, timing = #hls.t<0 -> 137438953494, 137438953494, 137438953494>}
  return {timing = #hls.t<137438953494 -> 137438953494, 0, 0>}
}
