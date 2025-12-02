func @test_syrk(%arg0: f32, %arg1: f32, %arg2: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>, %arg3: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=8, bram=0>, timing = #hls.t<0 -> 137438953490, 137438953490, 137438953490>, top_func} {
  affine.for %arg4 = 0 to 4096 {
    affine.for %arg5 = 0 to 4096 {
      affine.for %arg6 = 0 to 4096 {
        affine.if affine_set<(d0, d1) : (d0 - d1 >= 0)>(%arg5, %arg6) {
          %0 = affine.load %arg2[%arg5, %arg6] {partition_indices = [0, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          affine.if affine_set<(d0) : (d0 == 0)>(%arg4) {
            affine.store %1, %arg2[%arg5, %arg6] {partition_indices = [0, 0], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          } {timing = #hls.t<14 -> 16, 2, 0>}
          %2 = affine.load %arg3[%arg5, %arg4] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %3 = arith.mulf %arg0, %2 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %4 = affine.load %arg3[%arg6, %arg4] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %5 = arith.mulf %3, %4 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %6 = affine.load %arg2[%arg5, %arg6] {partition_indices = [0, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
          %7 = arith.addf %6, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %7, %arg2[%arg5, %arg6] {partition_indices = [0, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
        } {timing = #hls.t<0 -> 16, 16, 0>}
      } {loop_directive = #hls.ld<pipeline=true, targetII=2, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=4096, iterLatency=16, minII=2>, parallel, timing = #hls.t<0 -> 8208, 8208, 8208>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=16777216, iterLatency=16, minII=2>, parallel, timing = #hls.t<0 -> 33554448, 33554448, 33554448>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=68719476736, iterLatency=16, minII=2>, timing = #hls.t<0 -> 137438953488, 137438953488, 137438953488>}
  return {timing = #hls.t<137438953488 -> 137438953488, 0, 0>}
}
