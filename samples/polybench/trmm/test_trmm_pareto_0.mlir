func @test_trmm(%arg0: f32, %arg1: memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>, %arg2: memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=34, bram=0>, timing = #hls.t<0 -> 597, 597, 597>, top_func} {
  affine.for %arg3 = 0 to 4 {
    affine.for %arg4 = 0 to 4 {
      affine.for %arg5 = 0 to 2 {
        affine.if affine_set<(d0, d1) : (d0 * 4 - d1 * 4 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4, %arg3 * 4] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %7 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %11 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %19 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %23 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %31 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %35 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %37 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %41 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
          %43 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<0 -> 2, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %47 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 4 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<27 -> 35, 8, 0>}
        } {timing = #hls.t<0 -> 35, 35, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - d1 * 4 + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 1, %arg3 * 4] {partition_indices = [1, 0], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<21 -> 26, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<26 -> 27, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<12 -> 35, 23, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - d1 * 4 + 2 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 2, %arg3 * 4] {partition_indices = [2, 0], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<15 -> 35, 20, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - d1 * 4 + 3 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 3, %arg3 * 4] {partition_indices = [3, 0], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<19 -> 23, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<23 -> 28, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<28 -> 29, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<13 -> 35, 22, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 1) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4, %arg3 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<20 -> 24, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<24 -> 29, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<14 -> 35, 21, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 1) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 1, %arg3 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %11 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %23 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %35 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %41 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<3 -> 5, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<5 -> 9, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<7 -> 9, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<9 -> 14, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<14 -> 15, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %47 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<15 -> 17, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 4 + 1 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<29 -> 30, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<29 -> 35, 6, 0>}
        } {timing = #hls.t<3 -> 35, 32, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 1) + 2 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 2, %arg3 * 4 + 1] {partition_indices = [2, 1], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 35, 18, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 1) + 3 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 3, %arg3 * 4 + 1] {partition_indices = [3, 1], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<18 -> 20, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<21 -> 25, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<25 -> 30, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<30 -> 31, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<18 -> 35, 17, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 2) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4, %arg3 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<19 -> 21, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<19 -> 35, 16, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 2) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 1, %arg3 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<22 -> 26, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<24 -> 26, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<26 -> 31, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<31 -> 32, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<20 -> 35, 15, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 2) + 2 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 2, %arg3 * 4 + 2] {partition_indices = [2, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %11 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %23 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %35 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %41 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<17 -> 19, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<19 -> 24, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<24 -> 25, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %47 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<28 -> 32, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 4 + 2 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<32 -> 35, 3, 0>}
        } {timing = #hls.t<13 -> 35, 22, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 2) + 3 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 3, %arg3 * 4 + 2] {partition_indices = [3, 2], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<23 -> 27, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<25 -> 27, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<27 -> 32, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<32 -> 33, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<21 -> 35, 14, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 3) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4, %arg3 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<21 -> 23, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<21 -> 35, 14, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 3) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 1, %arg3 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 1, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<22 -> 24, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<24 -> 28, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<26 -> 28, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<28 -> 33, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 1, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<33 -> 34, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<22 -> 35, 13, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 3) + 2 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 2, %arg3 * 4 + 3] {partition_indices = [2, 3], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 2, %arg5 * 8] {partition_indices = [0, 0], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %9 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %21 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<23 -> 25, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<25 -> 29, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<27 -> 29, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<29 -> 34, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 4 + 2, %arg5 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
        } {timing = #hls.t<23 -> 35, 12, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 4 - (d1 * 4 + 3) + 3 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 4 + 3, %arg3 * 4 + 3] {partition_indices = [3, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 4, d0 floordiv 4, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %5 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 4 + 3, %arg5 * 8] {partition_indices = [1, 0], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %11 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %17 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %23 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %29 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %35 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %41 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<20 -> 22, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<22 -> 27, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<27 -> 28, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %47 = affine.load %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<28 -> 30, 2, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<30 -> 34, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 4 + 3 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 4 + 3, %arg5 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<34 -> 35, 1, 1>} : memref<16x16xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 8, d0 floordiv 2, d1 floordiv 8)>>
          } {timing = #hls.t<34 -> 35, 1, 0>}
        } {timing = #hls.t<16 -> 35, 19, 0>}
      } {loop_directive = #hls.ld<pipeline=true, targetII=18, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=2, iterLatency=35, minII=18>, parallel, timing = #hls.t<0 -> 55, 55, 55>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=8, iterLatency=35, minII=18>, timing = #hls.t<0 -> 163, 163, 163>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=32, iterLatency=35, minII=18>, timing = #hls.t<0 -> 595, 595, 595>}
  return {timing = #hls.t<595 -> 595, 0, 0>}
}
