func @test_gemm(%arg0: f32, %arg1: f32, %arg2: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>, %arg3: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>, %arg4: memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=214, bram=0>, timing = #hls.t<0 -> 1048, 1048, 1048>, top_func} {
  affine.for %arg5 = 0 to 16 {
    affine.for %arg6 = 0 to 8 {
      affine.for %arg7 = 0 to 2 {
        %0 = affine.load %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %1 = arith.mulf %0, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %1, %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %2 = affine.load %arg3[%arg6 * 4, %arg5 * 2] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %3 = arith.mulf %arg0, %2 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %4 = affine.load %arg4[%arg5 * 2, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %5 = arith.mulf %3, %4 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %6 = affine.load %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %7 = arith.addf %6, %5 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %7, %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %8 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %9 = arith.mulf %8, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %9, %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %10 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %11 = arith.mulf %3, %10 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %12 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %13 = arith.addf %12, %11 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %13, %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %14 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %15 = arith.mulf %14, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %15, %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %16 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %17 = arith.mulf %3, %16 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %18 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %19 = arith.addf %18, %17 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %19, %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %20 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %21 = arith.mulf %20, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %21, %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %22 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %23 = arith.mulf %3, %22 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %24 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %25 = arith.addf %24, %23 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %25, %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %26 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %27 = arith.mulf %26, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %27, %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %28 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %29 = arith.mulf %3, %28 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %30 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %31 = arith.addf %30, %29 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %31, %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %32 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %33 = arith.mulf %32, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %33, %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %34 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %35 = arith.mulf %3, %34 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %36 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %37 = arith.addf %36, %35 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %37, %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %38 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %39 = arith.mulf %38, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %39, %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %40 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %41 = arith.mulf %3, %40 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %42 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %43 = arith.addf %42, %41 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %43, %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %44 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %45 = arith.mulf %44, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %45, %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %46 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %47 = arith.mulf %3, %46 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %48 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %49 = arith.addf %48, %47 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %49, %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %50 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %51 = arith.mulf %50, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %51, %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %52 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %53 = arith.mulf %3, %52 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %54 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %55 = arith.addf %54, %53 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %55, %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %56 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %57 = arith.mulf %56, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %57, %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %58 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %59 = arith.mulf %3, %58 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %60 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %61 = arith.addf %60, %59 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %61, %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %62 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %63 = arith.mulf %62, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %63, %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %64 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %65 = arith.mulf %3, %64 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %66 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %67 = arith.addf %66, %65 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %67, %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %68 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %69 = arith.mulf %68, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %69, %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %70 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %71 = arith.mulf %3, %70 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %72 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %73 = arith.addf %72, %71 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %73, %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %74 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %75 = arith.mulf %74, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %75, %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %76 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %77 = arith.mulf %3, %76 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %78 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %79 = arith.addf %78, %77 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %79, %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %80 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %81 = arith.mulf %80, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %81, %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %82 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %83 = arith.mulf %3, %82 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %84 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %85 = arith.addf %84, %83 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %85, %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %86 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %87 = arith.mulf %86, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %87, %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %88 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %89 = arith.mulf %3, %88 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %90 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %91 = arith.addf %90, %89 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %91, %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %92 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %93 = arith.mulf %92, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %93, %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %94 = affine.load %arg4[%arg5 * 2, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %95 = arith.mulf %3, %94 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %96 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %97 = arith.addf %96, %95 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %97, %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %98 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %99 = arith.mulf %98, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %99, %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %100 = affine.load %arg3[%arg6 * 4 + 1, %arg5 * 2] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %101 = arith.mulf %arg0, %100 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %102 = arith.mulf %101, %4 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %103 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %104 = arith.addf %103, %102 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %104, %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %105 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %106 = arith.mulf %105, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %106, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %107 = arith.mulf %101, %10 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %108 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %109 = arith.addf %108, %107 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %109, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %110 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %111 = arith.mulf %110, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %111, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %112 = arith.mulf %101, %16 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %113 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %114 = arith.addf %113, %112 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %114, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %115 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %116 = arith.mulf %115, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %116, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %117 = arith.mulf %101, %22 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %118 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %119 = arith.addf %118, %117 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %119, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %120 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %121 = arith.mulf %120, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %121, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %122 = arith.mulf %101, %28 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %123 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %124 = arith.addf %123, %122 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %124, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %125 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %126 = arith.mulf %125, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %126, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %127 = arith.mulf %101, %34 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %128 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %129 = arith.addf %128, %127 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %129, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %130 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %131 = arith.mulf %130, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %131, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %132 = arith.mulf %101, %40 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %133 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %134 = arith.addf %133, %132 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %134, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %135 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %136 = arith.mulf %135, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %136, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %137 = arith.mulf %101, %46 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %138 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %139 = arith.addf %138, %137 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %139, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %140 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %141 = arith.mulf %140, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %141, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %142 = arith.mulf %101, %52 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %143 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %144 = arith.addf %143, %142 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %144, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %145 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %146 = arith.mulf %145, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %146, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %147 = arith.mulf %101, %58 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %148 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %149 = arith.addf %148, %147 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %149, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %150 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %151 = arith.mulf %150, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %151, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %152 = arith.mulf %101, %64 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %153 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %154 = arith.addf %153, %152 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %154, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %155 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %156 = arith.mulf %155, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %156, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %157 = arith.mulf %101, %70 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %158 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %159 = arith.addf %158, %157 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %159, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %160 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %161 = arith.mulf %160, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %161, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %162 = arith.mulf %101, %76 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %163 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %164 = arith.addf %163, %162 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %164, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %165 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %166 = arith.mulf %165, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %166, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %167 = arith.mulf %101, %82 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %168 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %169 = arith.addf %168, %167 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %169, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %170 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %171 = arith.mulf %170, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %171, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %172 = arith.mulf %101, %88 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %173 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %174 = arith.addf %173, %172 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %174, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %175 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %176 = arith.mulf %175, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %176, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %177 = arith.mulf %101, %94 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %178 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %179 = arith.addf %178, %177 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %179, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %180 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %181 = arith.mulf %180, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %181, %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %182 = affine.load %arg3[%arg6 * 4 + 2, %arg5 * 2] {partition_indices = [2, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %183 = arith.mulf %arg0, %182 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %184 = arith.mulf %183, %4 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %185 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %186 = arith.addf %185, %184 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %186, %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %187 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %188 = arith.mulf %187, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %188, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %189 = arith.mulf %183, %10 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %190 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %191 = arith.addf %190, %189 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %191, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %192 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %193 = arith.mulf %192, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %193, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %194 = arith.mulf %183, %16 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %195 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %196 = arith.addf %195, %194 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %196, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %197 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %198 = arith.mulf %197, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %198, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %199 = arith.mulf %183, %22 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %200 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %201 = arith.addf %200, %199 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %201, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %202 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %203 = arith.mulf %202, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %203, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %204 = arith.mulf %183, %28 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %205 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %206 = arith.addf %205, %204 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %206, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %207 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %208 = arith.mulf %207, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %208, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %209 = arith.mulf %183, %34 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %210 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %211 = arith.addf %210, %209 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %211, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %212 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %213 = arith.mulf %212, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %213, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %214 = arith.mulf %183, %40 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %215 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %216 = arith.addf %215, %214 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %216, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %217 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %218 = arith.mulf %217, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %218, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %219 = arith.mulf %183, %46 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %220 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %221 = arith.addf %220, %219 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %221, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %222 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %223 = arith.mulf %222, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %223, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %224 = arith.mulf %183, %52 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %225 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %226 = arith.addf %225, %224 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %226, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %227 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %228 = arith.mulf %227, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %228, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %229 = arith.mulf %183, %58 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %230 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %231 = arith.addf %230, %229 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %231, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %232 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %233 = arith.mulf %232, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %233, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %234 = arith.mulf %183, %64 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %235 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %236 = arith.addf %235, %234 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %236, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %237 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %238 = arith.mulf %237, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %238, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %239 = arith.mulf %183, %70 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %240 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %241 = arith.addf %240, %239 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %241, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %242 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %243 = arith.mulf %242, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %243, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %244 = arith.mulf %183, %76 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %245 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %246 = arith.addf %245, %244 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %246, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %247 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %248 = arith.mulf %247, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %248, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %249 = arith.mulf %183, %82 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %250 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %251 = arith.addf %250, %249 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %251, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %252 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %253 = arith.mulf %252, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %253, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %254 = arith.mulf %183, %88 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %255 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %256 = arith.addf %255, %254 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %256, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %257 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %258 = arith.mulf %257, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %258, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %259 = arith.mulf %183, %94 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %260 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %261 = arith.addf %260, %259 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %261, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %262 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %263 = arith.mulf %262, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %263, %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %264 = affine.load %arg3[%arg6 * 4 + 3, %arg5 * 2] {partition_indices = [3, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %265 = arith.mulf %arg0, %264 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %266 = arith.mulf %265, %4 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %267 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %268 = arith.addf %267, %266 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %268, %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %269 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %270 = arith.mulf %269, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %270, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %271 = arith.mulf %265, %10 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %272 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %273 = arith.addf %272, %271 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %273, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %274 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %275 = arith.mulf %274, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %275, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %276 = arith.mulf %265, %16 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %277 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %278 = arith.addf %277, %276 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %278, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %279 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %280 = arith.mulf %279, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %280, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %281 = arith.mulf %265, %22 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %282 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %283 = arith.addf %282, %281 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %283, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %284 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %285 = arith.mulf %284, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %285, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %286 = arith.mulf %265, %28 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %287 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %288 = arith.addf %287, %286 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %288, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %289 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %290 = arith.mulf %289, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %290, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %291 = arith.mulf %265, %34 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %292 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %293 = arith.addf %292, %291 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %293, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %294 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %295 = arith.mulf %294, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %295, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %296 = arith.mulf %265, %40 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %297 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %298 = arith.addf %297, %296 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %298, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %299 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %300 = arith.mulf %299, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %300, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %301 = arith.mulf %265, %46 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %302 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %303 = arith.addf %302, %301 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %303, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %304 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %305 = arith.mulf %304, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %305, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %306 = arith.mulf %265, %52 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %307 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %308 = arith.addf %307, %306 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %308, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %309 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %310 = arith.mulf %309, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %310, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %311 = arith.mulf %265, %58 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %312 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %313 = arith.addf %312, %311 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %313, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %314 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %315 = arith.mulf %314, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %315, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %316 = arith.mulf %265, %64 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %317 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %318 = arith.addf %317, %316 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %318, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %319 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %320 = arith.mulf %319, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %320, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %321 = arith.mulf %265, %70 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %322 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %323 = arith.addf %322, %321 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %323, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %324 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %325 = arith.mulf %324, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %325, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %326 = arith.mulf %265, %76 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %327 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %328 = arith.addf %327, %326 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %328, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %329 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %330 = arith.mulf %329, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %330, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %331 = arith.mulf %265, %82 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %332 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %333 = arith.addf %332, %331 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %333, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %334 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %335 = arith.mulf %334, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %335, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %336 = arith.mulf %265, %88 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %337 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %338 = arith.addf %337, %336 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %338, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %339 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<13 -> 15, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %340 = arith.mulf %339, %arg1 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 * 2 == 0)>(%arg5) {
          affine.store %340, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 24, 2, 0>}
        %341 = arith.mulf %265, %94 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %342 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %343 = arith.addf %342, %341 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %343, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %344 = affine.load %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %345 = affine.load %arg3[%arg6 * 4, %arg5 * 2 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %346 = arith.mulf %arg0, %345 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %347 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %348 = arith.mulf %346, %347 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %349 = arith.addf %344, %348 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %349, %arg2[%arg6 * 4, %arg7 * 16] {partition_indices = [0, 0], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %350 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %351 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %352 = arith.mulf %346, %351 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %353 = arith.addf %350, %352 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %353, %arg2[%arg6 * 4, %arg7 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %354 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %355 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %356 = arith.mulf %346, %355 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %357 = arith.addf %354, %356 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %357, %arg2[%arg6 * 4, %arg7 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %358 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %359 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %360 = arith.mulf %346, %359 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %361 = arith.addf %358, %360 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %361, %arg2[%arg6 * 4, %arg7 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %362 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %363 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %364 = arith.mulf %346, %363 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %365 = arith.addf %362, %364 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %365, %arg2[%arg6 * 4, %arg7 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %366 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %367 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %368 = arith.mulf %346, %367 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %369 = arith.addf %366, %368 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %369, %arg2[%arg6 * 4, %arg7 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %370 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %371 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %372 = arith.mulf %346, %371 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %373 = arith.addf %370, %372 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %373, %arg2[%arg6 * 4, %arg7 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %374 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %375 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %376 = arith.mulf %346, %375 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %377 = arith.addf %374, %376 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %377, %arg2[%arg6 * 4, %arg7 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %378 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %379 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %380 = arith.mulf %346, %379 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %381 = arith.addf %378, %380 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %381, %arg2[%arg6 * 4, %arg7 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %382 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %383 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %384 = arith.mulf %346, %383 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %385 = arith.addf %382, %384 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %385, %arg2[%arg6 * 4, %arg7 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %386 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %387 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %388 = arith.mulf %346, %387 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %389 = arith.addf %386, %388 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %389, %arg2[%arg6 * 4, %arg7 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %390 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %391 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %392 = arith.mulf %346, %391 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %393 = arith.addf %390, %392 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %393, %arg2[%arg6 * 4, %arg7 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %394 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %395 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %396 = arith.mulf %346, %395 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %397 = arith.addf %394, %396 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %397, %arg2[%arg6 * 4, %arg7 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %398 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %399 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %400 = arith.mulf %346, %399 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %401 = arith.addf %398, %400 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %401, %arg2[%arg6 * 4, %arg7 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %402 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %403 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %404 = arith.mulf %346, %403 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %405 = arith.addf %402, %404 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %405, %arg2[%arg6 * 4, %arg7 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %406 = affine.load %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %407 = affine.load %arg4[%arg5 * 2 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<12 -> 14, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 2, d1 mod 16, d0 floordiv 2, d1 floordiv 16)>>
        %408 = arith.mulf %346, %407 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %409 = arith.addf %406, %408 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %409, %arg2[%arg6 * 4, %arg7 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %410 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %411 = affine.load %arg3[%arg6 * 4 + 1, %arg5 * 2 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %412 = arith.mulf %arg0, %411 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %413 = arith.mulf %412, %347 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %414 = arith.addf %410, %413 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %414, %arg2[%arg6 * 4 + 1, %arg7 * 16] {partition_indices = [1, 0], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %415 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %416 = arith.mulf %412, %351 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %417 = arith.addf %415, %416 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %417, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %418 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %419 = arith.mulf %412, %355 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %420 = arith.addf %418, %419 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %420, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %421 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %422 = arith.mulf %412, %359 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %423 = arith.addf %421, %422 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %423, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %424 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %425 = arith.mulf %412, %363 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %426 = arith.addf %424, %425 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %426, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %427 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %428 = arith.mulf %412, %367 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %429 = arith.addf %427, %428 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %429, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %430 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %431 = arith.mulf %412, %371 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %432 = arith.addf %430, %431 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %432, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %433 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %434 = arith.mulf %412, %375 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %435 = arith.addf %433, %434 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %435, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %436 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %437 = arith.mulf %412, %379 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %438 = arith.addf %436, %437 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %438, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %439 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %440 = arith.mulf %412, %383 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %441 = arith.addf %439, %440 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %441, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %442 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %443 = arith.mulf %412, %387 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %444 = arith.addf %442, %443 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %444, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %445 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %446 = arith.mulf %412, %391 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %447 = arith.addf %445, %446 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %447, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %448 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %449 = arith.mulf %412, %395 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %450 = arith.addf %448, %449 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %450, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %451 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %452 = arith.mulf %412, %399 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %453 = arith.addf %451, %452 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %453, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %454 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %455 = arith.mulf %412, %403 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %456 = arith.addf %454, %455 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %456, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %457 = affine.load %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %458 = arith.mulf %412, %407 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %459 = arith.addf %457, %458 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %459, %arg2[%arg6 * 4 + 1, %arg7 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %460 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %461 = affine.load %arg3[%arg6 * 4 + 2, %arg5 * 2 + 1] {partition_indices = [2, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %462 = arith.mulf %arg0, %461 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %463 = arith.mulf %462, %347 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %464 = arith.addf %460, %463 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %464, %arg2[%arg6 * 4 + 2, %arg7 * 16] {partition_indices = [2, 0], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %465 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %466 = arith.mulf %462, %351 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %467 = arith.addf %465, %466 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %467, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %468 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %469 = arith.mulf %462, %355 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %470 = arith.addf %468, %469 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %470, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %471 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %472 = arith.mulf %462, %359 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %473 = arith.addf %471, %472 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %473, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %474 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %475 = arith.mulf %462, %363 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %476 = arith.addf %474, %475 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %476, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %477 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %478 = arith.mulf %462, %367 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %479 = arith.addf %477, %478 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %479, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %480 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %481 = arith.mulf %462, %371 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %482 = arith.addf %480, %481 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %482, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %483 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %484 = arith.mulf %462, %375 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %485 = arith.addf %483, %484 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %485, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %486 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %487 = arith.mulf %462, %379 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %488 = arith.addf %486, %487 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %488, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %489 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %490 = arith.mulf %462, %383 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %491 = arith.addf %489, %490 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %491, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %492 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %493 = arith.mulf %462, %387 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %494 = arith.addf %492, %493 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %494, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %495 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %496 = arith.mulf %462, %391 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %497 = arith.addf %495, %496 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %497, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %498 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %499 = arith.mulf %462, %395 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %500 = arith.addf %498, %499 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %500, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %501 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %502 = arith.mulf %462, %399 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %503 = arith.addf %501, %502 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %503, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %504 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %505 = arith.mulf %462, %403 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %506 = arith.addf %504, %505 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %506, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %507 = affine.load %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %508 = arith.mulf %462, %407 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %509 = arith.addf %507, %508 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %509, %arg2[%arg6 * 4 + 2, %arg7 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %510 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %511 = affine.load %arg3[%arg6 * 4 + 3, %arg5 * 2 + 1] {partition_indices = [3, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 2, d0 floordiv 4, d1 floordiv 2)>>
        %512 = arith.mulf %arg0, %511 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %513 = arith.mulf %512, %347 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %514 = arith.addf %510, %513 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %514, %arg2[%arg6 * 4 + 3, %arg7 * 16] {partition_indices = [3, 0], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %515 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %516 = arith.mulf %512, %351 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %517 = arith.addf %515, %516 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %517, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %518 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %519 = arith.mulf %512, %355 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %520 = arith.addf %518, %519 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %520, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %521 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %522 = arith.mulf %512, %359 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %523 = arith.addf %521, %522 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %523, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %524 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %525 = arith.mulf %512, %363 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %526 = arith.addf %524, %525 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %526, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %527 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %528 = arith.mulf %512, %367 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %529 = arith.addf %527, %528 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %529, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %530 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %531 = arith.mulf %512, %371 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %532 = arith.addf %530, %531 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %532, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %533 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %534 = arith.mulf %512, %375 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %535 = arith.addf %533, %534 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %535, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %536 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %537 = arith.mulf %512, %379 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %538 = arith.addf %536, %537 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %538, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %539 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %540 = arith.mulf %512, %383 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %541 = arith.addf %539, %540 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %541, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %542 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %543 = arith.mulf %512, %387 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %544 = arith.addf %542, %543 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %544, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %545 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %546 = arith.mulf %512, %391 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %547 = arith.addf %545, %546 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %547, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %548 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %549 = arith.mulf %512, %395 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %550 = arith.addf %548, %549 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %550, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %551 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %552 = arith.mulf %512, %399 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %553 = arith.addf %551, %552 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %553, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %554 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %555 = arith.mulf %512, %403 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %556 = arith.addf %554, %555 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %556, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %557 = affine.load %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
        %558 = arith.mulf %512, %407 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %559 = arith.addf %557, %558 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %559, %arg2[%arg6 * 4 + 3, %arg7 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<23 -> 24, 1, 1>} : memref<32x32xf32, affine_map<(d0, d1) -> (d0 mod 4, d1 mod 16, d0 floordiv 4, d1 floordiv 16)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=4, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=2, iterLatency=24, minII=4>, parallel, timing = #hls.t<0 -> 30, 30, 30>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=16, iterLatency=24, minII=4>, parallel, timing = #hls.t<0 -> 86, 86, 86>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=256, iterLatency=24, minII=4>, timing = #hls.t<0 -> 1046, 1046, 1046>}
  return {timing = #hls.t<1046 -> 1046, 0, 0>}
}
