func @test_syrk(%arg0: f32, %arg1: f32, %arg2: memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>, %arg3: memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=4, bram=0>, timing = #hls.t<0 -> 530, 530, 530>, top_func} {
  affine.for %arg4 = 0 to 16 {
    affine.for %arg5 = 0 to 16 {
      affine.if affine_set<(d0, d1) : (d0 - d1 >= 0)>(%arg4, %arg5) {
        %0 = affine.load %arg2[%arg4, %arg5] {partition_indices = [0, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
        %1 = affine.load %arg3[%arg4, 15] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
        %2 = arith.mulf %arg0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %3 = affine.load %arg3[%arg5, 15] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
        %4 = arith.mulf %2, %3 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %5 = arith.addf %0, %4 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %5, %arg2[%arg4, %arg5] {partition_indices = [0, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (0, 0, d0, d1)>>
      } {timing = #hls.t<0 -> 16, 16, 0>}
    } {loop_directive = #hls.ld<pipeline=true, targetII=2, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=16, iterLatency=16, minII=2>, parallel, timing = #hls.t<0 -> 48, 48, 48>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=256, iterLatency=16, minII=2>, parallel, timing = #hls.t<0 -> 528, 528, 528>}
  return {timing = #hls.t<528 -> 528, 0, 0>}
}
