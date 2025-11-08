module attributes {dlti.dl_spec = #dlti.dl_spec<#dlti.dl_entry<"dlti.endianness", "little">, #dlti.dl_entry<i64, dense<64> : vector<2xi32>>, #dlti.dl_entry<f80, dense<128> : vector<2xi32>>, #dlti.dl_entry<i1, dense<8> : vector<2xi32>>, #dlti.dl_entry<i8, dense<8> : vector<2xi32>>, #dlti.dl_entry<i16, dense<16> : vector<2xi32>>, #dlti.dl_entry<i32, dense<32> : vector<2xi32>>, #dlti.dl_entry<f16, dense<16> : vector<2xi32>>, #dlti.dl_entry<f64, dense<64> : vector<2xi32>>, #dlti.dl_entry<f128, dense<128> : vector<2xi32>>>, llvm.data_layout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128", llvm.target_triple = "x86_64-unknown-linux-gnu"} {
  func @test_gemm(%arg0: f32, %arg1: f32, %arg2: memref<32x32xf32>, %arg3: memref<32x32xf32>, %arg4: memref<32x32xf32>) attributes {llvm.linkage = #llvm.linkage<external>} {
    affine.for %arg5 = 0 to 32 {
      affine.for %arg6 = 0 to 32 {
        %0 = affine.load %arg4[%arg5, %arg6] : memref<32x32xf32>
        %1 = arith.mulf %0, %arg1 : f32
        affine.store %1, %arg4[%arg5, %arg6] : memref<32x32xf32>
      } 
    } 
    affine.for %arg5 = 0 to 8 {
      affine.for %arg6 = 0 to 32 {
        affine.for %arg7 = 0 to 32 {
          %0 = affine.load %arg4[%arg6, %arg7]  : memref<32x32xf32>
          %1 = affine.load %arg2[%arg6, %arg5 * 4]  : memref<32x32xf32>
          %2 = affine.load %arg3[%arg5 * 4, %arg7]  : memref<32x32xf32>
          %3 = arith.mulf %1, %2 : f32
          %4 = arith.mulf %arg0, %3 : f32
          %5 = arith.addf %0, %4 : f32
          affine.store %5, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %6 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %7 = affine.load %arg2[%arg6, %arg5 * 4 + 1]  : memref<32x32xf32>
          %8 = affine.load %arg3[%arg5 * 4 + 1, %arg7]  : memref<32x32xf32>
          %9 = arith.mulf %7, %8 : f32
          %10 = arith.mulf %arg0, %9 : f32
          %11 = arith.addf %6, %10 : f32
          affine.store %11, %arg4[%arg6, %arg7]  : memref<32x32xf32>
          %12 = affine.load %arg4[%arg6, %arg7]  : memref<32x32xf32>
          %13 = affine.load %arg2[%arg6, %arg5 * 4 + 2]  : memref<32x32xf32>
          %14 = affine.load %arg3[%arg5 * 4 + 2, %arg7]  : memref<32x32xf32>
          %15 = arith.mulf %13, %14 : f32
          %16 = arith.mulf %arg0, %15 : f32
          %17 = arith.addf %12, %16 : f32
          affine.store %17, %arg4[%arg6, %arg7] : memref<32x32xf32>
          %18 = affine.load %arg4[%arg6, %arg7] : memref<32x32xf32>
          %19 = affine.load %arg2[%arg6, %arg5 * 4 + 3]  : memref<32x32xf32>
          %20 = affine.load %arg3[%arg5 * 4 + 3, %arg7]  : memref<32x32xf32>
          %21 = arith.mulf %19, %20 : f32
          %22 = arith.mulf %arg0, %21 : f32
          %23 = arith.addf %18, %22 : f32
          affine.store %23, %arg4[%arg6, %arg7]  : memref<32x32xf32>
        } 
      } 
    } 
    return
  }
}