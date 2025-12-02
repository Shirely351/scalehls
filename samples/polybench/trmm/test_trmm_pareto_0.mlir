func @test_trmm(%arg0: f32, %arg1: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>, %arg2: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=86, bram=0>, timing = #hls.t<0 -> 5368709137, 5368709137, 5368709137>, top_func} {
  affine.for %arg3 = 0 to 1024 {
    affine.for %arg4 = 0 to 2048 {
      affine.for %arg5 = 0 to 256 {
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2, %arg3 * 4] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %7 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %11 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %19 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %23 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %31 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %35 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %37 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %43 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %47 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %49 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %53, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %54, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %55 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.mulf %0, %55 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %57 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.addf %57, %56 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %58, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %59 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.mulf %59, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %60, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %61 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %65 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %66 = arith.mulf %65, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %66, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %67 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %68 = arith.mulf %0, %67 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %69 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %70 = arith.addf %69, %68 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %70, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %71 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %72 = arith.mulf %71, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %72, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %73 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %74 = arith.mulf %0, %73 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %75 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %76 = arith.addf %75, %74 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %76, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %77 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %78 = arith.mulf %77, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %78, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %79 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %80 = arith.mulf %0, %79 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %81 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %82 = arith.addf %81, %80 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %82, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %83 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %84 = arith.mulf %83, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %84, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %85 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %86 = arith.mulf %0, %85 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %87 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %88 = arith.addf %87, %86 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %88, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %89 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %90 = arith.mulf %89, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %90, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
          %91 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %92 = arith.mulf %0, %91 {timing = #hls.t<2 -> 6, 4, 1>} : f32
          %93 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %94 = arith.addf %93, %92 {timing = #hls.t<6 -> 11, 5, 1>} : f32
          affine.store %94, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %95 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %96 = arith.mulf %95, %arg0 {timing = #hls.t<15 -> 19, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (d0 * -4 + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %96, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<19 -> 23, 4, 0>}
        } {timing = #hls.t<0 -> 23, 23, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - d1 * 4 + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2 + 1, %arg3 * 4] {partition_indices = [1, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %9 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %13 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %21 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %25 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %33 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.mulf %0, %33 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %35 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.addf %35, %34 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %36, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %37 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %0, %41 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %43 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.addf %43, %42 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %44, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %45 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.mulf %0, %45 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %47 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.addf %47, %46 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %48, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %49 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %0, %53 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %55 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.addf %55, %54 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %56, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %57 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.mulf %0, %57 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %59 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.addf %59, %58 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %60, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %61 = affine.load %arg2[%arg3 * 4, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<10 -> 14, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<14 -> 19, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        } {timing = #hls.t<8 -> 23, 15, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2, %arg3 * 4 + 1] {partition_indices = [0, 1], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %9 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %21 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %33 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.mulf %0, %33 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %35 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.addf %35, %34 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %36, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %37 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %0, %41 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %43 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.addf %43, %42 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %44, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %45 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.mulf %0, %45 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %47 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.addf %47, %46 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %48, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %49 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %0, %53 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %55 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.addf %55, %54 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %56, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %57 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.mulf %0, %57 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %59 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.addf %59, %58 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %60, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %61 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<9 -> 11, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<11 -> 15, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<15 -> 20, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        } {timing = #hls.t<9 -> 23, 14, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 1) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2 + 1, %arg3 * 4 + 1] {partition_indices = [1, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %11 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %23 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %35 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %47 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %49 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %53, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %54, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %55 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.mulf %0, %55 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %57 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.addf %57, %56 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %58, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %59 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.mulf %59, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %60, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %61 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %65 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %66 = arith.mulf %65, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %66, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %67 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %68 = arith.mulf %0, %67 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %69 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %70 = arith.addf %69, %68 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %70, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %71 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %72 = arith.mulf %71, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %72, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %73 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %74 = arith.mulf %0, %73 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %75 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %76 = arith.addf %75, %74 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %76, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %77 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %78 = arith.mulf %77, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %78, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %79 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %80 = arith.mulf %0, %79 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %81 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %82 = arith.addf %81, %80 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %82, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %83 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %84 = arith.mulf %83, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %84, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %85 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %86 = arith.mulf %0, %85 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %87 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %88 = arith.addf %87, %86 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %88, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %89 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %90 = arith.mulf %89, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %90, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
          %91 = affine.load %arg2[%arg3 * 4 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %92 = arith.mulf %0, %91 {timing = #hls.t<3 -> 7, 4, 1>} : f32
          %93 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %94 = arith.addf %93, %92 {timing = #hls.t<7 -> 12, 5, 1>} : f32
          affine.store %94, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<12 -> 13, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %95 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %96 = arith.mulf %95, %arg0 {timing = #hls.t<16 -> 20, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 1) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %96, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<20 -> 23, 3, 0>}
        } {timing = #hls.t<1 -> 23, 22, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2, %arg3 * 4 + 2] {partition_indices = [0, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %11 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %23 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %35 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %47 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %49 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %53, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %54, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %55 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.mulf %0, %55 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %57 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.addf %57, %56 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %58, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %59 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.mulf %59, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %60, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %61 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %65 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %66 = arith.mulf %65, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %66, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %67 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %68 = arith.mulf %0, %67 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %69 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %70 = arith.addf %69, %68 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %70, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %71 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %72 = arith.mulf %71, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %72, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %73 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %74 = arith.mulf %0, %73 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %75 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %76 = arith.addf %75, %74 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %76, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %77 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %78 = arith.mulf %77, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %78, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %79 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %80 = arith.mulf %0, %79 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %81 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %82 = arith.addf %81, %80 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %82, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %83 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %84 = arith.mulf %83, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %84, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %85 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %86 = arith.mulf %0, %85 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %87 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %88 = arith.addf %87, %86 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %88, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %89 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %90 = arith.mulf %89, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %90, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
          %91 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %92 = arith.mulf %0, %91 {timing = #hls.t<4 -> 8, 4, 1>} : f32
          %93 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %94 = arith.addf %93, %92 {timing = #hls.t<8 -> 13, 5, 1>} : f32
          affine.store %94, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<13 -> 14, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %95 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %96 = arith.mulf %95, %arg0 {timing = #hls.t<17 -> 21, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 2) + d1 * 2 == 0)>(%arg3, %arg4) {
            affine.store %96, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<21 -> 23, 2, 0>}
        } {timing = #hls.t<2 -> 23, 21, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 2) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2 + 1, %arg3 * 4 + 2] {partition_indices = [1, 2], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %9 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %13 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %21 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %25 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %33 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.mulf %0, %33 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %35 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.addf %35, %34 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %36, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %37 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %0, %41 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %43 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.addf %43, %42 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %44, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %45 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.mulf %0, %45 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %47 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.addf %47, %46 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %48, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %49 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %0, %53 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %55 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.addf %55, %54 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %56, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %57 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.mulf %0, %57 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %59 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.addf %59, %58 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %60, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %61 = affine.load %arg2[%arg3 * 4 + 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<12 -> 16, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<16 -> 21, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 23, 13, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2, %arg3 * 4 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %0, %5 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %7 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.addf %7, %6 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %8, %arg2[%arg4 * 2, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %9 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.mulf %0, %9 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %11 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.addf %11, %10 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %12, %arg2[%arg4 * 2, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %0, %17 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %19 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.addf %19, %18 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %20, %arg2[%arg4 * 2, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %21 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.mulf %0, %21 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %23 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.addf %23, %22 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %24, %arg2[%arg4 * 2, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %0, %29 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %31 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.addf %31, %30 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %32, %arg2[%arg4 * 2, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %33 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.mulf %0, %33 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %35 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.addf %35, %34 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %36, %arg2[%arg4 * 2, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %37 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %0, %41 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %43 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.addf %43, %42 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %44, %arg2[%arg4 * 2, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %45 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.mulf %0, %45 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %47 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.addf %47, %46 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %48, %arg2[%arg4 * 2, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %49 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %0, %53 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %55 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.addf %55, %54 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %56, %arg2[%arg4 * 2, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %57 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.mulf %0, %57 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %59 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.addf %59, %58 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %60, %arg2[%arg4 * 2, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %61 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<13 -> 17, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<15 -> 17, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<17 -> 22, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        } {timing = #hls.t<11 -> 23, 12, 0>}
        affine.if affine_set<(d0, d1) : (d0 * 2 - (d1 * 4 + 3) + 1 >= 0)>(%arg4, %arg3) {
          %0 = affine.load %arg1[%arg4 * 2 + 1, %arg3 * 4 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 4, d0 floordiv 2, d1 floordiv 4)>>
          %1 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %2 = arith.mulf %0, %1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %3 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %4 = arith.addf %3, %2 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %4, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %5 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %6 = arith.mulf %5, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %6, %arg2[%arg4 * 2 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %7 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %8 = arith.mulf %0, %7 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %9 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %10 = arith.addf %9, %8 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %10, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %11 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %12 = arith.mulf %11, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %12, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %13 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %14 = arith.mulf %0, %13 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %15 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %16 = arith.addf %15, %14 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %16, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %17 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %18 = arith.mulf %17, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %18, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %19 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %20 = arith.mulf %0, %19 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %21 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %22 = arith.addf %21, %20 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %22, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %23 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %24 = arith.mulf %23, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %24, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %25 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %26 = arith.mulf %0, %25 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %27 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %28 = arith.addf %27, %26 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %28, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %29 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %30 = arith.mulf %29, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %30, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %31 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %32 = arith.mulf %0, %31 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %33 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %34 = arith.addf %33, %32 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %34, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %35 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %36 = arith.mulf %35, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %36, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %37 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %38 = arith.mulf %0, %37 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %39 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %40 = arith.addf %39, %38 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %40, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %41 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %42 = arith.mulf %41, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %42, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %43 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %44 = arith.mulf %0, %43 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %45 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %46 = arith.addf %45, %44 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %46, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %47 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %48 = arith.mulf %47, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %48, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %49 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %50 = arith.mulf %0, %49 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %51 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %52 = arith.addf %51, %50 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %52, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %53 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %54 = arith.mulf %53, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %54, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %55 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %56 = arith.mulf %0, %55 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %57 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %58 = arith.addf %57, %56 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %58, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %59 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %60 = arith.mulf %59, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %60, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %61 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %62 = arith.mulf %0, %61 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %63 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %64 = arith.addf %63, %62 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %64, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %65 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %66 = arith.mulf %65, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %66, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %67 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %68 = arith.mulf %0, %67 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %69 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %70 = arith.addf %69, %68 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %70, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %71 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %72 = arith.mulf %71, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %72, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %73 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %74 = arith.mulf %0, %73 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %75 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %76 = arith.addf %75, %74 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %76, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %77 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %78 = arith.mulf %77, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %78, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %79 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %80 = arith.mulf %0, %79 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %81 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %82 = arith.addf %81, %80 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %82, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %83 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %84 = arith.mulf %83, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %84, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %85 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %86 = arith.mulf %0, %85 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %87 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %88 = arith.addf %87, %86 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %88, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %89 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %90 = arith.mulf %89, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %90, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
          %91 = affine.load %arg2[%arg3 * 4 + 3, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %92 = arith.mulf %0, %91 {timing = #hls.t<6 -> 10, 4, 1>} : f32
          %93 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %94 = arith.addf %93, %92 {timing = #hls.t<10 -> 15, 5, 1>} : f32
          affine.store %94, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %95 = affine.load %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          %96 = arith.mulf %95, %arg0 {timing = #hls.t<18 -> 22, 4, 1>} : f32
          affine.if affine_set<(d0, d1) : (-(d0 * 4 + 3) + d1 * 2 + 1 == 0)>(%arg3, %arg4) {
            affine.store %96, %arg2[%arg4 * 2 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
          } {timing = #hls.t<22 -> 23, 1, 0>}
        } {timing = #hls.t<4 -> 23, 19, 0>}
      } {loop_directive = #hls.ld<pipeline=true, targetII=10, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=256, iterLatency=23, minII=10>, parallel, timing = #hls.t<0 -> 2575, 2575, 2575>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=524288, iterLatency=23, minII=10>, timing = #hls.t<0 -> 5242895, 5242895, 5242895>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=23, minII=10>, timing = #hls.t<0 -> 5368709135, 5368709135, 5368709135>}
  return {timing = #hls.t<5368709135 -> 5368709135, 0, 0>}
}
