func @test_3mm(%arg0: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>, %arg1: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>, %arg2: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>, %arg3: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>, %arg4: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>, %arg5: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>, %arg6: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=215, bram=0>, timing = #hls.t<0 -> 7516192805, 7516192805, 7516192805>, top_func} {
  %cst = arith.constant {timing = #hls.t<0 -> 0, 0, 0>} 0.000000e+00 : f32
  affine.for %arg7 = 0 to 4096 {
    affine.for %arg8 = 0 to 256 {
      affine.for %arg9 = 0 to 512 {
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %0 = affine.load %arg1[%arg8 * 16, %arg7] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %1 = affine.load %arg2[%arg7, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %2 = arith.mulf %0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %3 = affine.load %arg0[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %4 = arith.addf %3, %2 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %4, %arg0[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %5 = affine.load %arg2[%arg7, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %6 = arith.mulf %0, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %7 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %8 = arith.addf %7, %6 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %8, %arg0[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %9 = affine.load %arg2[%arg7, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %10 = arith.mulf %0, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %11 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %12 = arith.addf %11, %10 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %12, %arg0[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %13 = affine.load %arg2[%arg7, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %14 = arith.mulf %0, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %15 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %16 = arith.addf %15, %14 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %16, %arg0[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %17 = affine.load %arg2[%arg7, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %18 = arith.mulf %0, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %19 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %20 = arith.addf %19, %18 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %20, %arg0[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %21 = affine.load %arg2[%arg7, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %22 = arith.mulf %0, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %23 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %24 = arith.addf %23, %22 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %24, %arg0[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %25 = affine.load %arg2[%arg7, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %26 = arith.mulf %0, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %27 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %28 = arith.addf %27, %26 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %28, %arg0[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %29 = affine.load %arg2[%arg7, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %30 = arith.mulf %0, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %31 = affine.load %arg0[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %32 = arith.addf %31, %30 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %32, %arg0[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %33 = affine.load %arg1[%arg8 * 16 + 1, %arg7] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %34 = arith.mulf %33, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %35 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %36 = arith.addf %35, %34 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %36, %arg0[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %37 = arith.mulf %33, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %38 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %39 = arith.addf %38, %37 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %39, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %40 = arith.mulf %33, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %41 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %42 = arith.addf %41, %40 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %42, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %43 = arith.mulf %33, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %44 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %45 = arith.addf %44, %43 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %45, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %46 = arith.mulf %33, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %47 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %48 = arith.addf %47, %46 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %48, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %49 = arith.mulf %33, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %50 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %51 = arith.addf %50, %49 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %51, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %52 = arith.mulf %33, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %53 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %54 = arith.addf %53, %52 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %54, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %55 = arith.mulf %33, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %56 = affine.load %arg0[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %57 = arith.addf %56, %55 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %57, %arg0[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %58 = affine.load %arg1[%arg8 * 16 + 2, %arg7] {partition_indices = [2, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %59 = arith.mulf %58, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %60 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %61 = arith.addf %60, %59 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %61, %arg0[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %62 = arith.mulf %58, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %63 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %64 = arith.addf %63, %62 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %64, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %65 = arith.mulf %58, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %66 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %67 = arith.addf %66, %65 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %67, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %68 = arith.mulf %58, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %69 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %70 = arith.addf %69, %68 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %70, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %71 = arith.mulf %58, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %72 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %73 = arith.addf %72, %71 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %73, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %74 = arith.mulf %58, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %75 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %76 = arith.addf %75, %74 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %76, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %77 = arith.mulf %58, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %78 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %79 = arith.addf %78, %77 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %79, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %80 = arith.mulf %58, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %81 = affine.load %arg0[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %82 = arith.addf %81, %80 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %82, %arg0[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %83 = affine.load %arg1[%arg8 * 16 + 3, %arg7] {partition_indices = [3, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %84 = arith.mulf %83, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %85 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %86 = arith.addf %85, %84 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %86, %arg0[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %87 = arith.mulf %83, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %88 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %89 = arith.addf %88, %87 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %89, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %90 = arith.mulf %83, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %91 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %92 = arith.addf %91, %90 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %92, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %93 = arith.mulf %83, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %94 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %95 = arith.addf %94, %93 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %95, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %96 = arith.mulf %83, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %97 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %98 = arith.addf %97, %96 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %98, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %99 = arith.mulf %83, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %100 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %101 = arith.addf %100, %99 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %101, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %102 = arith.mulf %83, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %103 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %104 = arith.addf %103, %102 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %104, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %105 = arith.mulf %83, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %106 = affine.load %arg0[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %107 = arith.addf %106, %105 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %107, %arg0[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %108 = affine.load %arg1[%arg8 * 16 + 4, %arg7] {partition_indices = [4, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %109 = arith.mulf %108, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %110 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %111 = arith.addf %110, %109 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %111, %arg0[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %112 = arith.mulf %108, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %113 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %114 = arith.addf %113, %112 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %114, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %115 = arith.mulf %108, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %116 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %117 = arith.addf %116, %115 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %117, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %118 = arith.mulf %108, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %119 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %120 = arith.addf %119, %118 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %120, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %121 = arith.mulf %108, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %122 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %123 = arith.addf %122, %121 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %123, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %124 = arith.mulf %108, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %125 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %126 = arith.addf %125, %124 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %126, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %127 = arith.mulf %108, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %128 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %129 = arith.addf %128, %127 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %129, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %130 = arith.mulf %108, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %131 = affine.load %arg0[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %132 = arith.addf %131, %130 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %132, %arg0[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %133 = affine.load %arg1[%arg8 * 16 + 5, %arg7] {partition_indices = [5, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %134 = arith.mulf %133, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %135 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %136 = arith.addf %135, %134 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %136, %arg0[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %137 = arith.mulf %133, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %138 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %139 = arith.addf %138, %137 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %139, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %140 = arith.mulf %133, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %141 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %142 = arith.addf %141, %140 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %142, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %143 = arith.mulf %133, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %144 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %145 = arith.addf %144, %143 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %145, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %146 = arith.mulf %133, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %147 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %148 = arith.addf %147, %146 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %148, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %149 = arith.mulf %133, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %150 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %151 = arith.addf %150, %149 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %151, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %152 = arith.mulf %133, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %153 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %154 = arith.addf %153, %152 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %154, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %155 = arith.mulf %133, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %156 = affine.load %arg0[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %157 = arith.addf %156, %155 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %157, %arg0[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %158 = affine.load %arg1[%arg8 * 16 + 6, %arg7] {partition_indices = [6, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %159 = arith.mulf %158, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %160 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %161 = arith.addf %160, %159 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %161, %arg0[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %162 = arith.mulf %158, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %163 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %164 = arith.addf %163, %162 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %164, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %165 = arith.mulf %158, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %166 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %167 = arith.addf %166, %165 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %167, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %168 = arith.mulf %158, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %169 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %170 = arith.addf %169, %168 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %170, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %171 = arith.mulf %158, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %172 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %173 = arith.addf %172, %171 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %173, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %174 = arith.mulf %158, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %175 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %176 = arith.addf %175, %174 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %176, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %177 = arith.mulf %158, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %178 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %179 = arith.addf %178, %177 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %179, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %180 = arith.mulf %158, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %181 = affine.load %arg0[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %182 = arith.addf %181, %180 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %182, %arg0[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %183 = affine.load %arg1[%arg8 * 16 + 7, %arg7] {partition_indices = [7, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %184 = arith.mulf %183, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %185 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %186 = arith.addf %185, %184 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %186, %arg0[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %187 = arith.mulf %183, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %188 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %189 = arith.addf %188, %187 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %189, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %190 = arith.mulf %183, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %191 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %192 = arith.addf %191, %190 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %192, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %193 = arith.mulf %183, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %194 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %195 = arith.addf %194, %193 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %195, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %196 = arith.mulf %183, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %197 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %198 = arith.addf %197, %196 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %198, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %199 = arith.mulf %183, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %200 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %201 = arith.addf %200, %199 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %201, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %202 = arith.mulf %183, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %203 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %204 = arith.addf %203, %202 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %204, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %205 = arith.mulf %183, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %206 = affine.load %arg0[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %207 = arith.addf %206, %205 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %207, %arg0[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %208 = affine.load %arg1[%arg8 * 16 + 8, %arg7] {partition_indices = [8, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %209 = arith.mulf %208, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %210 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %211 = arith.addf %210, %209 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %211, %arg0[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %212 = arith.mulf %208, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %213 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %214 = arith.addf %213, %212 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %214, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %215 = arith.mulf %208, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %216 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %217 = arith.addf %216, %215 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %217, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %218 = arith.mulf %208, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %219 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %220 = arith.addf %219, %218 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %220, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %221 = arith.mulf %208, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %222 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %223 = arith.addf %222, %221 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %223, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %224 = arith.mulf %208, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %225 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %226 = arith.addf %225, %224 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %226, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %227 = arith.mulf %208, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %228 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %229 = arith.addf %228, %227 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %229, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %230 = arith.mulf %208, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %231 = affine.load %arg0[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %232 = arith.addf %231, %230 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %232, %arg0[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %233 = affine.load %arg1[%arg8 * 16 + 9, %arg7] {partition_indices = [9, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %234 = arith.mulf %233, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %235 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %236 = arith.addf %235, %234 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %236, %arg0[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %237 = arith.mulf %233, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %238 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %239 = arith.addf %238, %237 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %239, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %240 = arith.mulf %233, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %241 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %242 = arith.addf %241, %240 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %242, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %243 = arith.mulf %233, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %244 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %245 = arith.addf %244, %243 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %245, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %246 = arith.mulf %233, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %247 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %248 = arith.addf %247, %246 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %248, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %249 = arith.mulf %233, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %250 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %251 = arith.addf %250, %249 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %251, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %252 = arith.mulf %233, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %253 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %254 = arith.addf %253, %252 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %254, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %255 = arith.mulf %233, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %256 = affine.load %arg0[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %257 = arith.addf %256, %255 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %257, %arg0[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %258 = affine.load %arg1[%arg8 * 16 + 10, %arg7] {partition_indices = [10, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %259 = arith.mulf %258, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %260 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %261 = arith.addf %260, %259 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %261, %arg0[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %262 = arith.mulf %258, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %263 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %264 = arith.addf %263, %262 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %264, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %265 = arith.mulf %258, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %266 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %267 = arith.addf %266, %265 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %267, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %268 = arith.mulf %258, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %269 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %270 = arith.addf %269, %268 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %270, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %271 = arith.mulf %258, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %272 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %273 = arith.addf %272, %271 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %273, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %274 = arith.mulf %258, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %275 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %276 = arith.addf %275, %274 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %276, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %277 = arith.mulf %258, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %278 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %279 = arith.addf %278, %277 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %279, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %280 = arith.mulf %258, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %281 = affine.load %arg0[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %282 = arith.addf %281, %280 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %282, %arg0[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %283 = affine.load %arg1[%arg8 * 16 + 11, %arg7] {partition_indices = [11, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %284 = arith.mulf %283, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %285 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %286 = arith.addf %285, %284 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %286, %arg0[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %287 = arith.mulf %283, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %288 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %289 = arith.addf %288, %287 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %289, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %290 = arith.mulf %283, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %291 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %292 = arith.addf %291, %290 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %292, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %293 = arith.mulf %283, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %294 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %295 = arith.addf %294, %293 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %295, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %296 = arith.mulf %283, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %297 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %298 = arith.addf %297, %296 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %298, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %299 = arith.mulf %283, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %300 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %301 = arith.addf %300, %299 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %301, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %302 = arith.mulf %283, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %303 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %304 = arith.addf %303, %302 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %304, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %305 = arith.mulf %283, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %306 = affine.load %arg0[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %307 = arith.addf %306, %305 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %307, %arg0[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %308 = affine.load %arg1[%arg8 * 16 + 12, %arg7] {partition_indices = [12, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %309 = arith.mulf %308, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %310 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %311 = arith.addf %310, %309 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %311, %arg0[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %312 = arith.mulf %308, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %313 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %314 = arith.addf %313, %312 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %314, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %315 = arith.mulf %308, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %316 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %317 = arith.addf %316, %315 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %317, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %318 = arith.mulf %308, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %319 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %320 = arith.addf %319, %318 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %320, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %321 = arith.mulf %308, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %322 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %323 = arith.addf %322, %321 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %323, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %324 = arith.mulf %308, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %325 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %326 = arith.addf %325, %324 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %326, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %327 = arith.mulf %308, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %328 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %329 = arith.addf %328, %327 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %329, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %330 = arith.mulf %308, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %331 = affine.load %arg0[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %332 = arith.addf %331, %330 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %332, %arg0[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %333 = affine.load %arg1[%arg8 * 16 + 13, %arg7] {partition_indices = [13, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %334 = arith.mulf %333, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %335 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %336 = arith.addf %335, %334 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %336, %arg0[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %337 = arith.mulf %333, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %338 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %339 = arith.addf %338, %337 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %339, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %340 = arith.mulf %333, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %341 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %342 = arith.addf %341, %340 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %342, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %343 = arith.mulf %333, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %344 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %345 = arith.addf %344, %343 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %345, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %346 = arith.mulf %333, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %347 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %348 = arith.addf %347, %346 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %348, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %349 = arith.mulf %333, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %350 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %351 = arith.addf %350, %349 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %351, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %352 = arith.mulf %333, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %353 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %354 = arith.addf %353, %352 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %354, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %355 = arith.mulf %333, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %356 = affine.load %arg0[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %357 = arith.addf %356, %355 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %357, %arg0[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %358 = affine.load %arg1[%arg8 * 16 + 14, %arg7] {partition_indices = [14, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %359 = arith.mulf %358, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %360 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %361 = arith.addf %360, %359 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %361, %arg0[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %362 = arith.mulf %358, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %363 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %364 = arith.addf %363, %362 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %364, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %365 = arith.mulf %358, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %366 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %367 = arith.addf %366, %365 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %367, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %368 = arith.mulf %358, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %369 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %370 = arith.addf %369, %368 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %370, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %371 = arith.mulf %358, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %372 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %373 = arith.addf %372, %371 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %373, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %374 = arith.mulf %358, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %375 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %376 = arith.addf %375, %374 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %376, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %377 = arith.mulf %358, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %378 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %379 = arith.addf %378, %377 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %379, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %380 = arith.mulf %358, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %381 = affine.load %arg0[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %382 = arith.addf %381, %380 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %382, %arg0[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %383 = affine.load %arg1[%arg8 * 16 + 15, %arg7] {partition_indices = [15, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, 0, d0 floordiv 16, d1)>>
        %384 = arith.mulf %383, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %385 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %386 = arith.addf %385, %384 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %386, %arg0[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %387 = arith.mulf %383, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %388 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %389 = arith.addf %388, %387 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %389, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %390 = arith.mulf %383, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %391 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %392 = arith.addf %391, %390 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %392, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %393 = arith.mulf %383, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %394 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %395 = arith.addf %394, %393 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %395, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %396 = arith.mulf %383, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %397 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %398 = arith.addf %397, %396 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %398, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %399 = arith.mulf %383, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %400 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %401 = arith.addf %400, %399 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %401, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %402 = arith.mulf %383, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %403 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %404 = arith.addf %403, %402 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %404, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %405 = arith.mulf %383, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %406 = affine.load %arg0[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %407 = arith.addf %406, %405 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %407, %arg0[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=3, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=512, iterLatency=12, minII=3>, parallel, timing = #hls.t<5905580056 -> 5905581603, 1547, 1547>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=12, minII=3>, parallel, timing = #hls.t<5905580056 -> 5905973283, 393227, 393227>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=12, minII=3>, timing = #hls.t<0 -> 1610612747, 1610612747, 1610612747>}
  affine.for %arg7 = 0 to 4096 {
    affine.for %arg8 = 0 to 512 {
      affine.for %arg9 = 0 to 256 {
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16] {partition_indices = [0, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %0 = affine.load %arg4[%arg8 * 8, %arg7] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %1 = affine.load %arg5[%arg7, %arg9 * 16] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %2 = arith.mulf %0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %3 = affine.load %arg3[%arg8 * 8, %arg9 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %4 = arith.addf %3, %2 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %4, %arg3[%arg8 * 8, %arg9 * 16] {partition_indices = [0, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %5 = affine.load %arg5[%arg7, %arg9 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %6 = arith.mulf %0, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %7 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %8 = arith.addf %7, %6 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %8, %arg3[%arg8 * 8, %arg9 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %9 = affine.load %arg5[%arg7, %arg9 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %10 = arith.mulf %0, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %11 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %12 = arith.addf %11, %10 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %12, %arg3[%arg8 * 8, %arg9 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %13 = affine.load %arg5[%arg7, %arg9 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %14 = arith.mulf %0, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %15 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %16 = arith.addf %15, %14 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %16, %arg3[%arg8 * 8, %arg9 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %17 = affine.load %arg5[%arg7, %arg9 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %18 = arith.mulf %0, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %19 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %20 = arith.addf %19, %18 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %20, %arg3[%arg8 * 8, %arg9 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %21 = affine.load %arg5[%arg7, %arg9 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %22 = arith.mulf %0, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %23 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %24 = arith.addf %23, %22 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %24, %arg3[%arg8 * 8, %arg9 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %25 = affine.load %arg5[%arg7, %arg9 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %26 = arith.mulf %0, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %27 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %28 = arith.addf %27, %26 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %28, %arg3[%arg8 * 8, %arg9 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %29 = affine.load %arg5[%arg7, %arg9 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %30 = arith.mulf %0, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %31 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %32 = arith.addf %31, %30 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %32, %arg3[%arg8 * 8, %arg9 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %33 = affine.load %arg5[%arg7, %arg9 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %34 = arith.mulf %0, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %35 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %36 = arith.addf %35, %34 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %36, %arg3[%arg8 * 8, %arg9 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %37 = affine.load %arg5[%arg7, %arg9 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %38 = arith.mulf %0, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %39 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %40 = arith.addf %39, %38 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %40, %arg3[%arg8 * 8, %arg9 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %41 = affine.load %arg5[%arg7, %arg9 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %42 = arith.mulf %0, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %43 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %44 = arith.addf %43, %42 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %44, %arg3[%arg8 * 8, %arg9 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %45 = affine.load %arg5[%arg7, %arg9 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %46 = arith.mulf %0, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %47 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %48 = arith.addf %47, %46 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %48, %arg3[%arg8 * 8, %arg9 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %49 = affine.load %arg5[%arg7, %arg9 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %50 = arith.mulf %0, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %51 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %52 = arith.addf %51, %50 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %52, %arg3[%arg8 * 8, %arg9 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %53 = affine.load %arg5[%arg7, %arg9 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %54 = arith.mulf %0, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %55 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %56 = arith.addf %55, %54 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %56, %arg3[%arg8 * 8, %arg9 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %57 = affine.load %arg5[%arg7, %arg9 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %58 = arith.mulf %0, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %59 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %60 = arith.addf %59, %58 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %60, %arg3[%arg8 * 8, %arg9 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8, %arg9 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %61 = affine.load %arg5[%arg7, %arg9 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %62 = arith.mulf %0, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %63 = affine.load %arg3[%arg8 * 8, %arg9 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %64 = arith.addf %63, %62 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %64, %arg3[%arg8 * 8, %arg9 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16] {partition_indices = [1, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %65 = affine.load %arg4[%arg8 * 8 + 1, %arg7] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %66 = arith.mulf %65, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %67 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %68 = arith.addf %67, %66 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %68, %arg3[%arg8 * 8 + 1, %arg9 * 16] {partition_indices = [1, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %69 = arith.mulf %65, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %70 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %71 = arith.addf %70, %69 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %71, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %72 = arith.mulf %65, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %73 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %74 = arith.addf %73, %72 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %74, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %75 = arith.mulf %65, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %76 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %77 = arith.addf %76, %75 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %77, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %78 = arith.mulf %65, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %79 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %80 = arith.addf %79, %78 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %80, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %81 = arith.mulf %65, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %82 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %83 = arith.addf %82, %81 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %83, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %84 = arith.mulf %65, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %85 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %86 = arith.addf %85, %84 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %86, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %87 = arith.mulf %65, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %88 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %89 = arith.addf %88, %87 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %89, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %90 = arith.mulf %65, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %91 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %92 = arith.addf %91, %90 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %92, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %93 = arith.mulf %65, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %94 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %95 = arith.addf %94, %93 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %95, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %96 = arith.mulf %65, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %97 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %98 = arith.addf %97, %96 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %98, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %99 = arith.mulf %65, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %100 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %101 = arith.addf %100, %99 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %101, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %102 = arith.mulf %65, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %103 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %104 = arith.addf %103, %102 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %104, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %105 = arith.mulf %65, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %106 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %107 = arith.addf %106, %105 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %107, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %108 = arith.mulf %65, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %109 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %110 = arith.addf %109, %108 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %110, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %111 = arith.mulf %65, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %112 = affine.load %arg3[%arg8 * 8 + 1, %arg9 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %113 = arith.addf %112, %111 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %113, %arg3[%arg8 * 8 + 1, %arg9 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16] {partition_indices = [2, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %114 = affine.load %arg4[%arg8 * 8 + 2, %arg7] {partition_indices = [2, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %115 = arith.mulf %114, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %116 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16] {partition_indices = [2, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %117 = arith.addf %116, %115 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %117, %arg3[%arg8 * 8 + 2, %arg9 * 16] {partition_indices = [2, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %118 = arith.mulf %114, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %119 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %120 = arith.addf %119, %118 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %120, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %121 = arith.mulf %114, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %122 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %123 = arith.addf %122, %121 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %123, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %124 = arith.mulf %114, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %125 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %126 = arith.addf %125, %124 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %126, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %127 = arith.mulf %114, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %128 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %129 = arith.addf %128, %127 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %129, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %130 = arith.mulf %114, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %131 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %132 = arith.addf %131, %130 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %132, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %133 = arith.mulf %114, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %134 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %135 = arith.addf %134, %133 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %135, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %136 = arith.mulf %114, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %137 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %138 = arith.addf %137, %136 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %138, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %139 = arith.mulf %114, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %140 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %141 = arith.addf %140, %139 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %141, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %142 = arith.mulf %114, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %143 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %144 = arith.addf %143, %142 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %144, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %145 = arith.mulf %114, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %146 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %147 = arith.addf %146, %145 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %147, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %148 = arith.mulf %114, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %149 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %150 = arith.addf %149, %148 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %150, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %151 = arith.mulf %114, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %152 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %153 = arith.addf %152, %151 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %153, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %154 = arith.mulf %114, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %155 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %156 = arith.addf %155, %154 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %156, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %157 = arith.mulf %114, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %158 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %159 = arith.addf %158, %157 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %159, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %160 = arith.mulf %114, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %161 = affine.load %arg3[%arg8 * 8 + 2, %arg9 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %162 = arith.addf %161, %160 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %162, %arg3[%arg8 * 8 + 2, %arg9 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16] {partition_indices = [3, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %163 = affine.load %arg4[%arg8 * 8 + 3, %arg7] {partition_indices = [3, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %164 = arith.mulf %163, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %165 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16] {partition_indices = [3, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %166 = arith.addf %165, %164 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %166, %arg3[%arg8 * 8 + 3, %arg9 * 16] {partition_indices = [3, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %167 = arith.mulf %163, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %168 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %169 = arith.addf %168, %167 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %169, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %170 = arith.mulf %163, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %171 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %172 = arith.addf %171, %170 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %172, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %173 = arith.mulf %163, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %174 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %175 = arith.addf %174, %173 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %175, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %176 = arith.mulf %163, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %177 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %178 = arith.addf %177, %176 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %178, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %179 = arith.mulf %163, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %180 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %181 = arith.addf %180, %179 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %181, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %182 = arith.mulf %163, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %183 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %184 = arith.addf %183, %182 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %184, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %185 = arith.mulf %163, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %186 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %187 = arith.addf %186, %185 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %187, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %188 = arith.mulf %163, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %189 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %190 = arith.addf %189, %188 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %190, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %191 = arith.mulf %163, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %192 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %193 = arith.addf %192, %191 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %193, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %194 = arith.mulf %163, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %195 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %196 = arith.addf %195, %194 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %196, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %197 = arith.mulf %163, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %198 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %199 = arith.addf %198, %197 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %199, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %200 = arith.mulf %163, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %201 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %202 = arith.addf %201, %200 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %202, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %203 = arith.mulf %163, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %204 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %205 = arith.addf %204, %203 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %205, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %206 = arith.mulf %163, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %207 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %208 = arith.addf %207, %206 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %208, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %209 = arith.mulf %163, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %210 = affine.load %arg3[%arg8 * 8 + 3, %arg9 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %211 = arith.addf %210, %209 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %211, %arg3[%arg8 * 8 + 3, %arg9 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16] {partition_indices = [4, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %212 = affine.load %arg4[%arg8 * 8 + 4, %arg7] {partition_indices = [4, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %213 = arith.mulf %212, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %214 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16] {partition_indices = [4, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %215 = arith.addf %214, %213 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %215, %arg3[%arg8 * 8 + 4, %arg9 * 16] {partition_indices = [4, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 1] {partition_indices = [4, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %216 = arith.mulf %212, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %217 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 1] {partition_indices = [4, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %218 = arith.addf %217, %216 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %218, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 1] {partition_indices = [4, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 2] {partition_indices = [4, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %219 = arith.mulf %212, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %220 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 2] {partition_indices = [4, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %221 = arith.addf %220, %219 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %221, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 2] {partition_indices = [4, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 3] {partition_indices = [4, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %222 = arith.mulf %212, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %223 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 3] {partition_indices = [4, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %224 = arith.addf %223, %222 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %224, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 3] {partition_indices = [4, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 4] {partition_indices = [4, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %225 = arith.mulf %212, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %226 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 4] {partition_indices = [4, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %227 = arith.addf %226, %225 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %227, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 4] {partition_indices = [4, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 5] {partition_indices = [4, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %228 = arith.mulf %212, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %229 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 5] {partition_indices = [4, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %230 = arith.addf %229, %228 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %230, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 5] {partition_indices = [4, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 6] {partition_indices = [4, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %231 = arith.mulf %212, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %232 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 6] {partition_indices = [4, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %233 = arith.addf %232, %231 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %233, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 6] {partition_indices = [4, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 7] {partition_indices = [4, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %234 = arith.mulf %212, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %235 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 7] {partition_indices = [4, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %236 = arith.addf %235, %234 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %236, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 7] {partition_indices = [4, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 8] {partition_indices = [4, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %237 = arith.mulf %212, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %238 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 8] {partition_indices = [4, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %239 = arith.addf %238, %237 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %239, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 8] {partition_indices = [4, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 9] {partition_indices = [4, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %240 = arith.mulf %212, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %241 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 9] {partition_indices = [4, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %242 = arith.addf %241, %240 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %242, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 9] {partition_indices = [4, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 10] {partition_indices = [4, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %243 = arith.mulf %212, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %244 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 10] {partition_indices = [4, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %245 = arith.addf %244, %243 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %245, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 10] {partition_indices = [4, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 11] {partition_indices = [4, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %246 = arith.mulf %212, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %247 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 11] {partition_indices = [4, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %248 = arith.addf %247, %246 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %248, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 11] {partition_indices = [4, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 12] {partition_indices = [4, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %249 = arith.mulf %212, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %250 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 12] {partition_indices = [4, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %251 = arith.addf %250, %249 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %251, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 12] {partition_indices = [4, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 13] {partition_indices = [4, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %252 = arith.mulf %212, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %253 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 13] {partition_indices = [4, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %254 = arith.addf %253, %252 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %254, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 13] {partition_indices = [4, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 14] {partition_indices = [4, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %255 = arith.mulf %212, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %256 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 14] {partition_indices = [4, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %257 = arith.addf %256, %255 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %257, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 14] {partition_indices = [4, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 15] {partition_indices = [4, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %258 = arith.mulf %212, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %259 = affine.load %arg3[%arg8 * 8 + 4, %arg9 * 16 + 15] {partition_indices = [4, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %260 = arith.addf %259, %258 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %260, %arg3[%arg8 * 8 + 4, %arg9 * 16 + 15] {partition_indices = [4, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16] {partition_indices = [5, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %261 = affine.load %arg4[%arg8 * 8 + 5, %arg7] {partition_indices = [5, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %262 = arith.mulf %261, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %263 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16] {partition_indices = [5, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %264 = arith.addf %263, %262 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %264, %arg3[%arg8 * 8 + 5, %arg9 * 16] {partition_indices = [5, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 1] {partition_indices = [5, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %265 = arith.mulf %261, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %266 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 1] {partition_indices = [5, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %267 = arith.addf %266, %265 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %267, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 1] {partition_indices = [5, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 2] {partition_indices = [5, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %268 = arith.mulf %261, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %269 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 2] {partition_indices = [5, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %270 = arith.addf %269, %268 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %270, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 2] {partition_indices = [5, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 3] {partition_indices = [5, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %271 = arith.mulf %261, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %272 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 3] {partition_indices = [5, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %273 = arith.addf %272, %271 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %273, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 3] {partition_indices = [5, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 4] {partition_indices = [5, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %274 = arith.mulf %261, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %275 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 4] {partition_indices = [5, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %276 = arith.addf %275, %274 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %276, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 4] {partition_indices = [5, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 5] {partition_indices = [5, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %277 = arith.mulf %261, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %278 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 5] {partition_indices = [5, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %279 = arith.addf %278, %277 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %279, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 5] {partition_indices = [5, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 6] {partition_indices = [5, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %280 = arith.mulf %261, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %281 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 6] {partition_indices = [5, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %282 = arith.addf %281, %280 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %282, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 6] {partition_indices = [5, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 7] {partition_indices = [5, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %283 = arith.mulf %261, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %284 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 7] {partition_indices = [5, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %285 = arith.addf %284, %283 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %285, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 7] {partition_indices = [5, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 8] {partition_indices = [5, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %286 = arith.mulf %261, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %287 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 8] {partition_indices = [5, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %288 = arith.addf %287, %286 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %288, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 8] {partition_indices = [5, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 9] {partition_indices = [5, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %289 = arith.mulf %261, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %290 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 9] {partition_indices = [5, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %291 = arith.addf %290, %289 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %291, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 9] {partition_indices = [5, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 10] {partition_indices = [5, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %292 = arith.mulf %261, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %293 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 10] {partition_indices = [5, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %294 = arith.addf %293, %292 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %294, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 10] {partition_indices = [5, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 11] {partition_indices = [5, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %295 = arith.mulf %261, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %296 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 11] {partition_indices = [5, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %297 = arith.addf %296, %295 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %297, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 11] {partition_indices = [5, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 12] {partition_indices = [5, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %298 = arith.mulf %261, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %299 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 12] {partition_indices = [5, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %300 = arith.addf %299, %298 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %300, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 12] {partition_indices = [5, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 13] {partition_indices = [5, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %301 = arith.mulf %261, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %302 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 13] {partition_indices = [5, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %303 = arith.addf %302, %301 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %303, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 13] {partition_indices = [5, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 14] {partition_indices = [5, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %304 = arith.mulf %261, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %305 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 14] {partition_indices = [5, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %306 = arith.addf %305, %304 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %306, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 14] {partition_indices = [5, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 15] {partition_indices = [5, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %307 = arith.mulf %261, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %308 = affine.load %arg3[%arg8 * 8 + 5, %arg9 * 16 + 15] {partition_indices = [5, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %309 = arith.addf %308, %307 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %309, %arg3[%arg8 * 8 + 5, %arg9 * 16 + 15] {partition_indices = [5, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16] {partition_indices = [6, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %310 = affine.load %arg4[%arg8 * 8 + 6, %arg7] {partition_indices = [6, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %311 = arith.mulf %310, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %312 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16] {partition_indices = [6, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %313 = arith.addf %312, %311 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %313, %arg3[%arg8 * 8 + 6, %arg9 * 16] {partition_indices = [6, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 1] {partition_indices = [6, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %314 = arith.mulf %310, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %315 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 1] {partition_indices = [6, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %316 = arith.addf %315, %314 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %316, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 1] {partition_indices = [6, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 2] {partition_indices = [6, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %317 = arith.mulf %310, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %318 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 2] {partition_indices = [6, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %319 = arith.addf %318, %317 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %319, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 2] {partition_indices = [6, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 3] {partition_indices = [6, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %320 = arith.mulf %310, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %321 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 3] {partition_indices = [6, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %322 = arith.addf %321, %320 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %322, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 3] {partition_indices = [6, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 4] {partition_indices = [6, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %323 = arith.mulf %310, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %324 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 4] {partition_indices = [6, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %325 = arith.addf %324, %323 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %325, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 4] {partition_indices = [6, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 5] {partition_indices = [6, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %326 = arith.mulf %310, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %327 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 5] {partition_indices = [6, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %328 = arith.addf %327, %326 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %328, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 5] {partition_indices = [6, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 6] {partition_indices = [6, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %329 = arith.mulf %310, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %330 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 6] {partition_indices = [6, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %331 = arith.addf %330, %329 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %331, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 6] {partition_indices = [6, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 7] {partition_indices = [6, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %332 = arith.mulf %310, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %333 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 7] {partition_indices = [6, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %334 = arith.addf %333, %332 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %334, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 7] {partition_indices = [6, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 8] {partition_indices = [6, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %335 = arith.mulf %310, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %336 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 8] {partition_indices = [6, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %337 = arith.addf %336, %335 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %337, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 8] {partition_indices = [6, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 9] {partition_indices = [6, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %338 = arith.mulf %310, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %339 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 9] {partition_indices = [6, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %340 = arith.addf %339, %338 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %340, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 9] {partition_indices = [6, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 10] {partition_indices = [6, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %341 = arith.mulf %310, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %342 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 10] {partition_indices = [6, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %343 = arith.addf %342, %341 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %343, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 10] {partition_indices = [6, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 11] {partition_indices = [6, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %344 = arith.mulf %310, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %345 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 11] {partition_indices = [6, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %346 = arith.addf %345, %344 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %346, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 11] {partition_indices = [6, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 12] {partition_indices = [6, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %347 = arith.mulf %310, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %348 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 12] {partition_indices = [6, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %349 = arith.addf %348, %347 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %349, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 12] {partition_indices = [6, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 13] {partition_indices = [6, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %350 = arith.mulf %310, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %351 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 13] {partition_indices = [6, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %352 = arith.addf %351, %350 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %352, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 13] {partition_indices = [6, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 14] {partition_indices = [6, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %353 = arith.mulf %310, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %354 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 14] {partition_indices = [6, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %355 = arith.addf %354, %353 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %355, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 14] {partition_indices = [6, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 15] {partition_indices = [6, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %356 = arith.mulf %310, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %357 = affine.load %arg3[%arg8 * 8 + 6, %arg9 * 16 + 15] {partition_indices = [6, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %358 = arith.addf %357, %356 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %358, %arg3[%arg8 * 8 + 6, %arg9 * 16 + 15] {partition_indices = [6, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16] {partition_indices = [7, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %359 = affine.load %arg4[%arg8 * 8 + 7, %arg7] {partition_indices = [7, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %360 = arith.mulf %359, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %361 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16] {partition_indices = [7, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %362 = arith.addf %361, %360 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %362, %arg3[%arg8 * 8 + 7, %arg9 * 16] {partition_indices = [7, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 1] {partition_indices = [7, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %363 = arith.mulf %359, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %364 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 1] {partition_indices = [7, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %365 = arith.addf %364, %363 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %365, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 1] {partition_indices = [7, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 2] {partition_indices = [7, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %366 = arith.mulf %359, %9 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %367 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 2] {partition_indices = [7, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %368 = arith.addf %367, %366 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %368, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 2] {partition_indices = [7, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 3] {partition_indices = [7, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %369 = arith.mulf %359, %13 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %370 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 3] {partition_indices = [7, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %371 = arith.addf %370, %369 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %371, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 3] {partition_indices = [7, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 4] {partition_indices = [7, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %372 = arith.mulf %359, %17 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %373 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 4] {partition_indices = [7, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %374 = arith.addf %373, %372 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %374, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 4] {partition_indices = [7, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 5] {partition_indices = [7, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %375 = arith.mulf %359, %21 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %376 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 5] {partition_indices = [7, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %377 = arith.addf %376, %375 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %377, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 5] {partition_indices = [7, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 6] {partition_indices = [7, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %378 = arith.mulf %359, %25 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %379 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 6] {partition_indices = [7, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %380 = arith.addf %379, %378 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %380, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 6] {partition_indices = [7, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 7] {partition_indices = [7, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %381 = arith.mulf %359, %29 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %382 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 7] {partition_indices = [7, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %383 = arith.addf %382, %381 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %383, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 7] {partition_indices = [7, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 8] {partition_indices = [7, 8], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %384 = arith.mulf %359, %33 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %385 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 8] {partition_indices = [7, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %386 = arith.addf %385, %384 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %386, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 8] {partition_indices = [7, 8], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 9] {partition_indices = [7, 9], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %387 = arith.mulf %359, %37 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %388 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 9] {partition_indices = [7, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %389 = arith.addf %388, %387 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %389, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 9] {partition_indices = [7, 9], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 10] {partition_indices = [7, 10], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %390 = arith.mulf %359, %41 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %391 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 10] {partition_indices = [7, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %392 = arith.addf %391, %390 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %392, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 10] {partition_indices = [7, 10], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 11] {partition_indices = [7, 11], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %393 = arith.mulf %359, %45 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %394 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 11] {partition_indices = [7, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %395 = arith.addf %394, %393 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %395, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 11] {partition_indices = [7, 11], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 12] {partition_indices = [7, 12], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %396 = arith.mulf %359, %49 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %397 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 12] {partition_indices = [7, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %398 = arith.addf %397, %396 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %398, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 12] {partition_indices = [7, 12], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 13] {partition_indices = [7, 13], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %399 = arith.mulf %359, %53 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %400 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 13] {partition_indices = [7, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %401 = arith.addf %400, %399 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %401, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 13] {partition_indices = [7, 13], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 14] {partition_indices = [7, 14], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %402 = arith.mulf %359, %57 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %403 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 14] {partition_indices = [7, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %404 = arith.addf %403, %402 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %404, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 14] {partition_indices = [7, 14], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 15] {partition_indices = [7, 15], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %405 = arith.mulf %359, %61 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %406 = affine.load %arg3[%arg8 * 8 + 7, %arg9 * 16 + 15] {partition_indices = [7, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %407 = arith.addf %406, %405 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %407, %arg3[%arg8 * 8 + 7, %arg9 * 16 + 15] {partition_indices = [7, 15], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=3, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=256, iterLatency=12, minII=3>, parallel, timing = #hls.t<4294967309 -> 4294968088, 779, 779>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=12, minII=3>, parallel, timing = #hls.t<4294967309 -> 4295360536, 393227, 393227>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=12, minII=3>, timing = #hls.t<1610612747 -> 3221225494, 1610612747, 1610612747>}
  affine.for %arg7 = 0 to 4096 {
    affine.for %arg8 = 0 to 256 {
      affine.for %arg9 = 0 to 512 {
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %0 = affine.load %arg0[%arg8 * 16, %arg7] {max_mux_size = 8 : i64, partition_indices = [0, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %1 = affine.load %arg3[%arg7, %arg9 * 8] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %2 = arith.mulf %0, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %3 = affine.load %arg6[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %4 = arith.addf %3, %2 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %4, %arg6[%arg8 * 16, %arg9 * 8] {partition_indices = [0, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %5 = affine.load %arg3[%arg7, %arg9 * 8 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<1 -> 3, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %6 = arith.mulf %0, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %7 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %8 = arith.addf %7, %6 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %8, %arg6[%arg8 * 16, %arg9 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %9 = affine.load %arg3[%arg7, %arg9 * 8 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %10 = arith.mulf %0, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %11 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %12 = arith.addf %11, %10 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %12, %arg6[%arg8 * 16, %arg9 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %13 = affine.load %arg3[%arg7, %arg9 * 8 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<3 -> 5, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %14 = arith.mulf %0, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %15 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %16 = arith.addf %15, %14 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %16, %arg6[%arg8 * 16, %arg9 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %17 = affine.load %arg3[%arg7, %arg9 * 8 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %18 = arith.mulf %0, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %19 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %20 = arith.addf %19, %18 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %20, %arg6[%arg8 * 16, %arg9 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %21 = affine.load %arg3[%arg7, %arg9 * 8 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<5 -> 7, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %22 = arith.mulf %0, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %23 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %24 = arith.addf %23, %22 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %24, %arg6[%arg8 * 16, %arg9 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %25 = affine.load %arg3[%arg7, %arg9 * 8 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %26 = arith.mulf %0, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %27 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %28 = arith.addf %27, %26 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %28, %arg6[%arg8 * 16, %arg9 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %29 = affine.load %arg3[%arg7, %arg9 * 8 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
        %30 = arith.mulf %0, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %31 = affine.load %arg6[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %32 = arith.addf %31, %30 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %32, %arg6[%arg8 * 16, %arg9 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %33 = affine.load %arg0[%arg8 * 16 + 1, %arg7] {max_mux_size = 8 : i64, partition_indices = [1, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %34 = arith.mulf %33, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %35 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %36 = arith.addf %35, %34 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %36, %arg6[%arg8 * 16 + 1, %arg9 * 8] {partition_indices = [1, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %37 = arith.mulf %33, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %38 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %39 = arith.addf %38, %37 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %39, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %40 = arith.mulf %33, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %41 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %42 = arith.addf %41, %40 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %42, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %43 = arith.mulf %33, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %44 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %45 = arith.addf %44, %43 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %45, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %46 = arith.mulf %33, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %47 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %48 = arith.addf %47, %46 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %48, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %49 = arith.mulf %33, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %50 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %51 = arith.addf %50, %49 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %51, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %52 = arith.mulf %33, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %53 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %54 = arith.addf %53, %52 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %54, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %55 = arith.mulf %33, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %56 = affine.load %arg6[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %57 = arith.addf %56, %55 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %57, %arg6[%arg8 * 16 + 1, %arg9 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %58 = affine.load %arg0[%arg8 * 16 + 2, %arg7] {max_mux_size = 8 : i64, partition_indices = [2, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %59 = arith.mulf %58, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %60 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %61 = arith.addf %60, %59 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %61, %arg6[%arg8 * 16 + 2, %arg9 * 8] {partition_indices = [2, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %62 = arith.mulf %58, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %63 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %64 = arith.addf %63, %62 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %64, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %65 = arith.mulf %58, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %66 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %67 = arith.addf %66, %65 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %67, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %68 = arith.mulf %58, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %69 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %70 = arith.addf %69, %68 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %70, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %71 = arith.mulf %58, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %72 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %73 = arith.addf %72, %71 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %73, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %74 = arith.mulf %58, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %75 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %76 = arith.addf %75, %74 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %76, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %77 = arith.mulf %58, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %78 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %79 = arith.addf %78, %77 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %79, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %80 = arith.mulf %58, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %81 = affine.load %arg6[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %82 = arith.addf %81, %80 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %82, %arg6[%arg8 * 16 + 2, %arg9 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %83 = affine.load %arg0[%arg8 * 16 + 3, %arg7] {max_mux_size = 8 : i64, partition_indices = [3, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %84 = arith.mulf %83, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %85 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %86 = arith.addf %85, %84 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %86, %arg6[%arg8 * 16 + 3, %arg9 * 8] {partition_indices = [3, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %87 = arith.mulf %83, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %88 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %89 = arith.addf %88, %87 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %89, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %90 = arith.mulf %83, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %91 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %92 = arith.addf %91, %90 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %92, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %93 = arith.mulf %83, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %94 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %95 = arith.addf %94, %93 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %95, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %96 = arith.mulf %83, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %97 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %98 = arith.addf %97, %96 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %98, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %99 = arith.mulf %83, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %100 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %101 = arith.addf %100, %99 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %101, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %102 = arith.mulf %83, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %103 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %104 = arith.addf %103, %102 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %104, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %105 = arith.mulf %83, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %106 = affine.load %arg6[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %107 = arith.addf %106, %105 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %107, %arg6[%arg8 * 16 + 3, %arg9 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %108 = affine.load %arg0[%arg8 * 16 + 4, %arg7] {max_mux_size = 8 : i64, partition_indices = [4, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %109 = arith.mulf %108, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %110 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %111 = arith.addf %110, %109 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %111, %arg6[%arg8 * 16 + 4, %arg9 * 8] {partition_indices = [4, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %112 = arith.mulf %108, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %113 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %114 = arith.addf %113, %112 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %114, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %115 = arith.mulf %108, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %116 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %117 = arith.addf %116, %115 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %117, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %118 = arith.mulf %108, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %119 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %120 = arith.addf %119, %118 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %120, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %121 = arith.mulf %108, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %122 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %123 = arith.addf %122, %121 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %123, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %124 = arith.mulf %108, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %125 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %126 = arith.addf %125, %124 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %126, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %127 = arith.mulf %108, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %128 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %129 = arith.addf %128, %127 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %129, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %130 = arith.mulf %108, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %131 = affine.load %arg6[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %132 = arith.addf %131, %130 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %132, %arg6[%arg8 * 16 + 4, %arg9 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %133 = affine.load %arg0[%arg8 * 16 + 5, %arg7] {max_mux_size = 8 : i64, partition_indices = [5, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %134 = arith.mulf %133, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %135 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %136 = arith.addf %135, %134 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %136, %arg6[%arg8 * 16 + 5, %arg9 * 8] {partition_indices = [5, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %137 = arith.mulf %133, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %138 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %139 = arith.addf %138, %137 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %139, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %140 = arith.mulf %133, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %141 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %142 = arith.addf %141, %140 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %142, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %143 = arith.mulf %133, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %144 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %145 = arith.addf %144, %143 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %145, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %146 = arith.mulf %133, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %147 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %148 = arith.addf %147, %146 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %148, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %149 = arith.mulf %133, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %150 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %151 = arith.addf %150, %149 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %151, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %152 = arith.mulf %133, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %153 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %154 = arith.addf %153, %152 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %154, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %155 = arith.mulf %133, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %156 = affine.load %arg6[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %157 = arith.addf %156, %155 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %157, %arg6[%arg8 * 16 + 5, %arg9 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %158 = affine.load %arg0[%arg8 * 16 + 6, %arg7] {max_mux_size = 8 : i64, partition_indices = [6, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %159 = arith.mulf %158, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %160 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %161 = arith.addf %160, %159 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %161, %arg6[%arg8 * 16 + 6, %arg9 * 8] {partition_indices = [6, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %162 = arith.mulf %158, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %163 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %164 = arith.addf %163, %162 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %164, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %165 = arith.mulf %158, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %166 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %167 = arith.addf %166, %165 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %167, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %168 = arith.mulf %158, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %169 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %170 = arith.addf %169, %168 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %170, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %171 = arith.mulf %158, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %172 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %173 = arith.addf %172, %171 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %173, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %174 = arith.mulf %158, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %175 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %176 = arith.addf %175, %174 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %176, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %177 = arith.mulf %158, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %178 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %179 = arith.addf %178, %177 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %179, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %180 = arith.mulf %158, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %181 = affine.load %arg6[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %182 = arith.addf %181, %180 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %182, %arg6[%arg8 * 16 + 6, %arg9 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %183 = affine.load %arg0[%arg8 * 16 + 7, %arg7] {max_mux_size = 8 : i64, partition_indices = [7, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %184 = arith.mulf %183, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %185 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %186 = arith.addf %185, %184 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %186, %arg6[%arg8 * 16 + 7, %arg9 * 8] {partition_indices = [7, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %187 = arith.mulf %183, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %188 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %189 = arith.addf %188, %187 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %189, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %190 = arith.mulf %183, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %191 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %192 = arith.addf %191, %190 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %192, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %193 = arith.mulf %183, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %194 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %195 = arith.addf %194, %193 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %195, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %196 = arith.mulf %183, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %197 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %198 = arith.addf %197, %196 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %198, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %199 = arith.mulf %183, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %200 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %201 = arith.addf %200, %199 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %201, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %202 = arith.mulf %183, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %203 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %204 = arith.addf %203, %202 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %204, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %205 = arith.mulf %183, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %206 = affine.load %arg6[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %207 = arith.addf %206, %205 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %207, %arg6[%arg8 * 16 + 7, %arg9 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %208 = affine.load %arg0[%arg8 * 16 + 8, %arg7] {max_mux_size = 8 : i64, partition_indices = [8, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %209 = arith.mulf %208, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %210 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %211 = arith.addf %210, %209 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %211, %arg6[%arg8 * 16 + 8, %arg9 * 8] {partition_indices = [8, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %212 = arith.mulf %208, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %213 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %214 = arith.addf %213, %212 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %214, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %215 = arith.mulf %208, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %216 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %217 = arith.addf %216, %215 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %217, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %218 = arith.mulf %208, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %219 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %220 = arith.addf %219, %218 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %220, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %221 = arith.mulf %208, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %222 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %223 = arith.addf %222, %221 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %223, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %224 = arith.mulf %208, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %225 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %226 = arith.addf %225, %224 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %226, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %227 = arith.mulf %208, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %228 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %229 = arith.addf %228, %227 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %229, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %230 = arith.mulf %208, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %231 = affine.load %arg6[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %232 = arith.addf %231, %230 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %232, %arg6[%arg8 * 16 + 8, %arg9 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %233 = affine.load %arg0[%arg8 * 16 + 9, %arg7] {max_mux_size = 8 : i64, partition_indices = [9, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %234 = arith.mulf %233, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %235 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %236 = arith.addf %235, %234 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %236, %arg6[%arg8 * 16 + 9, %arg9 * 8] {partition_indices = [9, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %237 = arith.mulf %233, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %238 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %239 = arith.addf %238, %237 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %239, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %240 = arith.mulf %233, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %241 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %242 = arith.addf %241, %240 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %242, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %243 = arith.mulf %233, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %244 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %245 = arith.addf %244, %243 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %245, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %246 = arith.mulf %233, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %247 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %248 = arith.addf %247, %246 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %248, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %249 = arith.mulf %233, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %250 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %251 = arith.addf %250, %249 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %251, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %252 = arith.mulf %233, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %253 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %254 = arith.addf %253, %252 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %254, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %255 = arith.mulf %233, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %256 = affine.load %arg6[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %257 = arith.addf %256, %255 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %257, %arg6[%arg8 * 16 + 9, %arg9 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %258 = affine.load %arg0[%arg8 * 16 + 10, %arg7] {max_mux_size = 8 : i64, partition_indices = [10, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %259 = arith.mulf %258, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %260 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %261 = arith.addf %260, %259 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %261, %arg6[%arg8 * 16 + 10, %arg9 * 8] {partition_indices = [10, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %262 = arith.mulf %258, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %263 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %264 = arith.addf %263, %262 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %264, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %265 = arith.mulf %258, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %266 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %267 = arith.addf %266, %265 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %267, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %268 = arith.mulf %258, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %269 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %270 = arith.addf %269, %268 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %270, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %271 = arith.mulf %258, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %272 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %273 = arith.addf %272, %271 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %273, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %274 = arith.mulf %258, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %275 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %276 = arith.addf %275, %274 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %276, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %277 = arith.mulf %258, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %278 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %279 = arith.addf %278, %277 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %279, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %280 = arith.mulf %258, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %281 = affine.load %arg6[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %282 = arith.addf %281, %280 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %282, %arg6[%arg8 * 16 + 10, %arg9 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %283 = affine.load %arg0[%arg8 * 16 + 11, %arg7] {max_mux_size = 8 : i64, partition_indices = [11, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %284 = arith.mulf %283, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %285 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %286 = arith.addf %285, %284 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %286, %arg6[%arg8 * 16 + 11, %arg9 * 8] {partition_indices = [11, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %287 = arith.mulf %283, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %288 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %289 = arith.addf %288, %287 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %289, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %290 = arith.mulf %283, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %291 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %292 = arith.addf %291, %290 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %292, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %293 = arith.mulf %283, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %294 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %295 = arith.addf %294, %293 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %295, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %296 = arith.mulf %283, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %297 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %298 = arith.addf %297, %296 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %298, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %299 = arith.mulf %283, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %300 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %301 = arith.addf %300, %299 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %301, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %302 = arith.mulf %283, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %303 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %304 = arith.addf %303, %302 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %304, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %305 = arith.mulf %283, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %306 = affine.load %arg6[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %307 = arith.addf %306, %305 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %307, %arg6[%arg8 * 16 + 11, %arg9 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %308 = affine.load %arg0[%arg8 * 16 + 12, %arg7] {max_mux_size = 8 : i64, partition_indices = [12, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %309 = arith.mulf %308, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %310 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %311 = arith.addf %310, %309 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %311, %arg6[%arg8 * 16 + 12, %arg9 * 8] {partition_indices = [12, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %312 = arith.mulf %308, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %313 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %314 = arith.addf %313, %312 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %314, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %315 = arith.mulf %308, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %316 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %317 = arith.addf %316, %315 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %317, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %318 = arith.mulf %308, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %319 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %320 = arith.addf %319, %318 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %320, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %321 = arith.mulf %308, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %322 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %323 = arith.addf %322, %321 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %323, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %324 = arith.mulf %308, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %325 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %326 = arith.addf %325, %324 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %326, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %327 = arith.mulf %308, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %328 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %329 = arith.addf %328, %327 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %329, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %330 = arith.mulf %308, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %331 = affine.load %arg6[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %332 = arith.addf %331, %330 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %332, %arg6[%arg8 * 16 + 12, %arg9 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %333 = affine.load %arg0[%arg8 * 16 + 13, %arg7] {max_mux_size = 8 : i64, partition_indices = [13, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %334 = arith.mulf %333, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %335 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %336 = arith.addf %335, %334 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %336, %arg6[%arg8 * 16 + 13, %arg9 * 8] {partition_indices = [13, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %337 = arith.mulf %333, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %338 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %339 = arith.addf %338, %337 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %339, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %340 = arith.mulf %333, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %341 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %342 = arith.addf %341, %340 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %342, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %343 = arith.mulf %333, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %344 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %345 = arith.addf %344, %343 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %345, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %346 = arith.mulf %333, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %347 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %348 = arith.addf %347, %346 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %348, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %349 = arith.mulf %333, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %350 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %351 = arith.addf %350, %349 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %351, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %352 = arith.mulf %333, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %353 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %354 = arith.addf %353, %352 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %354, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %355 = arith.mulf %333, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %356 = affine.load %arg6[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %357 = arith.addf %356, %355 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %357, %arg6[%arg8 * 16 + 13, %arg9 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %358 = affine.load %arg0[%arg8 * 16 + 14, %arg7] {max_mux_size = 8 : i64, partition_indices = [14, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %359 = arith.mulf %358, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %360 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %361 = arith.addf %360, %359 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %361, %arg6[%arg8 * 16 + 14, %arg9 * 8] {partition_indices = [14, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %362 = arith.mulf %358, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %363 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %364 = arith.addf %363, %362 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %364, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %365 = arith.mulf %358, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %366 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %367 = arith.addf %366, %365 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %367, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %368 = arith.mulf %358, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %369 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %370 = arith.addf %369, %368 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %370, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %371 = arith.mulf %358, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %372 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %373 = arith.addf %372, %371 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %373, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %374 = arith.mulf %358, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %375 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %376 = arith.addf %375, %374 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %376, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %377 = arith.mulf %358, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %378 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %379 = arith.addf %378, %377 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %379, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %380 = arith.mulf %358, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %381 = affine.load %arg6[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %382 = arith.addf %381, %380 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %382, %arg6[%arg8 * 16 + 14, %arg9 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %383 = affine.load %arg0[%arg8 * 16 + 15, %arg7] {max_mux_size = 8 : i64, partition_indices = [15, -1], timing = #hls.t<7 -> 9, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %384 = arith.mulf %383, %1 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %385 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %386 = arith.addf %385, %384 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %386, %arg6[%arg8 * 16 + 15, %arg9 * 8] {partition_indices = [15, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %387 = arith.mulf %383, %5 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %388 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %389 = arith.addf %388, %387 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %389, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %390 = arith.mulf %383, %9 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %391 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %392 = arith.addf %391, %390 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %392, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %393 = arith.mulf %383, %13 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %394 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %395 = arith.addf %394, %393 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %395, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %396 = arith.mulf %383, %17 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %397 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %398 = arith.addf %397, %396 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %398, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %399 = arith.mulf %383, %21 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %400 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %401 = arith.addf %400, %399 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %401, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %402 = arith.mulf %383, %25 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %403 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %404 = arith.addf %403, %402 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %404, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg7) {
          affine.store %cst, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<17 -> 19, 2, 0>}
        %405 = arith.mulf %383, %29 {timing = #hls.t<9 -> 13, 4, 1>} : f32
        %406 = affine.load %arg6[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<11 -> 13, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %407 = arith.addf %406, %405 {timing = #hls.t<13 -> 18, 5, 1>} : f32
        affine.store %407, %arg6[%arg8 * 16 + 15, %arg9 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=3, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=512, iterLatency=19, minII=8>, parallel, timing = #hls.t<0 -> 4109, 4109, 4109>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=19, minII=8>, parallel, timing = #hls.t<0 -> 1048589, 1048589, 1048589>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=19, minII=8>, timing = #hls.t<3221225494 -> 7516192803, 4294967309, 4294967309>}
  return {timing = #hls.t<7516192803 -> 7516192803, 0, 0>}
}
