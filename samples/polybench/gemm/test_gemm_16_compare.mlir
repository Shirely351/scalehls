module attributes {dlti.dl_spec = #dlti.dl_spec<#dlti.dl_entry<"dlti.endianness", "little">, #dlti.dl_entry<i64, dense<64> : vector<2xi32>>, #dlti.dl_entry<f80, dense<128> : vector<2xi32>>, #dlti.dl_entry<i1, dense<8> : vector<2xi32>>, #dlti.dl_entry<i8, dense<8> : vector<2xi32>>, #dlti.dl_entry<i16, dense<16> : vector<2xi32>>, #dlti.dl_entry<i32, dense<32> : vector<2xi32>>, #dlti.dl_entry<f16, dense<16> : vector<2xi32>>, #dlti.dl_entry<f64, dense<64> : vector<2xi32>>, #dlti.dl_entry<f128, dense<128> : vector<2xi32>>>, llvm.data_layout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128", llvm.target_triple = "x86_64-unknown-linux-gnu"} {
  func @test_gemm(%arg0: f32, %arg1: f32, %arg2: memref<32x32xf32>, %arg3: memref<32x32xf32>, %arg4: memref<32x32xf32>) attributes {llvm.linkage = #llvm.linkage<external>} {
    affine.for %arg5 = 0 to 32 {
      affine.for %arg6 = 0 to 32 {
        %0 = affine.load %arg4[%arg5, %arg6] : memref<32x32xf32>
        %1 = arith.mulf %0, %arg1 : f32
        affine.store %1, %arg4[%arg5, %arg6] : memref<32x32xf32>
      } 
    } 
    affine.for %arg5 = 0 to 4 {
      affine.for %arg6 = 0 to 32 {
        affine.for %arg7 = 0 to 32 {
          %0 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %1 = affine.load %arg2[%arg6, %arg5 * 8] : memref<32x32xf32>
          %2 = affine.load %arg3[%arg5 * 8, %arg7] : memref<32x32xf32>
          %3 = arith.mulf %1, %2 : f32
          %4 = arith.mulf %arg0, %3 : f32
          %5 = arith.addf %0, %4 : f32
          affine.store %5, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %6 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %7 = affine.load %arg2[%arg6, %arg5 * 8 + 1] : memref<32x32xf32>
          %8 = affine.load %arg3[%arg5 * 8 + 1, %arg7] : memref<32x32xf32>
          %9 = arith.mulf %7, %8 : f32
          %10 = arith.mulf %arg0, %9 : f32
          %11 = arith.addf %6, %10 : f32
          affine.store %11, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %12 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %13 = affine.load %arg2[%arg6, %arg5 * 8 + 2] : memref<32x32xf32>
          %14 = affine.load %arg3[%arg5 * 8 + 2, %arg7] : memref<32x32xf32>
          %15 = arith.mulf %13, %14 : f32
          %16 = arith.mulf %arg0, %15 : f32
          %17 = arith.addf %12, %16 : f32
          affine.store %17, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %18 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %19 = affine.load %arg2[%arg6, %arg5 * 8 + 3] : memref<32x32xf32>
          %20 = affine.load %arg3[%arg5 * 8 + 3, %arg7] : memref<32x32xf32>
          %21 = arith.mulf %19, %20 : f32
          %22 = arith.mulf %arg0, %21 : f32
          %23 = arith.addf %18, %22 : f32
          affine.store %23, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %24 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %25 = affine.load %arg2[%arg6, %arg5 * 8 + 4] : memref<32x32xf32>
          %26 = affine.load %arg3[%arg5 * 8 + 4, %arg7] : memref<32x32xf32>
          %27 = arith.mulf %25, %26 : f32
          %28 = arith.mulf %arg0, %27 : f32
          %29 = arith.addf %24, %28 : f32
          affine.store %29, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %30 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %31 = affine.load %arg2[%arg6, %arg5 * 8 + 5] : memref<32x32xf32>
          %32 = affine.load %arg3[%arg5 * 8 + 5, %arg7] : memref<32x32xf32>
          %33 = arith.mulf %31, %32 : f32
          %34 = arith.mulf %arg0, %33 : f32
          %35 = arith.addf %30, %34 : f32
          affine.store %35, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %36 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %37 = affine.load %arg2[%arg6, %arg5 * 8 + 6] : memref<32x32xf32>
          %38 = affine.load %arg3[%arg5 * 8 + 6, %arg7] : memref<32x32xf32>
          %39 = arith.mulf %37, %38 : f32
          %40 = arith.mulf %arg0, %39 : f32
          %41 = arith.addf %36, %40 : f32
          affine.store %41, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %42 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %43 = affine.load %arg2[%arg6, %arg5 * 8 + 7]: memref<32x32xf32>
          %44 = affine.load %arg3[%arg5 * 8 + 7, %arg7]: memref<32x32xf32>
          %45 = arith.mulf %43, %44 : f32
          %46 = arith.mulf %arg0, %45 : f32
          %47 = arith.addf %42, %46 : f32
          affine.store %47, %arg4[%arg6, %arg7] : memref<32x32xf32>
        } 
      } 
    } 
    return
  }
}