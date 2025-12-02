func @test_bicg(%arg0: memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>, %arg1: memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>, %arg2: memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>, %arg3: memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>, %arg4: memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>) attributes {llvm.linkage = #llvm.linkage<external>, resource = #hls.r<lut=0, dsp=20, bram=0>, timing = #hls.t<0 -> 8388680, 8388680, 8388680>, top_func} {
  affine.for %arg5 = 0 to 256 {
    affine.for %arg6 = 0 to 512 {
      %0 = affine.load %arg0[%arg6 * 8, %arg5 * 16] {partition_indices = [0, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %1 = affine.load %arg4[%arg6 * 8] {partition_indices = [0], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %2 = arith.mulf %0, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %3 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %4 = arith.addf %3, %2 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %4, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %5 = affine.load %arg3[%arg5 * 16] {partition_indices = [0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %6 = arith.mulf %0, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %7 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %8 = arith.addf %7, %6 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %8, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %9 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16] {partition_indices = [1, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %10 = affine.load %arg4[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %11 = arith.mulf %9, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %12 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %13 = arith.addf %12, %11 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %13, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %14 = arith.mulf %9, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %15 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %16 = arith.addf %15, %14 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %16, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %17 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16] {partition_indices = [2, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %18 = affine.load %arg4[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %19 = arith.mulf %17, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %20 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %21 = arith.addf %20, %19 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %21, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %22 = arith.mulf %17, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %23 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %24 = arith.addf %23, %22 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %24, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %25 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16] {partition_indices = [3, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %26 = affine.load %arg4[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %27 = arith.mulf %25, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %28 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %29 = arith.addf %28, %27 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %29, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %30 = arith.mulf %25, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %31 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %32 = arith.addf %31, %30 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %32, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %33 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16] {partition_indices = [4, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %34 = affine.load %arg4[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %35 = arith.mulf %33, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %36 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %37 = arith.addf %36, %35 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %37, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %38 = arith.mulf %33, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %39 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %40 = arith.addf %39, %38 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %40, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %41 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16] {partition_indices = [5, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %42 = affine.load %arg4[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %43 = arith.mulf %41, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %44 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %45 = arith.addf %44, %43 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %45, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %46 = arith.mulf %41, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %47 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %48 = arith.addf %47, %46 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %48, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %49 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16] {partition_indices = [6, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %50 = affine.load %arg4[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<112 -> 114, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %51 = arith.mulf %49, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %52 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %53 = arith.addf %52, %51 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %53, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %54 = arith.mulf %49, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %55 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %56 = arith.addf %55, %54 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %56, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %57 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16] {partition_indices = [7, 0], timing = #hls.t<0 -> 2, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %58 = affine.load %arg4[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<120 -> 122, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %59 = arith.mulf %57, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %60 = affine.load %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %61 = arith.addf %60, %59 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %61, %arg1[%arg5 * 16] {partition_indices = [0], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %62 = arith.mulf %57, %5 {timing = #hls.t<2 -> 6, 4, 1>} : f32
      %63 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<4 -> 6, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %64 = arith.addf %63, %62 {timing = #hls.t<6 -> 11, 5, 1>} : f32
      affine.store %64, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<11 -> 12, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %65 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 1] {partition_indices = [0, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %66 = arith.mulf %65, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %67 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %68 = arith.addf %67, %66 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %68, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %69 = affine.load %arg3[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %70 = arith.mulf %65, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %71 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %72 = arith.addf %71, %70 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %72, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %73 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 1] {partition_indices = [1, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %74 = arith.mulf %73, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %75 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %76 = arith.addf %75, %74 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %76, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %77 = arith.mulf %73, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %78 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %79 = arith.addf %78, %77 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %79, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %80 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 1] {partition_indices = [2, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %81 = arith.mulf %80, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %82 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %83 = arith.addf %82, %81 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %83, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %84 = arith.mulf %80, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %85 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %86 = arith.addf %85, %84 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %86, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %87 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 1] {partition_indices = [3, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %88 = arith.mulf %87, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %89 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %90 = arith.addf %89, %88 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %90, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %91 = arith.mulf %87, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %92 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %93 = arith.addf %92, %91 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %93, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %94 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 1] {partition_indices = [4, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %95 = arith.mulf %94, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %96 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %97 = arith.addf %96, %95 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %97, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %98 = arith.mulf %94, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %99 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %100 = arith.addf %99, %98 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %100, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %101 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 1] {partition_indices = [5, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %102 = arith.mulf %101, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %103 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %104 = arith.addf %103, %102 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %104, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %105 = arith.mulf %101, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %106 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %107 = arith.addf %106, %105 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %107, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %108 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 1] {partition_indices = [6, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %109 = arith.mulf %108, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %110 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %111 = arith.addf %110, %109 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %111, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %112 = arith.mulf %108, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %113 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %114 = arith.addf %113, %112 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %114, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %115 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 1] {partition_indices = [7, 1], timing = #hls.t<8 -> 10, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %116 = arith.mulf %115, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %117 = affine.load %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %118 = arith.addf %117, %116 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %118, %arg1[%arg5 * 16 + 1] {partition_indices = [1], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %119 = arith.mulf %115, %69 {timing = #hls.t<10 -> 14, 4, 1>} : f32
      %120 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<12 -> 14, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %121 = arith.addf %120, %119 {timing = #hls.t<14 -> 19, 5, 1>} : f32
      affine.store %121, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<19 -> 20, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %122 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 2] {partition_indices = [0, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %123 = arith.mulf %122, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %124 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %125 = arith.addf %124, %123 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %125, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %126 = affine.load %arg3[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %127 = arith.mulf %122, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %128 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %129 = arith.addf %128, %127 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %129, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %130 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 2] {partition_indices = [1, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %131 = arith.mulf %130, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %132 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %133 = arith.addf %132, %131 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %133, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %134 = arith.mulf %130, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %135 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %136 = arith.addf %135, %134 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %136, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %137 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 2] {partition_indices = [2, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %138 = arith.mulf %137, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %139 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %140 = arith.addf %139, %138 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %140, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %141 = arith.mulf %137, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %142 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %143 = arith.addf %142, %141 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %143, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %144 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 2] {partition_indices = [3, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %145 = arith.mulf %144, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %146 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %147 = arith.addf %146, %145 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %147, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %148 = arith.mulf %144, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %149 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %150 = arith.addf %149, %148 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %150, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %151 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 2] {partition_indices = [4, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %152 = arith.mulf %151, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %153 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %154 = arith.addf %153, %152 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %154, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %155 = arith.mulf %151, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %156 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %157 = arith.addf %156, %155 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %157, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %158 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 2] {partition_indices = [5, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %159 = arith.mulf %158, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %160 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %161 = arith.addf %160, %159 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %161, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %162 = arith.mulf %158, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %163 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %164 = arith.addf %163, %162 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %164, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %165 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 2] {partition_indices = [6, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %166 = arith.mulf %165, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %167 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %168 = arith.addf %167, %166 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %168, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %169 = arith.mulf %165, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %170 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %171 = arith.addf %170, %169 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %171, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %172 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 2] {partition_indices = [7, 2], timing = #hls.t<16 -> 18, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %173 = arith.mulf %172, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %174 = affine.load %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %175 = arith.addf %174, %173 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %175, %arg1[%arg5 * 16 + 2] {partition_indices = [2], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %176 = arith.mulf %172, %126 {timing = #hls.t<18 -> 22, 4, 1>} : f32
      %177 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<20 -> 22, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %178 = arith.addf %177, %176 {timing = #hls.t<22 -> 27, 5, 1>} : f32
      affine.store %178, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<27 -> 28, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %179 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 3] {partition_indices = [0, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %180 = arith.mulf %179, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %181 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %182 = arith.addf %181, %180 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %182, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %183 = affine.load %arg3[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %184 = arith.mulf %179, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %185 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %186 = arith.addf %185, %184 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %186, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %187 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 3] {partition_indices = [1, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %188 = arith.mulf %187, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %189 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %190 = arith.addf %189, %188 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %190, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %191 = arith.mulf %187, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %192 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %193 = arith.addf %192, %191 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %193, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %194 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 3] {partition_indices = [2, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %195 = arith.mulf %194, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %196 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %197 = arith.addf %196, %195 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %197, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %198 = arith.mulf %194, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %199 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %200 = arith.addf %199, %198 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %200, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %201 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 3] {partition_indices = [3, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %202 = arith.mulf %201, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %203 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %204 = arith.addf %203, %202 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %204, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %205 = arith.mulf %201, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %206 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %207 = arith.addf %206, %205 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %207, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %208 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 3] {partition_indices = [4, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %209 = arith.mulf %208, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %210 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %211 = arith.addf %210, %209 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %211, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %212 = arith.mulf %208, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %213 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %214 = arith.addf %213, %212 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %214, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %215 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 3] {partition_indices = [5, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %216 = arith.mulf %215, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %217 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %218 = arith.addf %217, %216 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %218, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %219 = arith.mulf %215, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %220 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %221 = arith.addf %220, %219 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %221, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %222 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 3] {partition_indices = [6, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %223 = arith.mulf %222, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %224 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %225 = arith.addf %224, %223 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %225, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %226 = arith.mulf %222, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %227 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %228 = arith.addf %227, %226 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %228, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %229 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 3] {partition_indices = [7, 3], timing = #hls.t<24 -> 26, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %230 = arith.mulf %229, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %231 = affine.load %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %232 = arith.addf %231, %230 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %232, %arg1[%arg5 * 16 + 3] {partition_indices = [3], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %233 = arith.mulf %229, %183 {timing = #hls.t<26 -> 30, 4, 1>} : f32
      %234 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<28 -> 30, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %235 = arith.addf %234, %233 {timing = #hls.t<30 -> 35, 5, 1>} : f32
      affine.store %235, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<35 -> 36, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %236 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 4] {partition_indices = [0, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %237 = arith.mulf %236, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %238 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %239 = arith.addf %238, %237 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %239, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %240 = affine.load %arg3[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %241 = arith.mulf %236, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %242 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %243 = arith.addf %242, %241 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %243, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %244 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 4] {partition_indices = [1, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %245 = arith.mulf %244, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %246 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %247 = arith.addf %246, %245 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %247, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %248 = arith.mulf %244, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %249 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %250 = arith.addf %249, %248 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %250, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %251 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 4] {partition_indices = [2, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %252 = arith.mulf %251, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %253 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %254 = arith.addf %253, %252 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %254, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %255 = arith.mulf %251, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %256 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %257 = arith.addf %256, %255 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %257, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %258 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 4] {partition_indices = [3, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %259 = arith.mulf %258, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %260 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %261 = arith.addf %260, %259 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %261, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %262 = arith.mulf %258, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %263 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %264 = arith.addf %263, %262 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %264, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %265 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 4] {partition_indices = [4, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %266 = arith.mulf %265, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %267 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %268 = arith.addf %267, %266 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %268, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %269 = arith.mulf %265, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %270 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %271 = arith.addf %270, %269 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %271, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %272 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 4] {partition_indices = [5, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %273 = arith.mulf %272, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %274 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %275 = arith.addf %274, %273 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %275, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %276 = arith.mulf %272, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %277 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %278 = arith.addf %277, %276 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %278, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %279 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 4] {partition_indices = [6, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %280 = arith.mulf %279, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %281 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %282 = arith.addf %281, %280 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %282, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %283 = arith.mulf %279, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %284 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %285 = arith.addf %284, %283 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %285, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %286 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 4] {partition_indices = [7, 4], timing = #hls.t<32 -> 34, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %287 = arith.mulf %286, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %288 = affine.load %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %289 = arith.addf %288, %287 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %289, %arg1[%arg5 * 16 + 4] {partition_indices = [4], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %290 = arith.mulf %286, %240 {timing = #hls.t<34 -> 38, 4, 1>} : f32
      %291 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<36 -> 38, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %292 = arith.addf %291, %290 {timing = #hls.t<38 -> 43, 5, 1>} : f32
      affine.store %292, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<43 -> 44, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %293 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 5] {partition_indices = [0, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %294 = arith.mulf %293, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %295 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %296 = arith.addf %295, %294 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %296, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %297 = affine.load %arg3[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %298 = arith.mulf %293, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %299 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %300 = arith.addf %299, %298 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %300, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %301 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 5] {partition_indices = [1, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %302 = arith.mulf %301, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %303 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %304 = arith.addf %303, %302 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %304, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %305 = arith.mulf %301, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %306 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %307 = arith.addf %306, %305 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %307, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %308 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 5] {partition_indices = [2, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %309 = arith.mulf %308, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %310 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %311 = arith.addf %310, %309 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %311, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %312 = arith.mulf %308, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %313 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %314 = arith.addf %313, %312 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %314, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %315 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 5] {partition_indices = [3, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %316 = arith.mulf %315, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %317 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %318 = arith.addf %317, %316 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %318, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %319 = arith.mulf %315, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %320 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %321 = arith.addf %320, %319 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %321, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %322 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 5] {partition_indices = [4, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %323 = arith.mulf %322, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %324 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %325 = arith.addf %324, %323 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %325, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %326 = arith.mulf %322, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %327 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %328 = arith.addf %327, %326 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %328, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %329 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 5] {partition_indices = [5, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %330 = arith.mulf %329, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %331 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %332 = arith.addf %331, %330 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %332, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %333 = arith.mulf %329, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %334 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %335 = arith.addf %334, %333 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %335, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %336 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 5] {partition_indices = [6, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %337 = arith.mulf %336, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %338 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %339 = arith.addf %338, %337 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %339, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %340 = arith.mulf %336, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %341 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %342 = arith.addf %341, %340 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %342, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %343 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 5] {partition_indices = [7, 5], timing = #hls.t<40 -> 42, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %344 = arith.mulf %343, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %345 = affine.load %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %346 = arith.addf %345, %344 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %346, %arg1[%arg5 * 16 + 5] {partition_indices = [5], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %347 = arith.mulf %343, %297 {timing = #hls.t<42 -> 46, 4, 1>} : f32
      %348 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<44 -> 46, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %349 = arith.addf %348, %347 {timing = #hls.t<46 -> 51, 5, 1>} : f32
      affine.store %349, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<51 -> 52, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %350 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 6] {partition_indices = [0, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %351 = arith.mulf %350, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %352 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %353 = arith.addf %352, %351 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %353, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %354 = affine.load %arg3[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %355 = arith.mulf %350, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %356 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %357 = arith.addf %356, %355 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %357, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %358 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 6] {partition_indices = [1, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %359 = arith.mulf %358, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %360 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %361 = arith.addf %360, %359 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %361, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %362 = arith.mulf %358, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %363 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %364 = arith.addf %363, %362 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %364, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %365 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 6] {partition_indices = [2, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %366 = arith.mulf %365, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %367 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %368 = arith.addf %367, %366 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %368, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %369 = arith.mulf %365, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %370 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %371 = arith.addf %370, %369 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %371, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %372 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 6] {partition_indices = [3, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %373 = arith.mulf %372, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %374 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %375 = arith.addf %374, %373 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %375, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %376 = arith.mulf %372, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %377 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %378 = arith.addf %377, %376 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %378, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %379 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 6] {partition_indices = [4, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %380 = arith.mulf %379, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %381 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %382 = arith.addf %381, %380 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %382, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %383 = arith.mulf %379, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %384 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %385 = arith.addf %384, %383 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %385, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %386 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 6] {partition_indices = [5, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %387 = arith.mulf %386, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %388 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %389 = arith.addf %388, %387 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %389, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %390 = arith.mulf %386, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %391 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %392 = arith.addf %391, %390 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %392, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %393 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 6] {partition_indices = [6, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %394 = arith.mulf %393, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %395 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %396 = arith.addf %395, %394 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %396, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %397 = arith.mulf %393, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %398 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %399 = arith.addf %398, %397 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %399, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %400 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 6] {partition_indices = [7, 6], timing = #hls.t<48 -> 50, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %401 = arith.mulf %400, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %402 = affine.load %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %403 = arith.addf %402, %401 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %403, %arg1[%arg5 * 16 + 6] {partition_indices = [6], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %404 = arith.mulf %400, %354 {timing = #hls.t<50 -> 54, 4, 1>} : f32
      %405 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<52 -> 54, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %406 = arith.addf %405, %404 {timing = #hls.t<54 -> 59, 5, 1>} : f32
      affine.store %406, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<59 -> 60, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %407 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 7] {partition_indices = [0, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %408 = arith.mulf %407, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %409 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %410 = arith.addf %409, %408 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %410, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %411 = affine.load %arg3[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %412 = arith.mulf %407, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %413 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %414 = arith.addf %413, %412 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %414, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %415 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 7] {partition_indices = [1, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %416 = arith.mulf %415, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %417 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %418 = arith.addf %417, %416 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %418, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %419 = arith.mulf %415, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %420 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %421 = arith.addf %420, %419 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %421, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %422 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 7] {partition_indices = [2, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %423 = arith.mulf %422, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %424 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %425 = arith.addf %424, %423 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %425, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %426 = arith.mulf %422, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %427 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %428 = arith.addf %427, %426 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %428, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %429 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 7] {partition_indices = [3, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %430 = arith.mulf %429, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %431 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %432 = arith.addf %431, %430 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %432, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %433 = arith.mulf %429, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %434 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %435 = arith.addf %434, %433 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %435, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %436 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 7] {partition_indices = [4, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %437 = arith.mulf %436, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %438 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %439 = arith.addf %438, %437 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %439, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %440 = arith.mulf %436, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %441 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %442 = arith.addf %441, %440 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %442, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %443 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 7] {partition_indices = [5, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %444 = arith.mulf %443, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %445 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %446 = arith.addf %445, %444 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %446, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %447 = arith.mulf %443, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %448 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %449 = arith.addf %448, %447 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %449, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %450 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 7] {partition_indices = [6, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %451 = arith.mulf %450, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %452 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %453 = arith.addf %452, %451 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %453, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %454 = arith.mulf %450, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %455 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %456 = arith.addf %455, %454 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %456, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %457 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 7] {partition_indices = [7, 7], timing = #hls.t<56 -> 58, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %458 = arith.mulf %457, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %459 = affine.load %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %460 = arith.addf %459, %458 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %460, %arg1[%arg5 * 16 + 7] {partition_indices = [7], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %461 = arith.mulf %457, %411 {timing = #hls.t<58 -> 62, 4, 1>} : f32
      %462 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<60 -> 62, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %463 = arith.addf %462, %461 {timing = #hls.t<62 -> 67, 5, 1>} : f32
      affine.store %463, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<67 -> 68, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %464 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 8] {partition_indices = [0, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %465 = arith.mulf %464, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %466 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %467 = arith.addf %466, %465 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %467, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %468 = affine.load %arg3[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %469 = arith.mulf %464, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %470 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %471 = arith.addf %470, %469 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %471, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %472 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 8] {partition_indices = [1, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %473 = arith.mulf %472, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %474 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %475 = arith.addf %474, %473 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %475, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %476 = arith.mulf %472, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %477 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %478 = arith.addf %477, %476 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %478, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %479 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 8] {partition_indices = [2, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %480 = arith.mulf %479, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %481 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %482 = arith.addf %481, %480 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %482, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %483 = arith.mulf %479, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %484 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %485 = arith.addf %484, %483 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %485, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %486 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 8] {partition_indices = [3, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %487 = arith.mulf %486, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %488 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %489 = arith.addf %488, %487 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %489, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %490 = arith.mulf %486, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %491 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %492 = arith.addf %491, %490 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %492, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %493 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 8] {partition_indices = [4, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %494 = arith.mulf %493, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %495 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %496 = arith.addf %495, %494 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %496, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %497 = arith.mulf %493, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %498 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %499 = arith.addf %498, %497 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %499, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %500 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 8] {partition_indices = [5, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %501 = arith.mulf %500, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %502 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %503 = arith.addf %502, %501 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %503, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %504 = arith.mulf %500, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %505 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %506 = arith.addf %505, %504 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %506, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %507 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 8] {partition_indices = [6, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %508 = arith.mulf %507, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %509 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %510 = arith.addf %509, %508 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %510, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %511 = arith.mulf %507, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %512 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %513 = arith.addf %512, %511 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %513, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %514 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 8] {partition_indices = [7, 8], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %515 = arith.mulf %514, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %516 = affine.load %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %517 = arith.addf %516, %515 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %517, %arg1[%arg5 * 16 + 8] {partition_indices = [8], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %518 = arith.mulf %514, %468 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %519 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %520 = arith.addf %519, %518 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %520, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %521 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 9] {partition_indices = [0, 9], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %522 = arith.mulf %521, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %523 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %524 = arith.addf %523, %522 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %524, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %525 = affine.load %arg3[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %526 = arith.mulf %521, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %527 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %528 = arith.addf %527, %526 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %528, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %529 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 9] {partition_indices = [1, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %530 = arith.mulf %529, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %531 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %532 = arith.addf %531, %530 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %532, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %533 = arith.mulf %529, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %534 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %535 = arith.addf %534, %533 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %535, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %536 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 9] {partition_indices = [2, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %537 = arith.mulf %536, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %538 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %539 = arith.addf %538, %537 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %539, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %540 = arith.mulf %536, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %541 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %542 = arith.addf %541, %540 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %542, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %543 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 9] {partition_indices = [3, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %544 = arith.mulf %543, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %545 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %546 = arith.addf %545, %544 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %546, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %547 = arith.mulf %543, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %548 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %549 = arith.addf %548, %547 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %549, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %550 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 9] {partition_indices = [4, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %551 = arith.mulf %550, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %552 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %553 = arith.addf %552, %551 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %553, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %554 = arith.mulf %550, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %555 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %556 = arith.addf %555, %554 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %556, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %557 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 9] {partition_indices = [5, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %558 = arith.mulf %557, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %559 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %560 = arith.addf %559, %558 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %560, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %561 = arith.mulf %557, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %562 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %563 = arith.addf %562, %561 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %563, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %564 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 9] {partition_indices = [6, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %565 = arith.mulf %564, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %566 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %567 = arith.addf %566, %565 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %567, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %568 = arith.mulf %564, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %569 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %570 = arith.addf %569, %568 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %570, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %571 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 9] {partition_indices = [7, 9], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %572 = arith.mulf %571, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %573 = affine.load %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %574 = arith.addf %573, %572 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %574, %arg1[%arg5 * 16 + 9] {partition_indices = [9], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %575 = arith.mulf %571, %525 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %576 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %577 = arith.addf %576, %575 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %577, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %578 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 10] {partition_indices = [0, 10], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %579 = arith.mulf %578, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %580 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %581 = arith.addf %580, %579 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %581, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %582 = affine.load %arg3[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %583 = arith.mulf %578, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %584 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %585 = arith.addf %584, %583 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %585, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %586 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 10] {partition_indices = [1, 10], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %587 = arith.mulf %586, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %588 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %589 = arith.addf %588, %587 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %589, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %590 = arith.mulf %586, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %591 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %592 = arith.addf %591, %590 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %592, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %593 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 10] {partition_indices = [2, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %594 = arith.mulf %593, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %595 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %596 = arith.addf %595, %594 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %596, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %597 = arith.mulf %593, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %598 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %599 = arith.addf %598, %597 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %599, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %600 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 10] {partition_indices = [3, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %601 = arith.mulf %600, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %602 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %603 = arith.addf %602, %601 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %603, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %604 = arith.mulf %600, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %605 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %606 = arith.addf %605, %604 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %606, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %607 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 10] {partition_indices = [4, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %608 = arith.mulf %607, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %609 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %610 = arith.addf %609, %608 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %610, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %611 = arith.mulf %607, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %612 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %613 = arith.addf %612, %611 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %613, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %614 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 10] {partition_indices = [5, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %615 = arith.mulf %614, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %616 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %617 = arith.addf %616, %615 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %617, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %618 = arith.mulf %614, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %619 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %620 = arith.addf %619, %618 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %620, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %621 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 10] {partition_indices = [6, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %622 = arith.mulf %621, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %623 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %624 = arith.addf %623, %622 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %624, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %625 = arith.mulf %621, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %626 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %627 = arith.addf %626, %625 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %627, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %628 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 10] {partition_indices = [7, 10], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %629 = arith.mulf %628, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %630 = affine.load %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %631 = arith.addf %630, %629 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %631, %arg1[%arg5 * 16 + 10] {partition_indices = [10], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %632 = arith.mulf %628, %582 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %633 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %634 = arith.addf %633, %632 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %634, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %635 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 11] {partition_indices = [0, 11], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %636 = arith.mulf %635, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %637 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %638 = arith.addf %637, %636 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %638, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %639 = affine.load %arg3[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %640 = arith.mulf %635, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %641 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %642 = arith.addf %641, %640 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %642, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %643 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 11] {partition_indices = [1, 11], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %644 = arith.mulf %643, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %645 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %646 = arith.addf %645, %644 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %646, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %647 = arith.mulf %643, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %648 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %649 = arith.addf %648, %647 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %649, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %650 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 11] {partition_indices = [2, 11], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %651 = arith.mulf %650, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %652 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %653 = arith.addf %652, %651 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %653, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %654 = arith.mulf %650, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %655 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %656 = arith.addf %655, %654 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %656, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %657 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 11] {partition_indices = [3, 11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %658 = arith.mulf %657, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %659 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %660 = arith.addf %659, %658 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %660, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %661 = arith.mulf %657, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %662 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %663 = arith.addf %662, %661 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %663, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %664 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 11] {partition_indices = [4, 11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %665 = arith.mulf %664, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %666 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %667 = arith.addf %666, %665 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %667, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %668 = arith.mulf %664, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %669 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %670 = arith.addf %669, %668 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %670, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %671 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 11] {partition_indices = [5, 11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %672 = arith.mulf %671, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %673 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %674 = arith.addf %673, %672 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %674, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %675 = arith.mulf %671, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %676 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %677 = arith.addf %676, %675 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %677, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %678 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 11] {partition_indices = [6, 11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %679 = arith.mulf %678, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %680 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %681 = arith.addf %680, %679 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %681, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %682 = arith.mulf %678, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %683 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %684 = arith.addf %683, %682 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %684, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %685 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 11] {partition_indices = [7, 11], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %686 = arith.mulf %685, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %687 = affine.load %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %688 = arith.addf %687, %686 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %688, %arg1[%arg5 * 16 + 11] {partition_indices = [11], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %689 = arith.mulf %685, %639 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %690 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %691 = arith.addf %690, %689 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %691, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %692 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 12] {partition_indices = [0, 12], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %693 = arith.mulf %692, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %694 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %695 = arith.addf %694, %693 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %695, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %696 = affine.load %arg3[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %697 = arith.mulf %692, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %698 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %699 = arith.addf %698, %697 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %699, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %700 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 12] {partition_indices = [1, 12], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %701 = arith.mulf %700, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %702 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %703 = arith.addf %702, %701 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %703, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %704 = arith.mulf %700, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %705 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %706 = arith.addf %705, %704 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %706, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %707 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 12] {partition_indices = [2, 12], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %708 = arith.mulf %707, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %709 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %710 = arith.addf %709, %708 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %710, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %711 = arith.mulf %707, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %712 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %713 = arith.addf %712, %711 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %713, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %714 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 12] {partition_indices = [3, 12], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %715 = arith.mulf %714, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %716 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %717 = arith.addf %716, %715 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %717, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %718 = arith.mulf %714, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %719 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %720 = arith.addf %719, %718 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %720, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %721 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 12] {partition_indices = [4, 12], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %722 = arith.mulf %721, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %723 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %724 = arith.addf %723, %722 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %724, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %725 = arith.mulf %721, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %726 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %727 = arith.addf %726, %725 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %727, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %728 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 12] {partition_indices = [5, 12], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %729 = arith.mulf %728, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %730 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %731 = arith.addf %730, %729 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %731, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %732 = arith.mulf %728, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %733 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %734 = arith.addf %733, %732 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %734, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %735 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 12] {partition_indices = [6, 12], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %736 = arith.mulf %735, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %737 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %738 = arith.addf %737, %736 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %738, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %739 = arith.mulf %735, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %740 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %741 = arith.addf %740, %739 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %741, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %742 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 12] {partition_indices = [7, 12], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %743 = arith.mulf %742, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %744 = affine.load %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %745 = arith.addf %744, %743 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %745, %arg1[%arg5 * 16 + 12] {partition_indices = [12], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %746 = arith.mulf %742, %696 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %747 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %748 = arith.addf %747, %746 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %748, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %749 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 13] {partition_indices = [0, 13], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %750 = arith.mulf %749, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %751 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %752 = arith.addf %751, %750 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %752, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %753 = affine.load %arg3[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %754 = arith.mulf %749, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %755 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %756 = arith.addf %755, %754 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %756, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %757 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 13] {partition_indices = [1, 13], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %758 = arith.mulf %757, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %759 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %760 = arith.addf %759, %758 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %760, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %761 = arith.mulf %757, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %762 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %763 = arith.addf %762, %761 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %763, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %764 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 13] {partition_indices = [2, 13], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %765 = arith.mulf %764, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %766 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %767 = arith.addf %766, %765 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %767, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %768 = arith.mulf %764, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %769 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %770 = arith.addf %769, %768 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %770, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %771 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 13] {partition_indices = [3, 13], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %772 = arith.mulf %771, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %773 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %774 = arith.addf %773, %772 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %774, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %775 = arith.mulf %771, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %776 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %777 = arith.addf %776, %775 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %777, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %778 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 13] {partition_indices = [4, 13], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %779 = arith.mulf %778, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %780 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %781 = arith.addf %780, %779 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %781, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %782 = arith.mulf %778, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %783 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %784 = arith.addf %783, %782 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %784, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %785 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 13] {partition_indices = [5, 13], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %786 = arith.mulf %785, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %787 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %788 = arith.addf %787, %786 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %788, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %789 = arith.mulf %785, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %790 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %791 = arith.addf %790, %789 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %791, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %792 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 13] {partition_indices = [6, 13], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %793 = arith.mulf %792, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %794 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %795 = arith.addf %794, %793 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %795, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %796 = arith.mulf %792, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %797 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %798 = arith.addf %797, %796 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %798, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %799 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 13] {partition_indices = [7, 13], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %800 = arith.mulf %799, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %801 = affine.load %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %802 = arith.addf %801, %800 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %802, %arg1[%arg5 * 16 + 13] {partition_indices = [13], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %803 = arith.mulf %799, %753 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %804 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %805 = arith.addf %804, %803 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %805, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %806 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 14] {partition_indices = [0, 14], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %807 = arith.mulf %806, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %808 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %809 = arith.addf %808, %807 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %809, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %810 = affine.load %arg3[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<112 -> 114, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %811 = arith.mulf %806, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %812 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %813 = arith.addf %812, %811 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %813, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %814 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 14] {partition_indices = [1, 14], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %815 = arith.mulf %814, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %816 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %817 = arith.addf %816, %815 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %817, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %818 = arith.mulf %814, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %819 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %820 = arith.addf %819, %818 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %820, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %821 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 14] {partition_indices = [2, 14], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %822 = arith.mulf %821, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %823 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %824 = arith.addf %823, %822 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %824, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %825 = arith.mulf %821, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %826 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %827 = arith.addf %826, %825 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %827, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %828 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 14] {partition_indices = [3, 14], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %829 = arith.mulf %828, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %830 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %831 = arith.addf %830, %829 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %831, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %832 = arith.mulf %828, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %833 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %834 = arith.addf %833, %832 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %834, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %835 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 14] {partition_indices = [4, 14], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %836 = arith.mulf %835, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %837 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %838 = arith.addf %837, %836 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %838, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %839 = arith.mulf %835, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %840 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %841 = arith.addf %840, %839 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %841, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %842 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 14] {partition_indices = [5, 14], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %843 = arith.mulf %842, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %844 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %845 = arith.addf %844, %843 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %845, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %846 = arith.mulf %842, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %847 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %848 = arith.addf %847, %846 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %848, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %849 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 14] {partition_indices = [6, 14], timing = #hls.t<112 -> 114, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %850 = arith.mulf %849, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %851 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %852 = arith.addf %851, %850 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %852, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %853 = arith.mulf %849, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %854 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %855 = arith.addf %854, %853 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %855, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %856 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 14] {partition_indices = [7, 14], timing = #hls.t<112 -> 114, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %857 = arith.mulf %856, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %858 = affine.load %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %859 = arith.addf %858, %857 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %859, %arg1[%arg5 * 16 + 14] {partition_indices = [14], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %860 = arith.mulf %856, %810 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %861 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %862 = arith.addf %861, %860 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %862, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %863 = affine.load %arg0[%arg6 * 8, %arg5 * 16 + 15] {partition_indices = [0, 15], timing = #hls.t<64 -> 66, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %864 = arith.mulf %863, %1 {timing = #hls.t<66 -> 70, 4, 1>} : f32
      %865 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<68 -> 70, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %866 = arith.addf %865, %864 {timing = #hls.t<70 -> 75, 5, 1>} : f32
      affine.store %866, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<75 -> 76, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %867 = affine.load %arg3[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<120 -> 122, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %868 = arith.mulf %863, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %869 = affine.load %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %870 = arith.addf %869, %868 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %870, %arg2[%arg6 * 8] {partition_indices = [0], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %871 = affine.load %arg0[%arg6 * 8 + 1, %arg5 * 16 + 15] {partition_indices = [1, 15], timing = #hls.t<72 -> 74, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %872 = arith.mulf %871, %10 {timing = #hls.t<74 -> 78, 4, 1>} : f32
      %873 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<76 -> 78, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %874 = arith.addf %873, %872 {timing = #hls.t<78 -> 83, 5, 1>} : f32
      affine.store %874, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<83 -> 84, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %875 = arith.mulf %871, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %876 = affine.load %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %877 = arith.addf %876, %875 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %877, %arg2[%arg6 * 8 + 1] {partition_indices = [1], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %878 = affine.load %arg0[%arg6 * 8 + 2, %arg5 * 16 + 15] {partition_indices = [2, 15], timing = #hls.t<80 -> 82, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %879 = arith.mulf %878, %18 {timing = #hls.t<82 -> 86, 4, 1>} : f32
      %880 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<84 -> 86, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %881 = arith.addf %880, %879 {timing = #hls.t<86 -> 91, 5, 1>} : f32
      affine.store %881, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<91 -> 92, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %882 = arith.mulf %878, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %883 = affine.load %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %884 = arith.addf %883, %882 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %884, %arg2[%arg6 * 8 + 2] {partition_indices = [2], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %885 = affine.load %arg0[%arg6 * 8 + 3, %arg5 * 16 + 15] {partition_indices = [3, 15], timing = #hls.t<88 -> 90, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %886 = arith.mulf %885, %26 {timing = #hls.t<90 -> 94, 4, 1>} : f32
      %887 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<92 -> 94, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %888 = arith.addf %887, %886 {timing = #hls.t<94 -> 99, 5, 1>} : f32
      affine.store %888, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<99 -> 100, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %889 = arith.mulf %885, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %890 = affine.load %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %891 = arith.addf %890, %889 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %891, %arg2[%arg6 * 8 + 3] {partition_indices = [3], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %892 = affine.load %arg0[%arg6 * 8 + 4, %arg5 * 16 + 15] {partition_indices = [4, 15], timing = #hls.t<96 -> 98, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %893 = arith.mulf %892, %34 {timing = #hls.t<98 -> 102, 4, 1>} : f32
      %894 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<100 -> 102, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %895 = arith.addf %894, %893 {timing = #hls.t<102 -> 107, 5, 1>} : f32
      affine.store %895, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<107 -> 108, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %896 = arith.mulf %892, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %897 = affine.load %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %898 = arith.addf %897, %896 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %898, %arg2[%arg6 * 8 + 4] {partition_indices = [4], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %899 = affine.load %arg0[%arg6 * 8 + 5, %arg5 * 16 + 15] {partition_indices = [5, 15], timing = #hls.t<104 -> 106, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %900 = arith.mulf %899, %42 {timing = #hls.t<106 -> 110, 4, 1>} : f32
      %901 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<108 -> 110, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %902 = arith.addf %901, %900 {timing = #hls.t<110 -> 115, 5, 1>} : f32
      affine.store %902, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<115 -> 116, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %903 = arith.mulf %899, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %904 = affine.load %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %905 = arith.addf %904, %903 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %905, %arg2[%arg6 * 8 + 5] {partition_indices = [5], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %906 = affine.load %arg0[%arg6 * 8 + 6, %arg5 * 16 + 15] {partition_indices = [6, 15], timing = #hls.t<112 -> 114, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %907 = arith.mulf %906, %50 {timing = #hls.t<114 -> 118, 4, 1>} : f32
      %908 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<116 -> 118, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %909 = arith.addf %908, %907 {timing = #hls.t<118 -> 123, 5, 1>} : f32
      affine.store %909, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<123 -> 124, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %910 = arith.mulf %906, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %911 = affine.load %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %912 = arith.addf %911, %910 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %912, %arg2[%arg6 * 8 + 6] {partition_indices = [6], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %913 = affine.load %arg0[%arg6 * 8 + 7, %arg5 * 16 + 15] {partition_indices = [7, 15], timing = #hls.t<120 -> 122, 2, 1>} : memref<4096x4096xf32, affine_map<(d0, d1) -> (d0 mod 8, d1 mod 16, d0 floordiv 8, d1 floordiv 16)>>
      %914 = arith.mulf %913, %58 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %915 = affine.load %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %916 = arith.addf %915, %914 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %916, %arg1[%arg5 * 16 + 15] {partition_indices = [15], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 16, d0 floordiv 16)>>
      %917 = arith.mulf %913, %867 {timing = #hls.t<122 -> 126, 4, 1>} : f32
      %918 = affine.load %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<124 -> 126, 2, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
      %919 = arith.addf %918, %917 {timing = #hls.t<126 -> 131, 5, 1>} : f32
      affine.store %919, %arg2[%arg6 * 8 + 7] {partition_indices = [7], timing = #hls.t<131 -> 132, 1, 1>} : memref<4096xf32, affine_map<(d0) -> (d0 mod 8, d0 floordiv 8)>>
    } {loop_directive = #hls.ld<pipeline=true, targetII=64, dataflow=false, flatten=false>, loop_info = #hls.l<flattenTripCount=512, iterLatency=132, minII=64>, timing = #hls.t<0 -> 32838, 32838, 32838>}
  } {loop_directive = #hls.ld<pipeline=false, targetII=1, dataflow=false, flatten=true>, loop_info = #hls.l<flattenTripCount=131072, iterLatency=132, minII=64>, timing = #hls.t<0 -> 8388678, 8388678, 8388678>}
  return {timing = #hls.t<8388678 -> 8388678, 0, 0>}
}
