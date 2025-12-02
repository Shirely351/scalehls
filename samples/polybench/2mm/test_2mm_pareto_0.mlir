func @test_2mm(%arg0: f32, %arg1: f32, %arg2: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>, %arg3: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>, %arg4: memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>, %arg5: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=256, bram=29952>, timing = #hls.t<0 -> 8053063713, 8053063713, 8053063713>, top_func} {
  %cst = arith.constant {timing = #hls.t<0 -> 0, 0, 0>} 0.000000e+00 : f32
  %0 = memref.alloc() {timing = #hls.t<0 -> 0, 0, 0>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
  affine.for %arg6 = 0 to 4096 {
    affine.for %arg7 = 0 to 512 {
      affine.for %arg8 = 0 to 256 {
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %1 = affine.load %arg3[%arg7 * 8, %arg6] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %2 = arith.mulf %arg0, %1 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %3 = affine.load %arg4[%arg6, %arg8 * 16] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %4 = arith.mulf %2, %3 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %5 = affine.load %0[%arg7 * 8, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %6 = arith.addf %5, %4 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %6, %0[%arg7 * 8, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %7 = affine.load %arg4[%arg6, %arg8 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %8 = arith.mulf %2, %7 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %9 = affine.load %0[%arg7 * 8, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %10 = arith.addf %9, %8 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %10, %0[%arg7 * 8, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %11 = affine.load %arg4[%arg6, %arg8 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %12 = arith.mulf %2, %11 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %13 = affine.load %0[%arg7 * 8, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %14 = arith.addf %13, %12 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %14, %0[%arg7 * 8, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %15 = affine.load %arg4[%arg6, %arg8 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %16 = arith.mulf %2, %15 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %17 = affine.load %0[%arg7 * 8, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %18 = arith.addf %17, %16 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %18, %0[%arg7 * 8, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %19 = affine.load %arg4[%arg6, %arg8 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %20 = arith.mulf %2, %19 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %21 = affine.load %0[%arg7 * 8, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %22 = arith.addf %21, %20 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %22, %0[%arg7 * 8, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %23 = affine.load %arg4[%arg6, %arg8 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %24 = arith.mulf %2, %23 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %25 = affine.load %0[%arg7 * 8, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %26 = arith.addf %25, %24 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %26, %0[%arg7 * 8, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %27 = affine.load %arg4[%arg6, %arg8 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %28 = arith.mulf %2, %27 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %29 = affine.load %0[%arg7 * 8, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %30 = arith.addf %29, %28 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %30, %0[%arg7 * 8, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %31 = affine.load %arg4[%arg6, %arg8 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %32 = arith.mulf %2, %31 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %33 = affine.load %0[%arg7 * 8, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %34 = arith.addf %33, %32 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %34, %0[%arg7 * 8, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %35 = affine.load %arg4[%arg6, %arg8 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %36 = arith.mulf %2, %35 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %37 = affine.load %0[%arg7 * 8, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %38 = arith.addf %37, %36 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %38, %0[%arg7 * 8, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %39 = affine.load %arg4[%arg6, %arg8 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %40 = arith.mulf %2, %39 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %41 = affine.load %0[%arg7 * 8, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %42 = arith.addf %41, %40 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %42, %0[%arg7 * 8, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %43 = affine.load %arg4[%arg6, %arg8 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %44 = arith.mulf %2, %43 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %45 = affine.load %0[%arg7 * 8, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %46 = arith.addf %45, %44 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %46, %0[%arg7 * 8, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %47 = affine.load %arg4[%arg6, %arg8 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %48 = arith.mulf %2, %47 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %49 = affine.load %0[%arg7 * 8, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %50 = arith.addf %49, %48 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %50, %0[%arg7 * 8, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %51 = affine.load %arg4[%arg6, %arg8 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %52 = arith.mulf %2, %51 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %53 = affine.load %0[%arg7 * 8, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %54 = arith.addf %53, %52 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %54, %0[%arg7 * 8, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %55 = affine.load %arg4[%arg6, %arg8 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %56 = arith.mulf %2, %55 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %57 = affine.load %0[%arg7 * 8, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %58 = arith.addf %57, %56 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %58, %0[%arg7 * 8, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %59 = affine.load %arg4[%arg6, %arg8 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %60 = arith.mulf %2, %59 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %61 = affine.load %0[%arg7 * 8, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %62 = arith.addf %61, %60 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %62, %0[%arg7 * 8, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<14 -> 15, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<14 -> 30, 16, 0>}
        %63 = affine.load %arg4[%arg6, %arg8 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 16, d0, d1 floordiv 16)>>
        %64 = arith.mulf %2, %63 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %65 = affine.load %0[%arg7 * 8, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %66 = arith.addf %65, %64 {timing = #hls.t<10 -> 15, 5, 1>} : f32
        affine.store %66, %0[%arg7 * 8, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<15 -> 16, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %67 = affine.load %arg3[%arg7 * 8 + 1, %arg6] {partition_indices = [1, 0], timing = #hls.t<2 -> 4, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %68 = arith.mulf %arg0, %67 {timing = #hls.t<4 -> 8, 4, 1>} : f32
        %69 = arith.mulf %68, %3 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %70 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %71 = arith.addf %70, %69 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %71, %0[%arg7 * 8 + 1, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %72 = arith.mulf %68, %7 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %73 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %74 = arith.addf %73, %72 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %74, %0[%arg7 * 8 + 1, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %75 = arith.mulf %68, %11 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %76 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %77 = arith.addf %76, %75 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %77, %0[%arg7 * 8 + 1, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %78 = arith.mulf %68, %15 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %79 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %80 = arith.addf %79, %78 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %80, %0[%arg7 * 8 + 1, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %81 = arith.mulf %68, %19 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %82 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %83 = arith.addf %82, %81 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %83, %0[%arg7 * 8 + 1, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %84 = arith.mulf %68, %23 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %85 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %86 = arith.addf %85, %84 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %86, %0[%arg7 * 8 + 1, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %87 = arith.mulf %68, %27 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %88 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %89 = arith.addf %88, %87 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %89, %0[%arg7 * 8 + 1, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %90 = arith.mulf %68, %31 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %91 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %92 = arith.addf %91, %90 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %92, %0[%arg7 * 8 + 1, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %93 = arith.mulf %68, %35 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %94 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %95 = arith.addf %94, %93 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %95, %0[%arg7 * 8 + 1, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %96 = arith.mulf %68, %39 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %97 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %98 = arith.addf %97, %96 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %98, %0[%arg7 * 8 + 1, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %99 = arith.mulf %68, %43 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %100 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %101 = arith.addf %100, %99 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %101, %0[%arg7 * 8 + 1, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %102 = arith.mulf %68, %47 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %103 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %104 = arith.addf %103, %102 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %104, %0[%arg7 * 8 + 1, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %105 = arith.mulf %68, %51 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %106 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %107 = arith.addf %106, %105 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %107, %0[%arg7 * 8 + 1, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %108 = arith.mulf %68, %55 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %109 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %110 = arith.addf %109, %108 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %110, %0[%arg7 * 8 + 1, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %111 = arith.mulf %68, %59 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %112 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %113 = arith.addf %112, %111 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %113, %0[%arg7 * 8 + 1, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 1, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<16 -> 17, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<16 -> 30, 14, 0>}
        %114 = arith.mulf %68, %63 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %115 = affine.load %0[%arg7 * 8 + 1, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %116 = arith.addf %115, %114 {timing = #hls.t<12 -> 17, 5, 1>} : f32
        affine.store %116, %0[%arg7 * 8 + 1, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<17 -> 18, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %117 = affine.load %arg3[%arg7 * 8 + 2, %arg6] {partition_indices = [2, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %118 = arith.mulf %arg0, %117 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        %119 = arith.mulf %118, %3 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %120 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %121 = arith.addf %120, %119 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %121, %0[%arg7 * 8 + 2, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %122 = arith.mulf %118, %7 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %123 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %124 = arith.addf %123, %122 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %124, %0[%arg7 * 8 + 2, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %125 = arith.mulf %118, %11 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %126 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %127 = arith.addf %126, %125 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %127, %0[%arg7 * 8 + 2, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %128 = arith.mulf %118, %15 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %129 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %130 = arith.addf %129, %128 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %130, %0[%arg7 * 8 + 2, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %131 = arith.mulf %118, %19 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %132 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %133 = arith.addf %132, %131 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %133, %0[%arg7 * 8 + 2, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %134 = arith.mulf %118, %23 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %135 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %136 = arith.addf %135, %134 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %136, %0[%arg7 * 8 + 2, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %137 = arith.mulf %118, %27 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %138 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %139 = arith.addf %138, %137 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %139, %0[%arg7 * 8 + 2, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %140 = arith.mulf %118, %31 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %141 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %142 = arith.addf %141, %140 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %142, %0[%arg7 * 8 + 2, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %143 = arith.mulf %118, %35 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %144 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %145 = arith.addf %144, %143 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %145, %0[%arg7 * 8 + 2, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %146 = arith.mulf %118, %39 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %147 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %148 = arith.addf %147, %146 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %148, %0[%arg7 * 8 + 2, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %149 = arith.mulf %118, %43 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %150 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %151 = arith.addf %150, %149 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %151, %0[%arg7 * 8 + 2, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %152 = arith.mulf %118, %47 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %153 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %154 = arith.addf %153, %152 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %154, %0[%arg7 * 8 + 2, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %155 = arith.mulf %118, %51 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %156 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %157 = arith.addf %156, %155 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %157, %0[%arg7 * 8 + 2, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %158 = arith.mulf %118, %55 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %159 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %160 = arith.addf %159, %158 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %160, %0[%arg7 * 8 + 2, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %161 = arith.mulf %118, %59 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %162 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %163 = arith.addf %162, %161 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %163, %0[%arg7 * 8 + 2, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 2, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<18 -> 19, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<18 -> 30, 12, 0>}
        %164 = arith.mulf %118, %63 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %165 = affine.load %0[%arg7 * 8 + 2, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %166 = arith.addf %165, %164 {timing = #hls.t<14 -> 19, 5, 1>} : f32
        affine.store %166, %0[%arg7 * 8 + 2, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %167 = affine.load %arg3[%arg7 * 8 + 3, %arg6] {partition_indices = [3, 0], timing = #hls.t<6 -> 8, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %168 = arith.mulf %arg0, %167 {timing = #hls.t<8 -> 12, 4, 1>} : f32
        %169 = arith.mulf %168, %3 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %170 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %171 = arith.addf %170, %169 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %171, %0[%arg7 * 8 + 3, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %172 = arith.mulf %168, %7 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %173 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %174 = arith.addf %173, %172 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %174, %0[%arg7 * 8 + 3, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %175 = arith.mulf %168, %11 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %176 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %177 = arith.addf %176, %175 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %177, %0[%arg7 * 8 + 3, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %178 = arith.mulf %168, %15 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %179 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %180 = arith.addf %179, %178 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %180, %0[%arg7 * 8 + 3, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %181 = arith.mulf %168, %19 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %182 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %183 = arith.addf %182, %181 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %183, %0[%arg7 * 8 + 3, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %184 = arith.mulf %168, %23 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %185 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %186 = arith.addf %185, %184 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %186, %0[%arg7 * 8 + 3, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %187 = arith.mulf %168, %27 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %188 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %189 = arith.addf %188, %187 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %189, %0[%arg7 * 8 + 3, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %190 = arith.mulf %168, %31 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %191 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %192 = arith.addf %191, %190 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %192, %0[%arg7 * 8 + 3, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %193 = arith.mulf %168, %35 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %194 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %195 = arith.addf %194, %193 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %195, %0[%arg7 * 8 + 3, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %196 = arith.mulf %168, %39 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %197 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %198 = arith.addf %197, %196 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %198, %0[%arg7 * 8 + 3, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %199 = arith.mulf %168, %43 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %200 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %201 = arith.addf %200, %199 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %201, %0[%arg7 * 8 + 3, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %202 = arith.mulf %168, %47 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %203 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %204 = arith.addf %203, %202 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %204, %0[%arg7 * 8 + 3, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %205 = arith.mulf %168, %51 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %206 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %207 = arith.addf %206, %205 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %207, %0[%arg7 * 8 + 3, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %208 = arith.mulf %168, %55 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %209 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %210 = arith.addf %209, %208 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %210, %0[%arg7 * 8 + 3, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %211 = arith.mulf %168, %59 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %212 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %213 = arith.addf %212, %211 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %213, %0[%arg7 * 8 + 3, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 3, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<20 -> 21, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<20 -> 30, 10, 0>}
        %214 = arith.mulf %168, %63 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %215 = affine.load %0[%arg7 * 8 + 3, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %216 = arith.addf %215, %214 {timing = #hls.t<16 -> 21, 5, 1>} : f32
        affine.store %216, %0[%arg7 * 8 + 3, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<21 -> 22, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %217 = affine.load %arg3[%arg7 * 8 + 4, %arg6] {partition_indices = [4, 0], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %218 = arith.mulf %arg0, %217 {timing = #hls.t<10 -> 14, 4, 1>} : f32
        %219 = arith.mulf %218, %3 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %220 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %221 = arith.addf %220, %219 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %221, %0[%arg7 * 8 + 4, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %222 = arith.mulf %218, %7 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %223 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %224 = arith.addf %223, %222 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %224, %0[%arg7 * 8 + 4, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %225 = arith.mulf %218, %11 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %226 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %227 = arith.addf %226, %225 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %227, %0[%arg7 * 8 + 4, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %228 = arith.mulf %218, %15 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %229 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %230 = arith.addf %229, %228 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %230, %0[%arg7 * 8 + 4, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %231 = arith.mulf %218, %19 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %232 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %233 = arith.addf %232, %231 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %233, %0[%arg7 * 8 + 4, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %234 = arith.mulf %218, %23 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %235 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %236 = arith.addf %235, %234 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %236, %0[%arg7 * 8 + 4, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %237 = arith.mulf %218, %27 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %238 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %239 = arith.addf %238, %237 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %239, %0[%arg7 * 8 + 4, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %240 = arith.mulf %218, %31 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %241 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %242 = arith.addf %241, %240 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %242, %0[%arg7 * 8 + 4, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %243 = arith.mulf %218, %35 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %244 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %245 = arith.addf %244, %243 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %245, %0[%arg7 * 8 + 4, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %246 = arith.mulf %218, %39 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %247 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %248 = arith.addf %247, %246 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %248, %0[%arg7 * 8 + 4, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %249 = arith.mulf %218, %43 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %250 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %251 = arith.addf %250, %249 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %251, %0[%arg7 * 8 + 4, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %252 = arith.mulf %218, %47 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %253 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %254 = arith.addf %253, %252 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %254, %0[%arg7 * 8 + 4, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %255 = arith.mulf %218, %51 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %256 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %257 = arith.addf %256, %255 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %257, %0[%arg7 * 8 + 4, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %258 = arith.mulf %218, %55 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %259 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %260 = arith.addf %259, %258 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %260, %0[%arg7 * 8 + 4, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %261 = arith.mulf %218, %59 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %262 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %263 = arith.addf %262, %261 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %263, %0[%arg7 * 8 + 4, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 4, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<22 -> 23, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<22 -> 30, 8, 0>}
        %264 = arith.mulf %218, %63 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %265 = affine.load %0[%arg7 * 8 + 4, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %266 = arith.addf %265, %264 {timing = #hls.t<18 -> 23, 5, 1>} : f32
        affine.store %266, %0[%arg7 * 8 + 4, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<23 -> 24, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %267 = affine.load %arg3[%arg7 * 8 + 5, %arg6] {partition_indices = [5, 0], timing = #hls.t<10 -> 12, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %268 = arith.mulf %arg0, %267 {timing = #hls.t<12 -> 16, 4, 1>} : f32
        %269 = arith.mulf %268, %3 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %270 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %271 = arith.addf %270, %269 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %271, %0[%arg7 * 8 + 5, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %272 = arith.mulf %268, %7 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %273 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %274 = arith.addf %273, %272 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %274, %0[%arg7 * 8 + 5, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %275 = arith.mulf %268, %11 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %276 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %277 = arith.addf %276, %275 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %277, %0[%arg7 * 8 + 5, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %278 = arith.mulf %268, %15 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %279 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %280 = arith.addf %279, %278 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %280, %0[%arg7 * 8 + 5, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %281 = arith.mulf %268, %19 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %282 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %283 = arith.addf %282, %281 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %283, %0[%arg7 * 8 + 5, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %284 = arith.mulf %268, %23 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %285 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %286 = arith.addf %285, %284 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %286, %0[%arg7 * 8 + 5, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %287 = arith.mulf %268, %27 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %288 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %289 = arith.addf %288, %287 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %289, %0[%arg7 * 8 + 5, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %290 = arith.mulf %268, %31 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %291 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %292 = arith.addf %291, %290 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %292, %0[%arg7 * 8 + 5, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %293 = arith.mulf %268, %35 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %294 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %295 = arith.addf %294, %293 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %295, %0[%arg7 * 8 + 5, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %296 = arith.mulf %268, %39 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %297 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %298 = arith.addf %297, %296 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %298, %0[%arg7 * 8 + 5, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %299 = arith.mulf %268, %43 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %300 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %301 = arith.addf %300, %299 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %301, %0[%arg7 * 8 + 5, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %302 = arith.mulf %268, %47 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %303 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %304 = arith.addf %303, %302 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %304, %0[%arg7 * 8 + 5, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %305 = arith.mulf %268, %51 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %306 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %307 = arith.addf %306, %305 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %307, %0[%arg7 * 8 + 5, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %308 = arith.mulf %268, %55 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %309 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %310 = arith.addf %309, %308 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %310, %0[%arg7 * 8 + 5, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %311 = arith.mulf %268, %59 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %312 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %313 = arith.addf %312, %311 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %313, %0[%arg7 * 8 + 5, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 5, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<24 -> 25, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<24 -> 30, 6, 0>}
        %314 = arith.mulf %268, %63 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %315 = affine.load %0[%arg7 * 8 + 5, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<18 -> 20, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %316 = arith.addf %315, %314 {timing = #hls.t<20 -> 25, 5, 1>} : f32
        affine.store %316, %0[%arg7 * 8 + 5, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<25 -> 26, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %317 = affine.load %arg3[%arg7 * 8 + 6, %arg6] {partition_indices = [6, 0], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %318 = arith.mulf %arg0, %317 {timing = #hls.t<14 -> 18, 4, 1>} : f32
        %319 = arith.mulf %318, %3 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %320 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %321 = arith.addf %320, %319 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %321, %0[%arg7 * 8 + 6, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %322 = arith.mulf %318, %7 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %323 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %324 = arith.addf %323, %322 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %324, %0[%arg7 * 8 + 6, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %325 = arith.mulf %318, %11 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %326 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %327 = arith.addf %326, %325 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %327, %0[%arg7 * 8 + 6, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %328 = arith.mulf %318, %15 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %329 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %330 = arith.addf %329, %328 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %330, %0[%arg7 * 8 + 6, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %331 = arith.mulf %318, %19 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %332 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %333 = arith.addf %332, %331 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %333, %0[%arg7 * 8 + 6, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %334 = arith.mulf %318, %23 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %335 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %336 = arith.addf %335, %334 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %336, %0[%arg7 * 8 + 6, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %337 = arith.mulf %318, %27 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %338 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %339 = arith.addf %338, %337 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %339, %0[%arg7 * 8 + 6, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %340 = arith.mulf %318, %31 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %341 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %342 = arith.addf %341, %340 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %342, %0[%arg7 * 8 + 6, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %343 = arith.mulf %318, %35 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %344 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %345 = arith.addf %344, %343 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %345, %0[%arg7 * 8 + 6, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %346 = arith.mulf %318, %39 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %347 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %348 = arith.addf %347, %346 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %348, %0[%arg7 * 8 + 6, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %349 = arith.mulf %318, %43 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %350 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %351 = arith.addf %350, %349 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %351, %0[%arg7 * 8 + 6, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %352 = arith.mulf %318, %47 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %353 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %354 = arith.addf %353, %352 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %354, %0[%arg7 * 8 + 6, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %355 = arith.mulf %318, %51 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %356 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %357 = arith.addf %356, %355 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %357, %0[%arg7 * 8 + 6, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %358 = arith.mulf %318, %55 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %359 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %360 = arith.addf %359, %358 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %360, %0[%arg7 * 8 + 6, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %361 = arith.mulf %318, %59 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %362 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %363 = arith.addf %362, %361 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %363, %0[%arg7 * 8 + 6, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 6, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<26 -> 27, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<26 -> 30, 4, 0>}
        %364 = arith.mulf %318, %63 {timing = #hls.t<18 -> 22, 4, 1>} : f32
        %365 = affine.load %0[%arg7 * 8 + 6, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %366 = arith.addf %365, %364 {timing = #hls.t<22 -> 27, 5, 1>} : f32
        affine.store %366, %0[%arg7 * 8 + 6, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %367 = affine.load %arg3[%arg7 * 8 + 7, %arg6] {partition_indices = [7, 0], timing = #hls.t<14 -> 16, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, 0, d0 floordiv 8, d1)>>
        %368 = arith.mulf %arg0, %367 {timing = #hls.t<16 -> 20, 4, 1>} : f32
        %369 = arith.mulf %368, %3 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %370 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %371 = arith.addf %370, %369 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %371, %0[%arg7 * 8 + 7, %arg8 * 16] {max_mux_size = 16 : i64, partition_indices = [-1, 0], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %372 = arith.mulf %368, %7 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %373 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %374 = arith.addf %373, %372 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %374, %0[%arg7 * 8 + 7, %arg8 * 16 + 1] {max_mux_size = 16 : i64, partition_indices = [-1, 1], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %375 = arith.mulf %368, %11 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %376 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %377 = arith.addf %376, %375 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %377, %0[%arg7 * 8 + 7, %arg8 * 16 + 2] {max_mux_size = 16 : i64, partition_indices = [-1, 2], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %378 = arith.mulf %368, %15 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %379 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %380 = arith.addf %379, %378 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %380, %0[%arg7 * 8 + 7, %arg8 * 16 + 3] {max_mux_size = 16 : i64, partition_indices = [-1, 3], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %381 = arith.mulf %368, %19 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %382 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %383 = arith.addf %382, %381 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %383, %0[%arg7 * 8 + 7, %arg8 * 16 + 4] {max_mux_size = 16 : i64, partition_indices = [-1, 4], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %384 = arith.mulf %368, %23 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %385 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %386 = arith.addf %385, %384 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %386, %0[%arg7 * 8 + 7, %arg8 * 16 + 5] {max_mux_size = 16 : i64, partition_indices = [-1, 5], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %387 = arith.mulf %368, %27 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %388 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %389 = arith.addf %388, %387 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %389, %0[%arg7 * 8 + 7, %arg8 * 16 + 6] {max_mux_size = 16 : i64, partition_indices = [-1, 6], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %390 = arith.mulf %368, %31 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %391 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %392 = arith.addf %391, %390 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %392, %0[%arg7 * 8 + 7, %arg8 * 16 + 7] {max_mux_size = 16 : i64, partition_indices = [-1, 7], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %393 = arith.mulf %368, %35 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %394 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %395 = arith.addf %394, %393 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %395, %0[%arg7 * 8 + 7, %arg8 * 16 + 8] {max_mux_size = 16 : i64, partition_indices = [-1, 8], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %396 = arith.mulf %368, %39 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %397 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %398 = arith.addf %397, %396 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %398, %0[%arg7 * 8 + 7, %arg8 * 16 + 9] {max_mux_size = 16 : i64, partition_indices = [-1, 9], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %399 = arith.mulf %368, %43 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %400 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %401 = arith.addf %400, %399 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %401, %0[%arg7 * 8 + 7, %arg8 * 16 + 10] {max_mux_size = 16 : i64, partition_indices = [-1, 10], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %402 = arith.mulf %368, %47 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %403 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %404 = arith.addf %403, %402 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %404, %0[%arg7 * 8 + 7, %arg8 * 16 + 11] {max_mux_size = 16 : i64, partition_indices = [-1, 11], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %405 = arith.mulf %368, %51 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %406 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %407 = arith.addf %406, %405 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %407, %0[%arg7 * 8 + 7, %arg8 * 16 + 12] {max_mux_size = 16 : i64, partition_indices = [-1, 12], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %408 = arith.mulf %368, %55 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %409 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %410 = arith.addf %409, %408 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %410, %0[%arg7 * 8 + 7, %arg8 * 16 + 13] {max_mux_size = 16 : i64, partition_indices = [-1, 13], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %411 = arith.mulf %368, %59 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %412 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %413 = arith.addf %412, %411 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %413, %0[%arg7 * 8 + 7, %arg8 * 16 + 14] {max_mux_size = 16 : i64, partition_indices = [-1, 14], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %cst, %0[%arg7 * 8 + 7, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<28 -> 29, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        } {timing = #hls.t<28 -> 30, 2, 0>}
        %414 = arith.mulf %368, %63 {timing = #hls.t<20 -> 24, 4, 1>} : f32
        %415 = affine.load %0[%arg7 * 8 + 7, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<22 -> 24, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %416 = arith.addf %415, %414 {timing = #hls.t<24 -> 29, 5, 1>} : f32
        affine.store %416, %0[%arg7 * 8 + 7, %arg8 * 16 + 15] {max_mux_size = 16 : i64, partition_indices = [-1, 15], timing = #hls.t<29 -> 30, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=3, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=256, iterLatency=30, minII=11>, parallel, timing = #hls.t<2147483658 -> 2147486495, 2837, 2837>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=30, minII=11>, parallel, timing = #hls.t<2147483658 -> 2148925471, 1441813, 1441813>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=30, minII=11>, timing = #hls.t<0 -> 5905580053, 5905580053, 5905580053>}
  affine.for %arg6 = 0 to 4096 {
    affine.for %arg7 = 0 to 256 {
      affine.for %arg8 = 0 to 512 {
        %1 = affine.load %arg5[%arg7 * 16, %arg8 * 8] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %2 = arith.mulf %1, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %2, %arg5[%arg7 * 16, %arg8 * 8] {partition_indices = [0, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %3 = affine.load %0[%arg7 * 16, %arg6] {max_mux_size = 16 : i64, partition_indices = [0, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %4 = affine.load %arg2[%arg6, %arg8 * 8] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %5 = arith.mulf %3, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %6 = affine.load %arg5[%arg7 * 16, %arg8 * 8] {partition_indices = [0, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %7 = arith.addf %6, %5 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %7, %arg5[%arg7 * 16, %arg8 * 8] {partition_indices = [0, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %8 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %9 = arith.mulf %8, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %9, %arg5[%arg7 * 16, %arg8 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %10 = affine.load %arg2[%arg6, %arg8 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %11 = arith.mulf %3, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %12 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %13 = arith.addf %12, %11 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %13, %arg5[%arg7 * 16, %arg8 * 8 + 1] {partition_indices = [0, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %14 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %15 = arith.mulf %14, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %15, %arg5[%arg7 * 16, %arg8 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %16 = affine.load %arg2[%arg6, %arg8 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %17 = arith.mulf %3, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %18 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %19 = arith.addf %18, %17 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %19, %arg5[%arg7 * 16, %arg8 * 8 + 2] {partition_indices = [0, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %20 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %21 = arith.mulf %20, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %21, %arg5[%arg7 * 16, %arg8 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %22 = affine.load %arg2[%arg6, %arg8 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %23 = arith.mulf %3, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %24 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %25 = arith.addf %24, %23 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %25, %arg5[%arg7 * 16, %arg8 * 8 + 3] {partition_indices = [0, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %26 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %27 = arith.mulf %26, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %27, %arg5[%arg7 * 16, %arg8 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %28 = affine.load %arg2[%arg6, %arg8 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %29 = arith.mulf %3, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %30 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %31 = arith.addf %30, %29 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %31, %arg5[%arg7 * 16, %arg8 * 8 + 4] {partition_indices = [0, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %32 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %33 = arith.mulf %32, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %33, %arg5[%arg7 * 16, %arg8 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %34 = affine.load %arg2[%arg6, %arg8 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %35 = arith.mulf %3, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %36 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %37 = arith.addf %36, %35 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %37, %arg5[%arg7 * 16, %arg8 * 8 + 5] {partition_indices = [0, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %38 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %39 = arith.mulf %38, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %39, %arg5[%arg7 * 16, %arg8 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %40 = affine.load %arg2[%arg6, %arg8 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %41 = arith.mulf %3, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %42 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %43 = arith.addf %42, %41 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %43, %arg5[%arg7 * 16, %arg8 * 8 + 6] {partition_indices = [0, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %44 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %45 = arith.mulf %44, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %45, %arg5[%arg7 * 16, %arg8 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %46 = affine.load %arg2[%arg6, %arg8 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (0, d1 mod 8, d0, d1 floordiv 8)>>
        %47 = arith.mulf %3, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %48 = affine.load %arg5[%arg7 * 16, %arg8 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %49 = arith.addf %48, %47 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %49, %arg5[%arg7 * 16, %arg8 * 8 + 7] {partition_indices = [0, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %50 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %51 = arith.mulf %50, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %51, %arg5[%arg7 * 16 + 1, %arg8 * 8] {partition_indices = [1, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %52 = affine.load %0[%arg7 * 16 + 1, %arg6] {max_mux_size = 16 : i64, partition_indices = [1, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %53 = arith.mulf %52, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %54 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8] {partition_indices = [1, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %55 = arith.addf %54, %53 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %55, %arg5[%arg7 * 16 + 1, %arg8 * 8] {partition_indices = [1, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %56 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %57 = arith.mulf %56, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %57, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %58 = arith.mulf %52, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %59 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %60 = arith.addf %59, %58 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %60, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 1] {partition_indices = [1, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %61 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %62 = arith.mulf %61, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %62, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %63 = arith.mulf %52, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %64 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %65 = arith.addf %64, %63 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %65, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 2] {partition_indices = [1, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %66 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %67 = arith.mulf %66, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %67, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %68 = arith.mulf %52, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %69 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %70 = arith.addf %69, %68 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %70, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 3] {partition_indices = [1, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %71 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %72 = arith.mulf %71, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %72, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %73 = arith.mulf %52, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %74 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %75 = arith.addf %74, %73 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %75, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 4] {partition_indices = [1, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %76 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %77 = arith.mulf %76, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %77, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %78 = arith.mulf %52, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %79 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %80 = arith.addf %79, %78 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %80, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 5] {partition_indices = [1, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %81 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %82 = arith.mulf %81, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %82, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %83 = arith.mulf %52, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %84 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %85 = arith.addf %84, %83 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %85, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 6] {partition_indices = [1, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %86 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %87 = arith.mulf %86, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %87, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %88 = arith.mulf %52, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %89 = affine.load %arg5[%arg7 * 16 + 1, %arg8 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %90 = arith.addf %89, %88 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %90, %arg5[%arg7 * 16 + 1, %arg8 * 8 + 7] {partition_indices = [1, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %91 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8] {partition_indices = [2, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %92 = arith.mulf %91, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %92, %arg5[%arg7 * 16 + 2, %arg8 * 8] {partition_indices = [2, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %93 = affine.load %0[%arg7 * 16 + 2, %arg6] {max_mux_size = 16 : i64, partition_indices = [2, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %94 = arith.mulf %93, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %95 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8] {partition_indices = [2, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %96 = arith.addf %95, %94 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %96, %arg5[%arg7 * 16 + 2, %arg8 * 8] {partition_indices = [2, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %97 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %98 = arith.mulf %97, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %98, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %99 = arith.mulf %93, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %100 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %101 = arith.addf %100, %99 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %101, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 1] {partition_indices = [2, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %102 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %103 = arith.mulf %102, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %103, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %104 = arith.mulf %93, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %105 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %106 = arith.addf %105, %104 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %106, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 2] {partition_indices = [2, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %107 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %108 = arith.mulf %107, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %108, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %109 = arith.mulf %93, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %110 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %111 = arith.addf %110, %109 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %111, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 3] {partition_indices = [2, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %112 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %113 = arith.mulf %112, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %113, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %114 = arith.mulf %93, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %115 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %116 = arith.addf %115, %114 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %116, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 4] {partition_indices = [2, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %117 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %118 = arith.mulf %117, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %118, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %119 = arith.mulf %93, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %120 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %121 = arith.addf %120, %119 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %121, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 5] {partition_indices = [2, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %122 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %123 = arith.mulf %122, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %123, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %124 = arith.mulf %93, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %125 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %126 = arith.addf %125, %124 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %126, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 6] {partition_indices = [2, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %127 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %128 = arith.mulf %127, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %128, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %129 = arith.mulf %93, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %130 = affine.load %arg5[%arg7 * 16 + 2, %arg8 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %131 = arith.addf %130, %129 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %131, %arg5[%arg7 * 16 + 2, %arg8 * 8 + 7] {partition_indices = [2, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %132 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8] {partition_indices = [3, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %133 = arith.mulf %132, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %133, %arg5[%arg7 * 16 + 3, %arg8 * 8] {partition_indices = [3, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %134 = affine.load %0[%arg7 * 16 + 3, %arg6] {max_mux_size = 16 : i64, partition_indices = [3, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %135 = arith.mulf %134, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %136 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8] {partition_indices = [3, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %137 = arith.addf %136, %135 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %137, %arg5[%arg7 * 16 + 3, %arg8 * 8] {partition_indices = [3, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %138 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %139 = arith.mulf %138, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %139, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %140 = arith.mulf %134, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %141 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %142 = arith.addf %141, %140 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %142, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 1] {partition_indices = [3, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %143 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %144 = arith.mulf %143, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %144, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %145 = arith.mulf %134, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %146 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %147 = arith.addf %146, %145 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %147, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 2] {partition_indices = [3, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %148 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %149 = arith.mulf %148, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %149, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %150 = arith.mulf %134, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %151 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %152 = arith.addf %151, %150 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %152, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 3] {partition_indices = [3, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %153 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %154 = arith.mulf %153, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %154, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %155 = arith.mulf %134, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %156 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %157 = arith.addf %156, %155 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %157, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 4] {partition_indices = [3, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %158 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %159 = arith.mulf %158, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %159, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %160 = arith.mulf %134, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %161 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %162 = arith.addf %161, %160 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %162, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 5] {partition_indices = [3, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %163 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %164 = arith.mulf %163, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %164, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %165 = arith.mulf %134, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %166 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %167 = arith.addf %166, %165 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %167, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 6] {partition_indices = [3, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %168 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %169 = arith.mulf %168, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %169, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %170 = arith.mulf %134, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %171 = affine.load %arg5[%arg7 * 16 + 3, %arg8 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %172 = arith.addf %171, %170 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %172, %arg5[%arg7 * 16 + 3, %arg8 * 8 + 7] {partition_indices = [3, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %173 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8] {partition_indices = [4, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %174 = arith.mulf %173, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %174, %arg5[%arg7 * 16 + 4, %arg8 * 8] {partition_indices = [4, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %175 = affine.load %0[%arg7 * 16 + 4, %arg6] {max_mux_size = 16 : i64, partition_indices = [4, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %176 = arith.mulf %175, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %177 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8] {partition_indices = [4, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %178 = arith.addf %177, %176 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %178, %arg5[%arg7 * 16 + 4, %arg8 * 8] {partition_indices = [4, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %179 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %180 = arith.mulf %179, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %180, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %181 = arith.mulf %175, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %182 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %183 = arith.addf %182, %181 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %183, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 1] {partition_indices = [4, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %184 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %185 = arith.mulf %184, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %185, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %186 = arith.mulf %175, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %187 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %188 = arith.addf %187, %186 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %188, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 2] {partition_indices = [4, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %189 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %190 = arith.mulf %189, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %190, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %191 = arith.mulf %175, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %192 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %193 = arith.addf %192, %191 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %193, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 3] {partition_indices = [4, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %194 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %195 = arith.mulf %194, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %195, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %196 = arith.mulf %175, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %197 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %198 = arith.addf %197, %196 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %198, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 4] {partition_indices = [4, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %199 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %200 = arith.mulf %199, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %200, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %201 = arith.mulf %175, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %202 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %203 = arith.addf %202, %201 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %203, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 5] {partition_indices = [4, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %204 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %205 = arith.mulf %204, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %205, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %206 = arith.mulf %175, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %207 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %208 = arith.addf %207, %206 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %208, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 6] {partition_indices = [4, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %209 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %210 = arith.mulf %209, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %210, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %211 = arith.mulf %175, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %212 = affine.load %arg5[%arg7 * 16 + 4, %arg8 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %213 = arith.addf %212, %211 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %213, %arg5[%arg7 * 16 + 4, %arg8 * 8 + 7] {partition_indices = [4, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %214 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8] {partition_indices = [5, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %215 = arith.mulf %214, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %215, %arg5[%arg7 * 16 + 5, %arg8 * 8] {partition_indices = [5, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %216 = affine.load %0[%arg7 * 16 + 5, %arg6] {max_mux_size = 16 : i64, partition_indices = [5, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %217 = arith.mulf %216, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %218 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8] {partition_indices = [5, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %219 = arith.addf %218, %217 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %219, %arg5[%arg7 * 16 + 5, %arg8 * 8] {partition_indices = [5, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %220 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %221 = arith.mulf %220, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %221, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %222 = arith.mulf %216, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %223 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %224 = arith.addf %223, %222 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %224, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 1] {partition_indices = [5, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %225 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %226 = arith.mulf %225, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %226, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %227 = arith.mulf %216, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %228 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %229 = arith.addf %228, %227 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %229, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 2] {partition_indices = [5, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %230 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %231 = arith.mulf %230, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %231, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %232 = arith.mulf %216, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %233 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %234 = arith.addf %233, %232 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %234, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 3] {partition_indices = [5, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %235 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %236 = arith.mulf %235, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %236, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %237 = arith.mulf %216, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %238 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %239 = arith.addf %238, %237 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %239, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 4] {partition_indices = [5, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %240 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %241 = arith.mulf %240, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %241, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %242 = arith.mulf %216, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %243 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %244 = arith.addf %243, %242 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %244, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 5] {partition_indices = [5, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %245 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %246 = arith.mulf %245, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %246, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %247 = arith.mulf %216, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %248 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %249 = arith.addf %248, %247 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %249, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 6] {partition_indices = [5, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %250 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %251 = arith.mulf %250, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %251, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %252 = arith.mulf %216, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %253 = affine.load %arg5[%arg7 * 16 + 5, %arg8 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %254 = arith.addf %253, %252 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %254, %arg5[%arg7 * 16 + 5, %arg8 * 8 + 7] {partition_indices = [5, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %255 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8] {partition_indices = [6, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %256 = arith.mulf %255, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %256, %arg5[%arg7 * 16 + 6, %arg8 * 8] {partition_indices = [6, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %257 = affine.load %0[%arg7 * 16 + 6, %arg6] {max_mux_size = 16 : i64, partition_indices = [6, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %258 = arith.mulf %257, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %259 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8] {partition_indices = [6, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %260 = arith.addf %259, %258 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %260, %arg5[%arg7 * 16 + 6, %arg8 * 8] {partition_indices = [6, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %261 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %262 = arith.mulf %261, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %262, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %263 = arith.mulf %257, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %264 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %265 = arith.addf %264, %263 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %265, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 1] {partition_indices = [6, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %266 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %267 = arith.mulf %266, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %267, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %268 = arith.mulf %257, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %269 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %270 = arith.addf %269, %268 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %270, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 2] {partition_indices = [6, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %271 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %272 = arith.mulf %271, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %272, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %273 = arith.mulf %257, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %274 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %275 = arith.addf %274, %273 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %275, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 3] {partition_indices = [6, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %276 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %277 = arith.mulf %276, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %277, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %278 = arith.mulf %257, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %279 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %280 = arith.addf %279, %278 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %280, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 4] {partition_indices = [6, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %281 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %282 = arith.mulf %281, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %282, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %283 = arith.mulf %257, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %284 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %285 = arith.addf %284, %283 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %285, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 5] {partition_indices = [6, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %286 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %287 = arith.mulf %286, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %287, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %288 = arith.mulf %257, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %289 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %290 = arith.addf %289, %288 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %290, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 6] {partition_indices = [6, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %291 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %292 = arith.mulf %291, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %292, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %293 = arith.mulf %257, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %294 = affine.load %arg5[%arg7 * 16 + 6, %arg8 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %295 = arith.addf %294, %293 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %295, %arg5[%arg7 * 16 + 6, %arg8 * 8 + 7] {partition_indices = [6, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %296 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8] {partition_indices = [7, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %297 = arith.mulf %296, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %297, %arg5[%arg7 * 16 + 7, %arg8 * 8] {partition_indices = [7, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %298 = affine.load %0[%arg7 * 16 + 7, %arg6] {max_mux_size = 16 : i64, partition_indices = [7, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %299 = arith.mulf %298, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %300 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8] {partition_indices = [7, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %301 = arith.addf %300, %299 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %301, %arg5[%arg7 * 16 + 7, %arg8 * 8] {partition_indices = [7, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %302 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %303 = arith.mulf %302, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %303, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %304 = arith.mulf %298, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %305 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %306 = arith.addf %305, %304 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %306, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 1] {partition_indices = [7, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %307 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %308 = arith.mulf %307, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %308, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %309 = arith.mulf %298, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %310 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %311 = arith.addf %310, %309 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %311, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 2] {partition_indices = [7, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %312 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %313 = arith.mulf %312, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %313, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %314 = arith.mulf %298, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %315 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %316 = arith.addf %315, %314 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %316, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 3] {partition_indices = [7, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %317 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %318 = arith.mulf %317, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %318, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %319 = arith.mulf %298, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %320 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %321 = arith.addf %320, %319 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %321, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 4] {partition_indices = [7, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %322 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %323 = arith.mulf %322, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %323, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %324 = arith.mulf %298, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %325 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %326 = arith.addf %325, %324 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %326, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 5] {partition_indices = [7, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %327 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %328 = arith.mulf %327, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %328, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %329 = arith.mulf %298, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %330 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %331 = arith.addf %330, %329 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %331, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 6] {partition_indices = [7, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %332 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %333 = arith.mulf %332, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %333, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %334 = arith.mulf %298, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %335 = affine.load %arg5[%arg7 * 16 + 7, %arg8 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %336 = arith.addf %335, %334 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %336, %arg5[%arg7 * 16 + 7, %arg8 * 8 + 7] {partition_indices = [7, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %337 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8] {partition_indices = [8, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %338 = arith.mulf %337, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %338, %arg5[%arg7 * 16 + 8, %arg8 * 8] {partition_indices = [8, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %339 = affine.load %0[%arg7 * 16 + 8, %arg6] {max_mux_size = 16 : i64, partition_indices = [8, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %340 = arith.mulf %339, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %341 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8] {partition_indices = [8, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %342 = arith.addf %341, %340 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %342, %arg5[%arg7 * 16 + 8, %arg8 * 8] {partition_indices = [8, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %343 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %344 = arith.mulf %343, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %344, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %345 = arith.mulf %339, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %346 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %347 = arith.addf %346, %345 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %347, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 1] {partition_indices = [8, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %348 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %349 = arith.mulf %348, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %349, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %350 = arith.mulf %339, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %351 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %352 = arith.addf %351, %350 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %352, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 2] {partition_indices = [8, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %353 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %354 = arith.mulf %353, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %354, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %355 = arith.mulf %339, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %356 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %357 = arith.addf %356, %355 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %357, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 3] {partition_indices = [8, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %358 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %359 = arith.mulf %358, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %359, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %360 = arith.mulf %339, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %361 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %362 = arith.addf %361, %360 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %362, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 4] {partition_indices = [8, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %363 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %364 = arith.mulf %363, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %364, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %365 = arith.mulf %339, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %366 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %367 = arith.addf %366, %365 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %367, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 5] {partition_indices = [8, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %368 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %369 = arith.mulf %368, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %369, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %370 = arith.mulf %339, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %371 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %372 = arith.addf %371, %370 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %372, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 6] {partition_indices = [8, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %373 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %374 = arith.mulf %373, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %374, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %375 = arith.mulf %339, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %376 = affine.load %arg5[%arg7 * 16 + 8, %arg8 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %377 = arith.addf %376, %375 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %377, %arg5[%arg7 * 16 + 8, %arg8 * 8 + 7] {partition_indices = [8, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %378 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8] {partition_indices = [9, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %379 = arith.mulf %378, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %379, %arg5[%arg7 * 16 + 9, %arg8 * 8] {partition_indices = [9, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %380 = affine.load %0[%arg7 * 16 + 9, %arg6] {max_mux_size = 16 : i64, partition_indices = [9, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %381 = arith.mulf %380, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %382 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8] {partition_indices = [9, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %383 = arith.addf %382, %381 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %383, %arg5[%arg7 * 16 + 9, %arg8 * 8] {partition_indices = [9, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %384 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %385 = arith.mulf %384, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %385, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %386 = arith.mulf %380, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %387 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %388 = arith.addf %387, %386 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %388, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 1] {partition_indices = [9, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %389 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %390 = arith.mulf %389, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %390, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %391 = arith.mulf %380, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %392 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %393 = arith.addf %392, %391 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %393, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 2] {partition_indices = [9, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %394 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %395 = arith.mulf %394, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %395, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %396 = arith.mulf %380, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %397 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %398 = arith.addf %397, %396 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %398, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 3] {partition_indices = [9, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %399 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %400 = arith.mulf %399, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %400, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %401 = arith.mulf %380, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %402 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %403 = arith.addf %402, %401 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %403, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 4] {partition_indices = [9, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %404 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %405 = arith.mulf %404, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %405, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %406 = arith.mulf %380, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %407 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %408 = arith.addf %407, %406 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %408, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 5] {partition_indices = [9, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %409 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %410 = arith.mulf %409, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %410, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %411 = arith.mulf %380, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %412 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %413 = arith.addf %412, %411 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %413, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 6] {partition_indices = [9, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %414 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %415 = arith.mulf %414, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %415, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %416 = arith.mulf %380, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %417 = affine.load %arg5[%arg7 * 16 + 9, %arg8 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %418 = arith.addf %417, %416 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %418, %arg5[%arg7 * 16 + 9, %arg8 * 8 + 7] {partition_indices = [9, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %419 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8] {partition_indices = [10, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %420 = arith.mulf %419, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %420, %arg5[%arg7 * 16 + 10, %arg8 * 8] {partition_indices = [10, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %421 = affine.load %0[%arg7 * 16 + 10, %arg6] {max_mux_size = 16 : i64, partition_indices = [10, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %422 = arith.mulf %421, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %423 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8] {partition_indices = [10, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %424 = arith.addf %423, %422 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %424, %arg5[%arg7 * 16 + 10, %arg8 * 8] {partition_indices = [10, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %425 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %426 = arith.mulf %425, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %426, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %427 = arith.mulf %421, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %428 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %429 = arith.addf %428, %427 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %429, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 1] {partition_indices = [10, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %430 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %431 = arith.mulf %430, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %431, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %432 = arith.mulf %421, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %433 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %434 = arith.addf %433, %432 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %434, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 2] {partition_indices = [10, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %435 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %436 = arith.mulf %435, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %436, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %437 = arith.mulf %421, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %438 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %439 = arith.addf %438, %437 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %439, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 3] {partition_indices = [10, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %440 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %441 = arith.mulf %440, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %441, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %442 = arith.mulf %421, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %443 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %444 = arith.addf %443, %442 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %444, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 4] {partition_indices = [10, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %445 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %446 = arith.mulf %445, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %446, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %447 = arith.mulf %421, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %448 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %449 = arith.addf %448, %447 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %449, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 5] {partition_indices = [10, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %450 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %451 = arith.mulf %450, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %451, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %452 = arith.mulf %421, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %453 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %454 = arith.addf %453, %452 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %454, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 6] {partition_indices = [10, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %455 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %456 = arith.mulf %455, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %456, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %457 = arith.mulf %421, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %458 = affine.load %arg5[%arg7 * 16 + 10, %arg8 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %459 = arith.addf %458, %457 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %459, %arg5[%arg7 * 16 + 10, %arg8 * 8 + 7] {partition_indices = [10, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %460 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8] {partition_indices = [11, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %461 = arith.mulf %460, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %461, %arg5[%arg7 * 16 + 11, %arg8 * 8] {partition_indices = [11, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %462 = affine.load %0[%arg7 * 16 + 11, %arg6] {max_mux_size = 16 : i64, partition_indices = [11, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %463 = arith.mulf %462, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %464 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8] {partition_indices = [11, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %465 = arith.addf %464, %463 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %465, %arg5[%arg7 * 16 + 11, %arg8 * 8] {partition_indices = [11, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %466 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %467 = arith.mulf %466, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %467, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %468 = arith.mulf %462, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %469 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %470 = arith.addf %469, %468 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %470, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 1] {partition_indices = [11, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %471 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %472 = arith.mulf %471, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %472, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %473 = arith.mulf %462, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %474 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %475 = arith.addf %474, %473 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %475, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 2] {partition_indices = [11, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %476 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %477 = arith.mulf %476, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %477, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %478 = arith.mulf %462, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %479 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %480 = arith.addf %479, %478 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %480, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 3] {partition_indices = [11, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %481 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %482 = arith.mulf %481, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %482, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %483 = arith.mulf %462, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %484 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %485 = arith.addf %484, %483 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %485, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 4] {partition_indices = [11, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %486 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %487 = arith.mulf %486, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %487, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %488 = arith.mulf %462, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %489 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %490 = arith.addf %489, %488 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %490, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 5] {partition_indices = [11, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %491 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %492 = arith.mulf %491, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %492, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %493 = arith.mulf %462, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %494 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %495 = arith.addf %494, %493 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %495, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 6] {partition_indices = [11, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %496 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %497 = arith.mulf %496, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %497, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %498 = arith.mulf %462, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %499 = affine.load %arg5[%arg7 * 16 + 11, %arg8 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %500 = arith.addf %499, %498 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %500, %arg5[%arg7 * 16 + 11, %arg8 * 8 + 7] {partition_indices = [11, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %501 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8] {partition_indices = [12, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %502 = arith.mulf %501, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %502, %arg5[%arg7 * 16 + 12, %arg8 * 8] {partition_indices = [12, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %503 = affine.load %0[%arg7 * 16 + 12, %arg6] {max_mux_size = 16 : i64, partition_indices = [12, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %504 = arith.mulf %503, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %505 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8] {partition_indices = [12, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %506 = arith.addf %505, %504 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %506, %arg5[%arg7 * 16 + 12, %arg8 * 8] {partition_indices = [12, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %507 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %508 = arith.mulf %507, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %508, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %509 = arith.mulf %503, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %510 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %511 = arith.addf %510, %509 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %511, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 1] {partition_indices = [12, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %512 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %513 = arith.mulf %512, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %513, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %514 = arith.mulf %503, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %515 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %516 = arith.addf %515, %514 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %516, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 2] {partition_indices = [12, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %517 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %518 = arith.mulf %517, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %518, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %519 = arith.mulf %503, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %520 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %521 = arith.addf %520, %519 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %521, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 3] {partition_indices = [12, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %522 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %523 = arith.mulf %522, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %523, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %524 = arith.mulf %503, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %525 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %526 = arith.addf %525, %524 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %526, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 4] {partition_indices = [12, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %527 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %528 = arith.mulf %527, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %528, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %529 = arith.mulf %503, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %530 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %531 = arith.addf %530, %529 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %531, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 5] {partition_indices = [12, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %532 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %533 = arith.mulf %532, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %533, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %534 = arith.mulf %503, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %535 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %536 = arith.addf %535, %534 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %536, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 6] {partition_indices = [12, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %537 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %538 = arith.mulf %537, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %538, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %539 = arith.mulf %503, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %540 = affine.load %arg5[%arg7 * 16 + 12, %arg8 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %541 = arith.addf %540, %539 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %541, %arg5[%arg7 * 16 + 12, %arg8 * 8 + 7] {partition_indices = [12, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %542 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8] {partition_indices = [13, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %543 = arith.mulf %542, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %543, %arg5[%arg7 * 16 + 13, %arg8 * 8] {partition_indices = [13, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %544 = affine.load %0[%arg7 * 16 + 13, %arg6] {max_mux_size = 16 : i64, partition_indices = [13, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %545 = arith.mulf %544, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %546 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8] {partition_indices = [13, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %547 = arith.addf %546, %545 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %547, %arg5[%arg7 * 16 + 13, %arg8 * 8] {partition_indices = [13, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %548 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %549 = arith.mulf %548, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %549, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %550 = arith.mulf %544, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %551 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %552 = arith.addf %551, %550 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %552, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 1] {partition_indices = [13, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %553 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %554 = arith.mulf %553, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %554, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %555 = arith.mulf %544, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %556 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %557 = arith.addf %556, %555 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %557, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 2] {partition_indices = [13, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %558 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %559 = arith.mulf %558, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %559, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %560 = arith.mulf %544, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %561 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %562 = arith.addf %561, %560 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %562, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 3] {partition_indices = [13, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %563 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %564 = arith.mulf %563, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %564, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %565 = arith.mulf %544, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %566 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %567 = arith.addf %566, %565 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %567, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 4] {partition_indices = [13, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %568 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %569 = arith.mulf %568, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %569, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %570 = arith.mulf %544, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %571 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %572 = arith.addf %571, %570 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %572, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 5] {partition_indices = [13, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %573 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %574 = arith.mulf %573, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %574, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %575 = arith.mulf %544, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %576 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %577 = arith.addf %576, %575 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %577, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 6] {partition_indices = [13, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %578 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %579 = arith.mulf %578, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %579, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %580 = arith.mulf %544, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %581 = affine.load %arg5[%arg7 * 16 + 13, %arg8 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %582 = arith.addf %581, %580 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %582, %arg5[%arg7 * 16 + 13, %arg8 * 8 + 7] {partition_indices = [13, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %583 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8] {partition_indices = [14, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %584 = arith.mulf %583, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %584, %arg5[%arg7 * 16 + 14, %arg8 * 8] {partition_indices = [14, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %585 = affine.load %0[%arg7 * 16 + 14, %arg6] {max_mux_size = 16 : i64, partition_indices = [14, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %586 = arith.mulf %585, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %587 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8] {partition_indices = [14, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %588 = arith.addf %587, %586 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %588, %arg5[%arg7 * 16 + 14, %arg8 * 8] {partition_indices = [14, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %589 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %590 = arith.mulf %589, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %590, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %591 = arith.mulf %585, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %592 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %593 = arith.addf %592, %591 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %593, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 1] {partition_indices = [14, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %594 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %595 = arith.mulf %594, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %595, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %596 = arith.mulf %585, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %597 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %598 = arith.addf %597, %596 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %598, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 2] {partition_indices = [14, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %599 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %600 = arith.mulf %599, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %600, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %601 = arith.mulf %585, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %602 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %603 = arith.addf %602, %601 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %603, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 3] {partition_indices = [14, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %604 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %605 = arith.mulf %604, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %605, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %606 = arith.mulf %585, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %607 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %608 = arith.addf %607, %606 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %608, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 4] {partition_indices = [14, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %609 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %610 = arith.mulf %609, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %610, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %611 = arith.mulf %585, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %612 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %613 = arith.addf %612, %611 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %613, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 5] {partition_indices = [14, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %614 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %615 = arith.mulf %614, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %615, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %616 = arith.mulf %585, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %617 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %618 = arith.addf %617, %616 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %618, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 6] {partition_indices = [14, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %619 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %620 = arith.mulf %619, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %620, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %621 = arith.mulf %585, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %622 = affine.load %arg5[%arg7 * 16 + 14, %arg8 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %623 = arith.addf %622, %621 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %623, %arg5[%arg7 * 16 + 14, %arg8 * 8 + 7] {partition_indices = [14, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %624 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8] {partition_indices = [15, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %625 = arith.mulf %624, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %625, %arg5[%arg7 * 16 + 15, %arg8 * 8] {partition_indices = [15, 0], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %626 = affine.load %0[%arg7 * 16 + 15, %arg6] {max_mux_size = 16 : i64, partition_indices = [15, -1], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 16, d0 floordiv 16, d1 floordiv 16)>>
        %627 = arith.mulf %626, %4 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %628 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8] {partition_indices = [15, 0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %629 = arith.addf %628, %627 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %629, %arg5[%arg7 * 16 + 15, %arg8 * 8] {partition_indices = [15, 0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %630 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %631 = arith.mulf %630, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %631, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %632 = arith.mulf %626, %10 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %633 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %634 = arith.addf %633, %632 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %634, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 1] {partition_indices = [15, 1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %635 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %636 = arith.mulf %635, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %636, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %637 = arith.mulf %626, %16 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %638 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %639 = arith.addf %638, %637 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %639, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 2] {partition_indices = [15, 2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %640 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %641 = arith.mulf %640, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %641, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %642 = arith.mulf %626, %22 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %643 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %644 = arith.addf %643, %642 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %644, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 3] {partition_indices = [15, 3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %645 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %646 = arith.mulf %645, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %646, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %647 = arith.mulf %626, %28 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %648 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %649 = arith.addf %648, %647 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %649, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 4] {partition_indices = [15, 4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %650 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %651 = arith.mulf %650, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %651, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %652 = arith.mulf %626, %34 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %653 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %654 = arith.addf %653, %652 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %654, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 5] {partition_indices = [15, 5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %655 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %656 = arith.mulf %655, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %656, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %657 = arith.mulf %626, %40 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %658 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %659 = arith.addf %658, %657 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %659, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 6] {partition_indices = [15, 6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %660 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %661 = arith.mulf %660, %arg1 {timing = #hls.t<6 -> 10, 4, 1>} : f32
        affine.if affine_set<(d0) : (d0 == 0)>(%arg6) {
          affine.store %661, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<10 -> 11, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        } {timing = #hls.t<10 -> 12, 2, 0>}
        %662 = arith.mulf %626, %46 {timing = #hls.t<2 -> 6, 4, 1>} : f32
        %663 = affine.load %arg5[%arg7 * 16 + 15, %arg8 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
        %664 = arith.addf %663, %662 {timing = #hls.t<6 -> 11, 5, 1>} : f32
        affine.store %664, %arg5[%arg7 * 16 + 15, %arg8 * 8 + 7] {partition_indices = [15, 7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 16, d1 mod 8, d0 floordiv 16, d1 floordiv 8)>>
      } {loop_directive = #hls.ld<pipeline=true, targetII=4, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=512, iterLatency=12, minII=4>, parallel, timing = #hls.t<0 -> 2058, 2058, 2058>}
    } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=12, minII=4>, parallel, timing = #hls.t<0 -> 524298, 524298, 524298>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=536870912, iterLatency=12, minII=4>, timing = #hls.t<5905580053 -> 8053063711, 2147483658, 2147483658>}
  return {timing = #hls.t<8053063711 -> 8053063711, 0, 0>}
}
