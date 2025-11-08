func @test_syr2k(%arg0: f32, %arg1: f32, %arg2: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>, %arg3: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>, %arg4: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=107, bram=0>, timing = #hls.t<0 -> 4135, 4135, 4135>, top_func} {
  affine.for %arg5 = 0 to 2 {
    affine.for %arg6 = 0 to 16 {
      affine.for %arg7 = 0 to 8 {
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<0 -> 51, 51, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<0 -> 51, 51, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<1 -> 51, 50, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<2 -> 51, 49, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = arith.mulf %0, %arg1 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.if affine_set<(d0) : (d0 * 16 == 0)>(%arg5) {
            affine.store %1, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<34 -> 35, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          } {timing = #hls.t<34 -> 51, 17, 0>}
          %2 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.mulf %2, %3 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %5 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %7 = arith.mulf %5, %6 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          %8 = arith.addf %4, %7 {timing = #hls.t<14 -> 22, 8, 1>} : f32
          %9 = arith.mulf %arg0, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %10 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %11 = arith.addf %10, %9 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          affine.store %11, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<35 -> 36, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<1 -> 51, 50, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<1 -> 51, 50, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<2 -> 51, 49, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<26 -> 28, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<15 -> 23, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<36 -> 37, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<2 -> 51, 49, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<2 -> 51, 49, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<27 -> 29, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<11 -> 16, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<16 -> 24, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<37 -> 38, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<3 -> 5, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<3 -> 51, 48, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<28 -> 30, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<12 -> 17, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<17 -> 25, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<30 -> 38, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<38 -> 39, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<4 -> 51, 47, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<29 -> 31, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<13 -> 18, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<18 -> 26, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<31 -> 39, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<39 -> 40, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<5 -> 7, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<5 -> 51, 46, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<30 -> 32, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<19 -> 27, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<32 -> 40, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<40 -> 41, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<6 -> 8, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<6 -> 51, 45, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<31 -> 33, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<20 -> 28, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<33 -> 41, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<41 -> 42, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<7 -> 9, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<7 -> 51, 44, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<32 -> 34, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<21 -> 29, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<34 -> 42, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<42 -> 43, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<8 -> 51, 43, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<33 -> 35, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<22 -> 30, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<30 -> 35, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<35 -> 43, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<43 -> 44, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<9 -> 11, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<9 -> 51, 42, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<34 -> 36, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<18 -> 23, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<23 -> 31, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<31 -> 36, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<36 -> 44, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<44 -> 45, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<10 -> 51, 41, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<35 -> 37, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<24 -> 32, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<32 -> 37, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<37 -> 45, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<45 -> 46, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<11 -> 13, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<11 -> 51, 40, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<36 -> 38, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<20 -> 25, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<25 -> 33, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<33 -> 38, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<38 -> 46, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<46 -> 47, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<17 -> 51, 34, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<12 -> 51, 39, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<17 -> 51, 34, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<37 -> 39, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<26 -> 34, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<34 -> 39, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<39 -> 47, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<47 -> 48, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<18 -> 51, 33, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<13 -> 51, 38, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<18 -> 51, 33, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<38 -> 40, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<27 -> 35, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<35 -> 40, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<40 -> 48, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<48 -> 49, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<19 -> 51, 32, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<14 -> 51, 37, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<17 -> 51, 34, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<17 -> 51, 34, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<19 -> 51, 32, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<39 -> 41, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<28 -> 36, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<36 -> 41, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<41 -> 49, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<49 -> 50, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<20 -> 51, 31, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4] {partition_indices = [0, 0], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<15 -> 17, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<15 -> 51, 36, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<18 -> 51, 33, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2, %arg7 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<16 -> 51, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<17 -> 19, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4] {partition_indices = [1, 0], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<17 -> 51, 34, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<18 -> 20, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<19 -> 21, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<18 -> 51, 33, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<22 -> 24, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<20 -> 22, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<22 -> 24, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<20 -> 51, 31, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg6, %arg7) {
          %0 = affine.load %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<40 -> 42, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg3[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = affine.load %arg4[%arg7 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<21 -> 23, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %3 = arith.mulf %1, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %4 = affine.load %arg4[%arg6 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<22 -> 24, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg3[%arg7 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<22 -> 24, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %4, %5 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          %7 = arith.addf %3, %6 {timing = #hls.t<29 -> 37, 8, 1>} : f32
          %8 = arith.mulf %arg0, %7 {timing = #hls.t<37 -> 42, 5, 1>} : f32
          %9 = arith.addf %0, %8 {timing = #hls.t<42 -> 50, 8, 1>} : f32
          affine.store %9, %arg2[%arg6 * 2 + 1, %arg7 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<50 -> 51, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
        } {timing = #hls.t<21 -> 51, 30, 0>}
      } {loop_directive = #hls.ld<pipeline=true, targetII=16, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=8, iterLatency=51, minII=16>, parallel, timing = #hls.t<0 -> 165, 165, 165>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=128, iterLatency=51, minII=16>, parallel, timing = #hls.t<0 -> 2085, 2085, 2085>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=256, iterLatency=51, minII=16>, timing = #hls.t<0 -> 4133, 4133, 4133>}
  return {timing = #hls.t<4133 -> 4133, 0, 0>}
}
