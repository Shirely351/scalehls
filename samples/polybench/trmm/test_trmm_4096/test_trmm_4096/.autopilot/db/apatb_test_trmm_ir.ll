; ModuleID = '/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm/test_trmm_4096/test_trmm_4096/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

; Function Attrs: inaccessiblememonly nounwind
declare void @llvm.sideeffect() #0

; Function Attrs: noinline
define void @apatb_test_trmm_ir(float %v0, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v1, [4096 x float]* noalias nonnull "fpga.decayed.dim.hint"="4096" %v2) local_unnamed_addr #1 {
entry:
  %malloccall_0_0 = call i8* @malloc(i64 8388608)
  %malloccall_0_1 = call i8* @malloc(i64 8388608)
  %malloccall_0_2 = call i8* @malloc(i64 8388608)
  %malloccall_0_3 = call i8* @malloc(i64 8388608)
  %malloccall_1_0 = call i8* @malloc(i64 8388608)
  %malloccall_1_1 = call i8* @malloc(i64 8388608)
  %malloccall_1_2 = call i8* @malloc(i64 8388608)
  %malloccall_1_3 = call i8* @malloc(i64 8388608)
  %v1_copy_0_0 = bitcast i8* %malloccall_0_0 to [2048 x [1024 x float]]*
  %v1_copy_0_1 = bitcast i8* %malloccall_0_1 to [2048 x [1024 x float]]*
  %v1_copy_0_2 = bitcast i8* %malloccall_0_2 to [2048 x [1024 x float]]*
  %v1_copy_0_3 = bitcast i8* %malloccall_0_3 to [2048 x [1024 x float]]*
  %v1_copy_1_0 = bitcast i8* %malloccall_1_0 to [2048 x [1024 x float]]*
  %v1_copy_1_1 = bitcast i8* %malloccall_1_1 to [2048 x [1024 x float]]*
  %v1_copy_1_2 = bitcast i8* %malloccall_1_2 to [2048 x [1024 x float]]*
  %v1_copy_1_3 = bitcast i8* %malloccall_1_3 to [2048 x [1024 x float]]*
  %malloccall1_0_0 = call i8* @malloc(i64 2097152)
  %malloccall1_0_1 = call i8* @malloc(i64 2097152)
  %malloccall1_0_2 = call i8* @malloc(i64 2097152)
  %malloccall1_0_3 = call i8* @malloc(i64 2097152)
  %malloccall1_0_4 = call i8* @malloc(i64 2097152)
  %malloccall1_0_5 = call i8* @malloc(i64 2097152)
  %malloccall1_0_6 = call i8* @malloc(i64 2097152)
  %malloccall1_0_7 = call i8* @malloc(i64 2097152)
  %malloccall1_0_8 = call i8* @malloc(i64 2097152)
  %malloccall1_0_9 = call i8* @malloc(i64 2097152)
  %malloccall1_0_10 = call i8* @malloc(i64 2097152)
  %malloccall1_0_11 = call i8* @malloc(i64 2097152)
  %malloccall1_0_12 = call i8* @malloc(i64 2097152)
  %malloccall1_0_13 = call i8* @malloc(i64 2097152)
  %malloccall1_0_14 = call i8* @malloc(i64 2097152)
  %malloccall1_0_15 = call i8* @malloc(i64 2097152)
  %malloccall1_1_0 = call i8* @malloc(i64 2097152)
  %malloccall1_1_1 = call i8* @malloc(i64 2097152)
  %malloccall1_1_2 = call i8* @malloc(i64 2097152)
  %malloccall1_1_3 = call i8* @malloc(i64 2097152)
  %malloccall1_1_4 = call i8* @malloc(i64 2097152)
  %malloccall1_1_5 = call i8* @malloc(i64 2097152)
  %malloccall1_1_6 = call i8* @malloc(i64 2097152)
  %malloccall1_1_7 = call i8* @malloc(i64 2097152)
  %malloccall1_1_8 = call i8* @malloc(i64 2097152)
  %malloccall1_1_9 = call i8* @malloc(i64 2097152)
  %malloccall1_1_10 = call i8* @malloc(i64 2097152)
  %malloccall1_1_11 = call i8* @malloc(i64 2097152)
  %malloccall1_1_12 = call i8* @malloc(i64 2097152)
  %malloccall1_1_13 = call i8* @malloc(i64 2097152)
  %malloccall1_1_14 = call i8* @malloc(i64 2097152)
  %malloccall1_1_15 = call i8* @malloc(i64 2097152)
  %v2_copy_0_0 = bitcast i8* %malloccall1_0_0 to [2048 x [256 x float]]*
  %v2_copy_0_1 = bitcast i8* %malloccall1_0_1 to [2048 x [256 x float]]*
  %v2_copy_0_2 = bitcast i8* %malloccall1_0_2 to [2048 x [256 x float]]*
  %v2_copy_0_3 = bitcast i8* %malloccall1_0_3 to [2048 x [256 x float]]*
  %v2_copy_0_4 = bitcast i8* %malloccall1_0_4 to [2048 x [256 x float]]*
  %v2_copy_0_5 = bitcast i8* %malloccall1_0_5 to [2048 x [256 x float]]*
  %v2_copy_0_6 = bitcast i8* %malloccall1_0_6 to [2048 x [256 x float]]*
  %v2_copy_0_7 = bitcast i8* %malloccall1_0_7 to [2048 x [256 x float]]*
  %v2_copy_0_8 = bitcast i8* %malloccall1_0_8 to [2048 x [256 x float]]*
  %v2_copy_0_9 = bitcast i8* %malloccall1_0_9 to [2048 x [256 x float]]*
  %v2_copy_0_10 = bitcast i8* %malloccall1_0_10 to [2048 x [256 x float]]*
  %v2_copy_0_11 = bitcast i8* %malloccall1_0_11 to [2048 x [256 x float]]*
  %v2_copy_0_12 = bitcast i8* %malloccall1_0_12 to [2048 x [256 x float]]*
  %v2_copy_0_13 = bitcast i8* %malloccall1_0_13 to [2048 x [256 x float]]*
  %v2_copy_0_14 = bitcast i8* %malloccall1_0_14 to [2048 x [256 x float]]*
  %v2_copy_0_15 = bitcast i8* %malloccall1_0_15 to [2048 x [256 x float]]*
  %v2_copy_1_0 = bitcast i8* %malloccall1_1_0 to [2048 x [256 x float]]*
  %v2_copy_1_1 = bitcast i8* %malloccall1_1_1 to [2048 x [256 x float]]*
  %v2_copy_1_2 = bitcast i8* %malloccall1_1_2 to [2048 x [256 x float]]*
  %v2_copy_1_3 = bitcast i8* %malloccall1_1_3 to [2048 x [256 x float]]*
  %v2_copy_1_4 = bitcast i8* %malloccall1_1_4 to [2048 x [256 x float]]*
  %v2_copy_1_5 = bitcast i8* %malloccall1_1_5 to [2048 x [256 x float]]*
  %v2_copy_1_6 = bitcast i8* %malloccall1_1_6 to [2048 x [256 x float]]*
  %v2_copy_1_7 = bitcast i8* %malloccall1_1_7 to [2048 x [256 x float]]*
  %v2_copy_1_8 = bitcast i8* %malloccall1_1_8 to [2048 x [256 x float]]*
  %v2_copy_1_9 = bitcast i8* %malloccall1_1_9 to [2048 x [256 x float]]*
  %v2_copy_1_10 = bitcast i8* %malloccall1_1_10 to [2048 x [256 x float]]*
  %v2_copy_1_11 = bitcast i8* %malloccall1_1_11 to [2048 x [256 x float]]*
  %v2_copy_1_12 = bitcast i8* %malloccall1_1_12 to [2048 x [256 x float]]*
  %v2_copy_1_13 = bitcast i8* %malloccall1_1_13 to [2048 x [256 x float]]*
  %v2_copy_1_14 = bitcast i8* %malloccall1_1_14 to [2048 x [256 x float]]*
  %v2_copy_1_15 = bitcast i8* %malloccall1_1_15 to [2048 x [256 x float]]*
  %0 = bitcast [4096 x float]* %v1 to [4096 x [4096 x float]]*
  %1 = bitcast [4096 x float]* %v2 to [4096 x [4096 x float]]*
  call void @copy_in([4096 x [4096 x float]]* nonnull %0, [2048 x [1024 x float]]* %v1_copy_0_0, [2048 x [1024 x float]]* %v1_copy_0_1, [2048 x [1024 x float]]* %v1_copy_0_2, [2048 x [1024 x float]]* %v1_copy_0_3, [2048 x [1024 x float]]* %v1_copy_1_0, [2048 x [1024 x float]]* %v1_copy_1_1, [2048 x [1024 x float]]* %v1_copy_1_2, [2048 x [1024 x float]]* %v1_copy_1_3, [4096 x [4096 x float]]* nonnull %1, [2048 x [256 x float]]* %v2_copy_0_0, [2048 x [256 x float]]* %v2_copy_0_1, [2048 x [256 x float]]* %v2_copy_0_2, [2048 x [256 x float]]* %v2_copy_0_3, [2048 x [256 x float]]* %v2_copy_0_4, [2048 x [256 x float]]* %v2_copy_0_5, [2048 x [256 x float]]* %v2_copy_0_6, [2048 x [256 x float]]* %v2_copy_0_7, [2048 x [256 x float]]* %v2_copy_0_8, [2048 x [256 x float]]* %v2_copy_0_9, [2048 x [256 x float]]* %v2_copy_0_10, [2048 x [256 x float]]* %v2_copy_0_11, [2048 x [256 x float]]* %v2_copy_0_12, [2048 x [256 x float]]* %v2_copy_0_13, [2048 x [256 x float]]* %v2_copy_0_14, [2048 x [256 x float]]* %v2_copy_0_15, [2048 x [256 x float]]* %v2_copy_1_0, [2048 x [256 x float]]* %v2_copy_1_1, [2048 x [256 x float]]* %v2_copy_1_2, [2048 x [256 x float]]* %v2_copy_1_3, [2048 x [256 x float]]* %v2_copy_1_4, [2048 x [256 x float]]* %v2_copy_1_5, [2048 x [256 x float]]* %v2_copy_1_6, [2048 x [256 x float]]* %v2_copy_1_7, [2048 x [256 x float]]* %v2_copy_1_8, [2048 x [256 x float]]* %v2_copy_1_9, [2048 x [256 x float]]* %v2_copy_1_10, [2048 x [256 x float]]* %v2_copy_1_11, [2048 x [256 x float]]* %v2_copy_1_12, [2048 x [256 x float]]* %v2_copy_1_13, [2048 x [256 x float]]* %v2_copy_1_14, [2048 x [256 x float]]* %v2_copy_1_15)
  %_0_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_0_0, i32 0, i32 0
  %_0_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_0_1, i32 0, i32 0
  %_0_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_0_2, i32 0, i32 0
  %_0_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_0_3, i32 0, i32 0
  %_1_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_1_0, i32 0, i32 0
  %_1_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_1_1, i32 0, i32 0
  %_1_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_1_2, i32 0, i32 0
  %_1_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %v1_copy_1_3, i32 0, i32 0
  %_0_02 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_0, i32 0, i32 0
  %_0_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_1, i32 0, i32 0
  %_0_24 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_2, i32 0, i32 0
  %_0_35 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_3, i32 0, i32 0
  %_0_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_4, i32 0, i32 0
  %_0_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_5, i32 0, i32 0
  %_0_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_6, i32 0, i32 0
  %_0_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_7, i32 0, i32 0
  %_0_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_8, i32 0, i32 0
  %_0_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_9, i32 0, i32 0
  %_0_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_10, i32 0, i32 0
  %_0_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_11, i32 0, i32 0
  %_0_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_12, i32 0, i32 0
  %_0_136 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_13, i32 0, i32 0
  %_0_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_14, i32 0, i32 0
  %_0_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_0_15, i32 0, i32 0
  %_1_07 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_0, i32 0, i32 0
  %_1_18 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_1, i32 0, i32 0
  %_1_29 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_2, i32 0, i32 0
  %_1_310 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_3, i32 0, i32 0
  %_1_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_4, i32 0, i32 0
  %_1_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_5, i32 0, i32 0
  %_1_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_6, i32 0, i32 0
  %_1_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_7, i32 0, i32 0
  %_1_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_8, i32 0, i32 0
  %_1_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_9, i32 0, i32 0
  %_1_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_10, i32 0, i32 0
  %_1_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_11, i32 0, i32 0
  %_1_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_12, i32 0, i32 0
  %_1_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_13, i32 0, i32 0
  %_1_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_14, i32 0, i32 0
  %_1_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %v2_copy_1_15, i32 0, i32 0
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !58
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_0_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([1024 x float]* %_1_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !731
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_02, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_13, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_24, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_35, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_4, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_5, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_6, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_7, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_8, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_9, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_10, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_11, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_12, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_136, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_14, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_15, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_07, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_18, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_29, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_310, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_4, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_5, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_6, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_7, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_8, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_9, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_10, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_11, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_12, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_13, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_14, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_15, i32 998, i32 1, i32 0, i1 false) ], !dbg !732
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_02, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_13, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_24, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_35, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_4, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_5, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_6, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_7, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_8, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_9, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_10, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_11, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_12, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_136, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_14, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_0_15, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_07, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_18, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_29, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_310, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_4, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_5, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_6, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_7, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_8, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_9, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_10, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_11, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_12, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_13, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_14, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @llvm.sideeffect() #7 [ "xlx_array_partition"([256 x float]* %_1_15, i32 998, i32 1, i32 0, i1 false) ], !dbg !733
  call void @apatb_test_trmm_hw(float %v0, [2048 x [1024 x float]]* %v1_copy_0_0, [2048 x [1024 x float]]* %v1_copy_0_1, [2048 x [1024 x float]]* %v1_copy_0_2, [2048 x [1024 x float]]* %v1_copy_0_3, [2048 x [1024 x float]]* %v1_copy_1_0, [2048 x [1024 x float]]* %v1_copy_1_1, [2048 x [1024 x float]]* %v1_copy_1_2, [2048 x [1024 x float]]* %v1_copy_1_3, [2048 x [256 x float]]* %v2_copy_0_0, [2048 x [256 x float]]* %v2_copy_0_1, [2048 x [256 x float]]* %v2_copy_0_2, [2048 x [256 x float]]* %v2_copy_0_3, [2048 x [256 x float]]* %v2_copy_0_4, [2048 x [256 x float]]* %v2_copy_0_5, [2048 x [256 x float]]* %v2_copy_0_6, [2048 x [256 x float]]* %v2_copy_0_7, [2048 x [256 x float]]* %v2_copy_0_8, [2048 x [256 x float]]* %v2_copy_0_9, [2048 x [256 x float]]* %v2_copy_0_10, [2048 x [256 x float]]* %v2_copy_0_11, [2048 x [256 x float]]* %v2_copy_0_12, [2048 x [256 x float]]* %v2_copy_0_13, [2048 x [256 x float]]* %v2_copy_0_14, [2048 x [256 x float]]* %v2_copy_0_15, [2048 x [256 x float]]* %v2_copy_1_0, [2048 x [256 x float]]* %v2_copy_1_1, [2048 x [256 x float]]* %v2_copy_1_2, [2048 x [256 x float]]* %v2_copy_1_3, [2048 x [256 x float]]* %v2_copy_1_4, [2048 x [256 x float]]* %v2_copy_1_5, [2048 x [256 x float]]* %v2_copy_1_6, [2048 x [256 x float]]* %v2_copy_1_7, [2048 x [256 x float]]* %v2_copy_1_8, [2048 x [256 x float]]* %v2_copy_1_9, [2048 x [256 x float]]* %v2_copy_1_10, [2048 x [256 x float]]* %v2_copy_1_11, [2048 x [256 x float]]* %v2_copy_1_12, [2048 x [256 x float]]* %v2_copy_1_13, [2048 x [256 x float]]* %v2_copy_1_14, [2048 x [256 x float]]* %v2_copy_1_15)
  call void @copy_back([4096 x [4096 x float]]* %0, [2048 x [1024 x float]]* %v1_copy_0_0, [2048 x [1024 x float]]* %v1_copy_0_1, [2048 x [1024 x float]]* %v1_copy_0_2, [2048 x [1024 x float]]* %v1_copy_0_3, [2048 x [1024 x float]]* %v1_copy_1_0, [2048 x [1024 x float]]* %v1_copy_1_1, [2048 x [1024 x float]]* %v1_copy_1_2, [2048 x [1024 x float]]* %v1_copy_1_3, [4096 x [4096 x float]]* %1, [2048 x [256 x float]]* %v2_copy_0_0, [2048 x [256 x float]]* %v2_copy_0_1, [2048 x [256 x float]]* %v2_copy_0_2, [2048 x [256 x float]]* %v2_copy_0_3, [2048 x [256 x float]]* %v2_copy_0_4, [2048 x [256 x float]]* %v2_copy_0_5, [2048 x [256 x float]]* %v2_copy_0_6, [2048 x [256 x float]]* %v2_copy_0_7, [2048 x [256 x float]]* %v2_copy_0_8, [2048 x [256 x float]]* %v2_copy_0_9, [2048 x [256 x float]]* %v2_copy_0_10, [2048 x [256 x float]]* %v2_copy_0_11, [2048 x [256 x float]]* %v2_copy_0_12, [2048 x [256 x float]]* %v2_copy_0_13, [2048 x [256 x float]]* %v2_copy_0_14, [2048 x [256 x float]]* %v2_copy_0_15, [2048 x [256 x float]]* %v2_copy_1_0, [2048 x [256 x float]]* %v2_copy_1_1, [2048 x [256 x float]]* %v2_copy_1_2, [2048 x [256 x float]]* %v2_copy_1_3, [2048 x [256 x float]]* %v2_copy_1_4, [2048 x [256 x float]]* %v2_copy_1_5, [2048 x [256 x float]]* %v2_copy_1_6, [2048 x [256 x float]]* %v2_copy_1_7, [2048 x [256 x float]]* %v2_copy_1_8, [2048 x [256 x float]]* %v2_copy_1_9, [2048 x [256 x float]]* %v2_copy_1_10, [2048 x [256 x float]]* %v2_copy_1_11, [2048 x [256 x float]]* %v2_copy_1_12, [2048 x [256 x float]]* %v2_copy_1_13, [2048 x [256 x float]]* %v2_copy_1_14, [2048 x [256 x float]]* %v2_copy_1_15)
  call void @free(i8* %malloccall_0_0)
  call void @free(i8* %malloccall_0_1)
  call void @free(i8* %malloccall_0_2)
  call void @free(i8* %malloccall_0_3)
  call void @free(i8* %malloccall_1_0)
  call void @free(i8* %malloccall_1_1)
  call void @free(i8* %malloccall_1_2)
  call void @free(i8* %malloccall_1_3)
  call void @free(i8* %malloccall1_0_0)
  call void @free(i8* %malloccall1_0_1)
  call void @free(i8* %malloccall1_0_2)
  call void @free(i8* %malloccall1_0_3)
  call void @free(i8* %malloccall1_0_4)
  call void @free(i8* %malloccall1_0_5)
  call void @free(i8* %malloccall1_0_6)
  call void @free(i8* %malloccall1_0_7)
  call void @free(i8* %malloccall1_0_8)
  call void @free(i8* %malloccall1_0_9)
  call void @free(i8* %malloccall1_0_10)
  call void @free(i8* %malloccall1_0_11)
  call void @free(i8* %malloccall1_0_12)
  call void @free(i8* %malloccall1_0_13)
  call void @free(i8* %malloccall1_0_14)
  call void @free(i8* %malloccall1_0_15)
  call void @free(i8* %malloccall1_1_0)
  call void @free(i8* %malloccall1_1_1)
  call void @free(i8* %malloccall1_1_2)
  call void @free(i8* %malloccall1_1_3)
  call void @free(i8* %malloccall1_1_4)
  call void @free(i8* %malloccall1_1_5)
  call void @free(i8* %malloccall1_1_6)
  call void @free(i8* %malloccall1_1_7)
  call void @free(i8* %malloccall1_1_8)
  call void @free(i8* %malloccall1_1_9)
  call void @free(i8* %malloccall1_1_10)
  call void @free(i8* %malloccall1_1_11)
  call void @free(i8* %malloccall1_1_12)
  call void @free(i8* %malloccall1_1_13)
  call void @free(i8* %malloccall1_1_14)
  call void @free(i8* %malloccall1_1_15)
  ret void
}

declare noalias i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: nounwind
declare void @llvm.assume(i1) #2

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.3.4([2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.0" %_0_0, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.1" %_0_1, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.2" %_0_2, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.3" %_0_3, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.0" %_1_0, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.1" %_1_1, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.2" %_1_2, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.3" %_1_3, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #3 {
entry:
  %1 = icmp eq [2048 x [1024 x float]]* %_0_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 2
  %5 = udiv i64 %for.loop.idx10, 2
  %6 = trunc i64 %4 to i1
  %cond = icmp eq i1 %6, false
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %dst.addr57_0_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %dst.addr57_0_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %dst.addr57_0_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %dst.addr57_0_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %dst.addr57_1_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %dst.addr57_1_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %dst.addr57_1_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %dst.addr57_1_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %9 = load float, float* %src.addr68, align 4
  %10 = trunc i64 %7 to i2
  br i1 %cond, label %dst.addr57.case.0, label %dst.addr57.case.1

dst.addr57.case.0:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.3 [
    i2 0, label %dst.addr57.case.03
    i2 1, label %dst.addr57.case.14
    i2 -2, label %dst.addr57.case.2
  ]

dst.addr57.case.03:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_0, align 4
  br label %dst.addr57.exit2

dst.addr57.case.14:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_1, align 4
  br label %dst.addr57.exit2

dst.addr57.case.2:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_2, align 4
  br label %dst.addr57.exit2

dst.addr57.case.3:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_3, align 4
  br label %dst.addr57.exit2

dst.addr57.exit2:                                 ; preds = %dst.addr57.case.3, %dst.addr57.case.2, %dst.addr57.case.14, %dst.addr57.case.03
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  call void @llvm.assume(i1 %6)
  switch i2 %10, label %dst.addr57.case.310 [
    i2 0, label %dst.addr57.case.07
    i2 1, label %dst.addr57.case.18
    i2 -2, label %dst.addr57.case.29
  ]

dst.addr57.case.07:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_0, align 4
  br label %dst.addr57.exit6

dst.addr57.case.18:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_1, align 4
  br label %dst.addr57.exit6

dst.addr57.case.29:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_2, align 4
  br label %dst.addr57.exit6

dst.addr57.case.310:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_3, align 4
  br label %dst.addr57.exit6

dst.addr57.exit6:                                 ; preds = %dst.addr57.case.310, %dst.addr57.case.29, %dst.addr57.case.18, %dst.addr57.case.07
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.exit6, %dst.addr57.exit2
  %for.loop.idx3.next = add nuw nsw i64 %for.loop.idx39, 1
  %exitcond = icmp ne i64 %for.loop.idx3.next, 4096
  br i1 %exitcond, label %for.loop2, label %for.loop.split

for.loop.split:                                   ; preds = %dst.addr57.exit
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond11 = icmp ne i64 %for.loop.idx.next, 4096
  br i1 %exitcond11, label %for.loop, label %ret

ret:                                              ; preds = %for.loop.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.5.6([2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.0" %_0_0, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.1" %_0_1, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.2" %_0_2, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.3" %_0_3, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.4" %_0_4, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.5" %_0_5, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.6" %_0_6, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.7" %_0_7, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.8" %_0_8, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.9" %_0_9, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.10" %_0_10, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.11" %_0_11, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.12" %_0_12, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.13" %_0_13, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.14" %_0_14, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.15" %_0_15, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.0" %_1_0, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.1" %_1_1, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.2" %_1_2, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.3" %_1_3, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.4" %_1_4, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.5" %_1_5, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.6" %_1_6, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.7" %_1_7, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.8" %_1_8, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.9" %_1_9, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.10" %_1_10, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.11" %_1_11, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.12" %_1_12, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.13" %_1_13, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.14" %_1_14, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.15" %_1_15, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #3 {
entry:
  %1 = icmp eq [2048 x [256 x float]]* %_0_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 2
  %5 = udiv i64 %for.loop.idx10, 2
  %6 = trunc i64 %4 to i1
  %cond = icmp eq i1 %6, false
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %7 = urem i64 %for.loop.idx39, 16
  %8 = udiv i64 %for.loop.idx39, 16
  %dst.addr57_0_0 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %dst.addr57_0_1 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %dst.addr57_0_2 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %dst.addr57_0_3 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %dst.addr57_0_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_4, i64 0, i64 %5, i64 %8
  %dst.addr57_0_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_5, i64 0, i64 %5, i64 %8
  %dst.addr57_0_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_6, i64 0, i64 %5, i64 %8
  %dst.addr57_0_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_7, i64 0, i64 %5, i64 %8
  %dst.addr57_0_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_8, i64 0, i64 %5, i64 %8
  %dst.addr57_0_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_9, i64 0, i64 %5, i64 %8
  %dst.addr57_0_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_10, i64 0, i64 %5, i64 %8
  %dst.addr57_0_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_11, i64 0, i64 %5, i64 %8
  %dst.addr57_0_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_12, i64 0, i64 %5, i64 %8
  %dst.addr57_0_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_13, i64 0, i64 %5, i64 %8
  %dst.addr57_0_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_14, i64 0, i64 %5, i64 %8
  %dst.addr57_0_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_15, i64 0, i64 %5, i64 %8
  %dst.addr57_1_0 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %dst.addr57_1_1 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %dst.addr57_1_2 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %dst.addr57_1_3 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %dst.addr57_1_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_4, i64 0, i64 %5, i64 %8
  %dst.addr57_1_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_5, i64 0, i64 %5, i64 %8
  %dst.addr57_1_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_6, i64 0, i64 %5, i64 %8
  %dst.addr57_1_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_7, i64 0, i64 %5, i64 %8
  %dst.addr57_1_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_8, i64 0, i64 %5, i64 %8
  %dst.addr57_1_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_9, i64 0, i64 %5, i64 %8
  %dst.addr57_1_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_10, i64 0, i64 %5, i64 %8
  %dst.addr57_1_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_11, i64 0, i64 %5, i64 %8
  %dst.addr57_1_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_12, i64 0, i64 %5, i64 %8
  %dst.addr57_1_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_13, i64 0, i64 %5, i64 %8
  %dst.addr57_1_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_14, i64 0, i64 %5, i64 %8
  %dst.addr57_1_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_15, i64 0, i64 %5, i64 %8
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %9 = load float, float* %src.addr68, align 4
  %10 = trunc i64 %7 to i4
  br i1 %cond, label %dst.addr57.case.0, label %dst.addr57.case.1

dst.addr57.case.0:                                ; preds = %for.loop2
  switch i4 %10, label %dst.addr57.case.15 [
    i4 0, label %dst.addr57.case.03
    i4 1, label %dst.addr57.case.14
    i4 2, label %dst.addr57.case.2
    i4 3, label %dst.addr57.case.3
    i4 4, label %dst.addr57.case.4
    i4 5, label %dst.addr57.case.5
    i4 6, label %dst.addr57.case.6
    i4 7, label %dst.addr57.case.7
    i4 -8, label %dst.addr57.case.8
    i4 -7, label %dst.addr57.case.9
    i4 -6, label %dst.addr57.case.10
    i4 -5, label %dst.addr57.case.11
    i4 -4, label %dst.addr57.case.12
    i4 -3, label %dst.addr57.case.13
    i4 -2, label %dst.addr57.case.145
  ]

dst.addr57.case.03:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_0, align 4
  br label %dst.addr57.exit2

dst.addr57.case.14:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_1, align 4
  br label %dst.addr57.exit2

dst.addr57.case.2:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_2, align 4
  br label %dst.addr57.exit2

dst.addr57.case.3:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_3, align 4
  br label %dst.addr57.exit2

dst.addr57.case.4:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_4, align 4
  br label %dst.addr57.exit2

dst.addr57.case.5:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_5, align 4
  br label %dst.addr57.exit2

dst.addr57.case.6:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_6, align 4
  br label %dst.addr57.exit2

dst.addr57.case.7:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_7, align 4
  br label %dst.addr57.exit2

dst.addr57.case.8:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_8, align 4
  br label %dst.addr57.exit2

dst.addr57.case.9:                                ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_9, align 4
  br label %dst.addr57.exit2

dst.addr57.case.10:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_10, align 4
  br label %dst.addr57.exit2

dst.addr57.case.11:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_11, align 4
  br label %dst.addr57.exit2

dst.addr57.case.12:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_12, align 4
  br label %dst.addr57.exit2

dst.addr57.case.13:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_13, align 4
  br label %dst.addr57.exit2

dst.addr57.case.145:                              ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_14, align 4
  br label %dst.addr57.exit2

dst.addr57.case.15:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_15, align 4
  br label %dst.addr57.exit2

dst.addr57.exit2:                                 ; preds = %dst.addr57.case.15, %dst.addr57.case.145, %dst.addr57.case.13, %dst.addr57.case.12, %dst.addr57.case.11, %dst.addr57.case.10, %dst.addr57.case.9, %dst.addr57.case.8, %dst.addr57.case.7, %dst.addr57.case.6, %dst.addr57.case.5, %dst.addr57.case.4, %dst.addr57.case.3, %dst.addr57.case.2, %dst.addr57.case.14, %dst.addr57.case.03
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  call void @llvm.assume(i1 %6)
  switch i4 %10, label %dst.addr57.case.1523 [
    i4 0, label %dst.addr57.case.08
    i4 1, label %dst.addr57.case.19
    i4 2, label %dst.addr57.case.210
    i4 3, label %dst.addr57.case.311
    i4 4, label %dst.addr57.case.412
    i4 5, label %dst.addr57.case.513
    i4 6, label %dst.addr57.case.614
    i4 7, label %dst.addr57.case.715
    i4 -8, label %dst.addr57.case.816
    i4 -7, label %dst.addr57.case.917
    i4 -6, label %dst.addr57.case.1018
    i4 -5, label %dst.addr57.case.1119
    i4 -4, label %dst.addr57.case.1220
    i4 -3, label %dst.addr57.case.1321
    i4 -2, label %dst.addr57.case.1422
  ]

dst.addr57.case.08:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_0, align 4
  br label %dst.addr57.exit7

dst.addr57.case.19:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_1, align 4
  br label %dst.addr57.exit7

dst.addr57.case.210:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_2, align 4
  br label %dst.addr57.exit7

dst.addr57.case.311:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_3, align 4
  br label %dst.addr57.exit7

dst.addr57.case.412:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_4, align 4
  br label %dst.addr57.exit7

dst.addr57.case.513:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_5, align 4
  br label %dst.addr57.exit7

dst.addr57.case.614:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_6, align 4
  br label %dst.addr57.exit7

dst.addr57.case.715:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_7, align 4
  br label %dst.addr57.exit7

dst.addr57.case.816:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_8, align 4
  br label %dst.addr57.exit7

dst.addr57.case.917:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_9, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1018:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_10, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1119:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_11, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1220:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_12, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1321:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_13, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1422:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_14, align 4
  br label %dst.addr57.exit7

dst.addr57.case.1523:                             ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_15, align 4
  br label %dst.addr57.exit7

dst.addr57.exit7:                                 ; preds = %dst.addr57.case.1523, %dst.addr57.case.1422, %dst.addr57.case.1321, %dst.addr57.case.1220, %dst.addr57.case.1119, %dst.addr57.case.1018, %dst.addr57.case.917, %dst.addr57.case.816, %dst.addr57.case.715, %dst.addr57.case.614, %dst.addr57.case.513, %dst.addr57.case.412, %dst.addr57.case.311, %dst.addr57.case.210, %dst.addr57.case.19, %dst.addr57.case.08
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.exit7, %dst.addr57.exit2
  %for.loop.idx3.next = add nuw nsw i64 %for.loop.idx39, 1
  %exitcond = icmp ne i64 %for.loop.idx3.next, 4096
  br i1 %exitcond, label %for.loop2, label %for.loop.split

for.loop.split:                                   ; preds = %dst.addr57.exit
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond11 = icmp ne i64 %for.loop.idx.next, 4096
  br i1 %exitcond11, label %for.loop, label %ret

ret:                                              ; preds = %for.loop.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @copy_in([4096 x [4096 x float]]* noalias readonly "orig.arg.no"="0", [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [2048 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [4096 x [4096 x float]]* noalias readonly "orig.arg.no"="2", [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.0" %_0_01, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.1" %_0_12, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.2" %_0_23, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.3" %_0_34, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.4" %_0_4, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.5" %_0_5, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.6" %_0_6, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.7" %_0_7, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.8" %_0_8, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.9" %_0_9, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.10" %_0_10, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.11" %_0_11, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.12" %_0_125, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.13" %_0_13, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.14" %_0_14, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.15" %_0_15, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.0" %_1_06, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.1" %_1_17, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.2" %_1_28, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.3" %_1_39, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.4" %_1_4, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.5" %_1_5, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.6" %_1_6, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.7" %_1_7, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.8" %_1_8, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.9" %_1_9, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.10" %_1_10, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.11" %_1_11, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.12" %_1_12, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.13" %_1_13, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.14" %_1_14, [2048 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.15" %_1_15) #4 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.3.4([2048 x [1024 x float]]* %_0_0, [2048 x [1024 x float]]* %_0_1, [2048 x [1024 x float]]* %_0_2, [2048 x [1024 x float]]* %_0_3, [2048 x [1024 x float]]* %_1_0, [2048 x [1024 x float]]* %_1_1, [2048 x [1024 x float]]* %_1_2, [2048 x [1024 x float]]* %_1_3, [4096 x [4096 x float]]* %0)
  call void @onebyonecpy_hls.p0a4096a4096f32.5.6([2048 x [256 x float]]* %_0_01, [2048 x [256 x float]]* %_0_12, [2048 x [256 x float]]* %_0_23, [2048 x [256 x float]]* %_0_34, [2048 x [256 x float]]* %_0_4, [2048 x [256 x float]]* %_0_5, [2048 x [256 x float]]* %_0_6, [2048 x [256 x float]]* %_0_7, [2048 x [256 x float]]* %_0_8, [2048 x [256 x float]]* %_0_9, [2048 x [256 x float]]* %_0_10, [2048 x [256 x float]]* %_0_11, [2048 x [256 x float]]* %_0_125, [2048 x [256 x float]]* %_0_13, [2048 x [256 x float]]* %_0_14, [2048 x [256 x float]]* %_0_15, [2048 x [256 x float]]* %_1_06, [2048 x [256 x float]]* %_1_17, [2048 x [256 x float]]* %_1_28, [2048 x [256 x float]]* %_1_39, [2048 x [256 x float]]* %_1_4, [2048 x [256 x float]]* %_1_5, [2048 x [256 x float]]* %_1_6, [2048 x [256 x float]]* %_1_7, [2048 x [256 x float]]* %_1_8, [2048 x [256 x float]]* %_1_9, [2048 x [256 x float]]* %_1_10, [2048 x [256 x float]]* %_1_11, [2048 x [256 x float]]* %_1_12, [2048 x [256 x float]]* %_1_13, [2048 x [256 x float]]* %_1_14, [2048 x [256 x float]]* %_1_15, [4096 x [4096 x float]]* %1)
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.11.12([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3) #3 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [2048 x [1024 x float]]* %_0_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 2
  %5 = udiv i64 %for.loop.idx10, 2
  %6 = trunc i64 %4 to i1
  %cond = icmp eq i1 %6, false
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %src.addr68_0_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %src.addr68_0_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %src.addr68_0_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %src.addr68_0_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %src.addr68_1_0 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %src.addr68_1_1 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %src.addr68_1_2 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %src.addr68_1_3 = getelementptr [2048 x [1024 x float]], [2048 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %9 = trunc i64 %7 to i2
  br i1 %cond, label %src.addr68.case.0, label %src.addr68.case.1

src.addr68.case.0:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.3 [
    i2 0, label %src.addr68.case.03
    i2 1, label %src.addr68.case.14
    i2 -2, label %src.addr68.case.2
  ]

src.addr68.case.03:                               ; preds = %src.addr68.case.0
  %_0_05 = load float, float* %src.addr68_0_0, align 4
  br label %src.addr68.exit

src.addr68.case.14:                               ; preds = %src.addr68.case.0
  %_0_16 = load float, float* %src.addr68_0_1, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %src.addr68.case.0
  %_0_27 = load float, float* %src.addr68_0_2, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %src.addr68.case.0
  %_0_38 = load float, float* %src.addr68_0_3, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  call void @llvm.assume(i1 %6)
  switch i2 %9, label %src.addr68.case.314 [
    i2 0, label %src.addr68.case.011
    i2 1, label %src.addr68.case.112
    i2 -2, label %src.addr68.case.213
  ]

src.addr68.case.011:                              ; preds = %src.addr68.case.1
  %_1_015 = load float, float* %src.addr68_1_0, align 4
  br label %src.addr68.exit

src.addr68.case.112:                              ; preds = %src.addr68.case.1
  %_1_116 = load float, float* %src.addr68_1_1, align 4
  br label %src.addr68.exit

src.addr68.case.213:                              ; preds = %src.addr68.case.1
  %_1_217 = load float, float* %src.addr68_1_2, align 4
  br label %src.addr68.exit

src.addr68.case.314:                              ; preds = %src.addr68.case.1
  %_1_318 = load float, float* %src.addr68_1_3, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.314, %src.addr68.case.213, %src.addr68.case.112, %src.addr68.case.011, %src.addr68.case.3, %src.addr68.case.2, %src.addr68.case.14, %src.addr68.case.03
  %10 = phi float [ %_1_015, %src.addr68.case.011 ], [ %_1_116, %src.addr68.case.112 ], [ %_1_217, %src.addr68.case.213 ], [ %_1_318, %src.addr68.case.314 ], [ %_0_05, %src.addr68.case.03 ], [ %_0_16, %src.addr68.case.14 ], [ %_0_27, %src.addr68.case.2 ], [ %_0_38, %src.addr68.case.3 ]
  store float %10, float* %dst.addr57, align 4
  %for.loop.idx3.next = add nuw nsw i64 %for.loop.idx39, 1
  %exitcond = icmp ne i64 %for.loop.idx3.next, 4096
  br i1 %exitcond, label %for.loop2, label %for.loop.split

for.loop.split:                                   ; preds = %src.addr68.exit
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond11 = icmp ne i64 %for.loop.idx.next, 4096
  br i1 %exitcond11, label %for.loop, label %ret

ret:                                              ; preds = %for.loop.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.13.14([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.4" %_0_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.5" %_0_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.6" %_0_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.7" %_0_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.8" %_0_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.9" %_0_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.10" %_0_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.11" %_0_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.12" %_0_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.13" %_0_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.14" %_0_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.15" %_0_15, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.4" %_1_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.5" %_1_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.6" %_1_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.7" %_1_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.8" %_1_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.9" %_1_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.10" %_1_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.11" %_1_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.12" %_1_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.13" %_1_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.14" %_1_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.15" %_1_15) #3 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [2048 x [256 x float]]* %_0_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 2
  %5 = udiv i64 %for.loop.idx10, 2
  %6 = trunc i64 %4 to i1
  %cond = icmp eq i1 %6, false
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %7 = urem i64 %for.loop.idx39, 16
  %8 = udiv i64 %for.loop.idx39, 16
  %src.addr68_0_0 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %src.addr68_0_1 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %src.addr68_0_2 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %src.addr68_0_3 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %src.addr68_0_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_4, i64 0, i64 %5, i64 %8
  %src.addr68_0_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_5, i64 0, i64 %5, i64 %8
  %src.addr68_0_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_6, i64 0, i64 %5, i64 %8
  %src.addr68_0_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_7, i64 0, i64 %5, i64 %8
  %src.addr68_0_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_8, i64 0, i64 %5, i64 %8
  %src.addr68_0_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_9, i64 0, i64 %5, i64 %8
  %src.addr68_0_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_10, i64 0, i64 %5, i64 %8
  %src.addr68_0_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_11, i64 0, i64 %5, i64 %8
  %src.addr68_0_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_12, i64 0, i64 %5, i64 %8
  %src.addr68_0_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_13, i64 0, i64 %5, i64 %8
  %src.addr68_0_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_14, i64 0, i64 %5, i64 %8
  %src.addr68_0_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_0_15, i64 0, i64 %5, i64 %8
  %src.addr68_1_0 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %src.addr68_1_1 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %src.addr68_1_2 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %src.addr68_1_3 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %src.addr68_1_4 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_4, i64 0, i64 %5, i64 %8
  %src.addr68_1_5 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_5, i64 0, i64 %5, i64 %8
  %src.addr68_1_6 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_6, i64 0, i64 %5, i64 %8
  %src.addr68_1_7 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_7, i64 0, i64 %5, i64 %8
  %src.addr68_1_8 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_8, i64 0, i64 %5, i64 %8
  %src.addr68_1_9 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_9, i64 0, i64 %5, i64 %8
  %src.addr68_1_10 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_10, i64 0, i64 %5, i64 %8
  %src.addr68_1_11 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_11, i64 0, i64 %5, i64 %8
  %src.addr68_1_12 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_12, i64 0, i64 %5, i64 %8
  %src.addr68_1_13 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_13, i64 0, i64 %5, i64 %8
  %src.addr68_1_14 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_14, i64 0, i64 %5, i64 %8
  %src.addr68_1_15 = getelementptr [2048 x [256 x float]], [2048 x [256 x float]]* %_1_15, i64 0, i64 %5, i64 %8
  %9 = trunc i64 %7 to i4
  br i1 %cond, label %src.addr68.case.0, label %src.addr68.case.1

src.addr68.case.0:                                ; preds = %for.loop2
  switch i4 %9, label %src.addr68.case.15 [
    i4 0, label %src.addr68.case.03
    i4 1, label %src.addr68.case.14
    i4 2, label %src.addr68.case.2
    i4 3, label %src.addr68.case.3
    i4 4, label %src.addr68.case.4
    i4 5, label %src.addr68.case.5
    i4 6, label %src.addr68.case.6
    i4 7, label %src.addr68.case.7
    i4 -8, label %src.addr68.case.8
    i4 -7, label %src.addr68.case.9
    i4 -6, label %src.addr68.case.10
    i4 -5, label %src.addr68.case.11
    i4 -4, label %src.addr68.case.12
    i4 -3, label %src.addr68.case.13
    i4 -2, label %src.addr68.case.145
  ]

src.addr68.case.03:                               ; preds = %src.addr68.case.0
  %_0_06 = load float, float* %src.addr68_0_0, align 4
  br label %src.addr68.exit

src.addr68.case.14:                               ; preds = %src.addr68.case.0
  %_0_17 = load float, float* %src.addr68_0_1, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %src.addr68.case.0
  %_0_28 = load float, float* %src.addr68_0_2, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %src.addr68.case.0
  %_0_39 = load float, float* %src.addr68_0_3, align 4
  br label %src.addr68.exit

src.addr68.case.4:                                ; preds = %src.addr68.case.0
  %_0_410 = load float, float* %src.addr68_0_4, align 4
  br label %src.addr68.exit

src.addr68.case.5:                                ; preds = %src.addr68.case.0
  %_0_511 = load float, float* %src.addr68_0_5, align 4
  br label %src.addr68.exit

src.addr68.case.6:                                ; preds = %src.addr68.case.0
  %_0_612 = load float, float* %src.addr68_0_6, align 4
  br label %src.addr68.exit

src.addr68.case.7:                                ; preds = %src.addr68.case.0
  %_0_713 = load float, float* %src.addr68_0_7, align 4
  br label %src.addr68.exit

src.addr68.case.8:                                ; preds = %src.addr68.case.0
  %_0_814 = load float, float* %src.addr68_0_8, align 4
  br label %src.addr68.exit

src.addr68.case.9:                                ; preds = %src.addr68.case.0
  %_0_915 = load float, float* %src.addr68_0_9, align 4
  br label %src.addr68.exit

src.addr68.case.10:                               ; preds = %src.addr68.case.0
  %_0_1016 = load float, float* %src.addr68_0_10, align 4
  br label %src.addr68.exit

src.addr68.case.11:                               ; preds = %src.addr68.case.0
  %_0_1117 = load float, float* %src.addr68_0_11, align 4
  br label %src.addr68.exit

src.addr68.case.12:                               ; preds = %src.addr68.case.0
  %_0_1218 = load float, float* %src.addr68_0_12, align 4
  br label %src.addr68.exit

src.addr68.case.13:                               ; preds = %src.addr68.case.0
  %_0_1319 = load float, float* %src.addr68_0_13, align 4
  br label %src.addr68.exit

src.addr68.case.145:                              ; preds = %src.addr68.case.0
  %_0_1420 = load float, float* %src.addr68_0_14, align 4
  br label %src.addr68.exit

src.addr68.case.15:                               ; preds = %src.addr68.case.0
  %_0_1521 = load float, float* %src.addr68_0_15, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  call void @llvm.assume(i1 %6)
  switch i4 %9, label %src.addr68.case.1539 [
    i4 0, label %src.addr68.case.024
    i4 1, label %src.addr68.case.125
    i4 2, label %src.addr68.case.226
    i4 3, label %src.addr68.case.327
    i4 4, label %src.addr68.case.428
    i4 5, label %src.addr68.case.529
    i4 6, label %src.addr68.case.630
    i4 7, label %src.addr68.case.731
    i4 -8, label %src.addr68.case.832
    i4 -7, label %src.addr68.case.933
    i4 -6, label %src.addr68.case.1034
    i4 -5, label %src.addr68.case.1135
    i4 -4, label %src.addr68.case.1236
    i4 -3, label %src.addr68.case.1337
    i4 -2, label %src.addr68.case.1438
  ]

src.addr68.case.024:                              ; preds = %src.addr68.case.1
  %_1_040 = load float, float* %src.addr68_1_0, align 4
  br label %src.addr68.exit

src.addr68.case.125:                              ; preds = %src.addr68.case.1
  %_1_141 = load float, float* %src.addr68_1_1, align 4
  br label %src.addr68.exit

src.addr68.case.226:                              ; preds = %src.addr68.case.1
  %_1_242 = load float, float* %src.addr68_1_2, align 4
  br label %src.addr68.exit

src.addr68.case.327:                              ; preds = %src.addr68.case.1
  %_1_343 = load float, float* %src.addr68_1_3, align 4
  br label %src.addr68.exit

src.addr68.case.428:                              ; preds = %src.addr68.case.1
  %_1_444 = load float, float* %src.addr68_1_4, align 4
  br label %src.addr68.exit

src.addr68.case.529:                              ; preds = %src.addr68.case.1
  %_1_545 = load float, float* %src.addr68_1_5, align 4
  br label %src.addr68.exit

src.addr68.case.630:                              ; preds = %src.addr68.case.1
  %_1_646 = load float, float* %src.addr68_1_6, align 4
  br label %src.addr68.exit

src.addr68.case.731:                              ; preds = %src.addr68.case.1
  %_1_747 = load float, float* %src.addr68_1_7, align 4
  br label %src.addr68.exit

src.addr68.case.832:                              ; preds = %src.addr68.case.1
  %_1_848 = load float, float* %src.addr68_1_8, align 4
  br label %src.addr68.exit

src.addr68.case.933:                              ; preds = %src.addr68.case.1
  %_1_949 = load float, float* %src.addr68_1_9, align 4
  br label %src.addr68.exit

src.addr68.case.1034:                             ; preds = %src.addr68.case.1
  %_1_1050 = load float, float* %src.addr68_1_10, align 4
  br label %src.addr68.exit

src.addr68.case.1135:                             ; preds = %src.addr68.case.1
  %_1_1151 = load float, float* %src.addr68_1_11, align 4
  br label %src.addr68.exit

src.addr68.case.1236:                             ; preds = %src.addr68.case.1
  %_1_1252 = load float, float* %src.addr68_1_12, align 4
  br label %src.addr68.exit

src.addr68.case.1337:                             ; preds = %src.addr68.case.1
  %_1_1353 = load float, float* %src.addr68_1_13, align 4
  br label %src.addr68.exit

src.addr68.case.1438:                             ; preds = %src.addr68.case.1
  %_1_1454 = load float, float* %src.addr68_1_14, align 4
  br label %src.addr68.exit

src.addr68.case.1539:                             ; preds = %src.addr68.case.1
  %_1_1555 = load float, float* %src.addr68_1_15, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.1539, %src.addr68.case.1438, %src.addr68.case.1337, %src.addr68.case.1236, %src.addr68.case.1135, %src.addr68.case.1034, %src.addr68.case.933, %src.addr68.case.832, %src.addr68.case.731, %src.addr68.case.630, %src.addr68.case.529, %src.addr68.case.428, %src.addr68.case.327, %src.addr68.case.226, %src.addr68.case.125, %src.addr68.case.024, %src.addr68.case.15, %src.addr68.case.145, %src.addr68.case.13, %src.addr68.case.12, %src.addr68.case.11, %src.addr68.case.10, %src.addr68.case.9, %src.addr68.case.8, %src.addr68.case.7, %src.addr68.case.6, %src.addr68.case.5, %src.addr68.case.4, %src.addr68.case.3, %src.addr68.case.2, %src.addr68.case.14, %src.addr68.case.03
  %10 = phi float [ %_1_040, %src.addr68.case.024 ], [ %_1_141, %src.addr68.case.125 ], [ %_1_242, %src.addr68.case.226 ], [ %_1_343, %src.addr68.case.327 ], [ %_1_444, %src.addr68.case.428 ], [ %_1_545, %src.addr68.case.529 ], [ %_1_646, %src.addr68.case.630 ], [ %_1_747, %src.addr68.case.731 ], [ %_1_848, %src.addr68.case.832 ], [ %_1_949, %src.addr68.case.933 ], [ %_1_1050, %src.addr68.case.1034 ], [ %_1_1151, %src.addr68.case.1135 ], [ %_1_1252, %src.addr68.case.1236 ], [ %_1_1353, %src.addr68.case.1337 ], [ %_1_1454, %src.addr68.case.1438 ], [ %_1_1555, %src.addr68.case.1539 ], [ %_0_06, %src.addr68.case.03 ], [ %_0_17, %src.addr68.case.14 ], [ %_0_28, %src.addr68.case.2 ], [ %_0_39, %src.addr68.case.3 ], [ %_0_410, %src.addr68.case.4 ], [ %_0_511, %src.addr68.case.5 ], [ %_0_612, %src.addr68.case.6 ], [ %_0_713, %src.addr68.case.7 ], [ %_0_814, %src.addr68.case.8 ], [ %_0_915, %src.addr68.case.9 ], [ %_0_1016, %src.addr68.case.10 ], [ %_0_1117, %src.addr68.case.11 ], [ %_0_1218, %src.addr68.case.12 ], [ %_0_1319, %src.addr68.case.13 ], [ %_0_1420, %src.addr68.case.145 ], [ %_0_1521, %src.addr68.case.15 ]
  store float %10, float* %dst.addr57, align 4
  %for.loop.idx3.next = add nuw nsw i64 %for.loop.idx39, 1
  %exitcond = icmp ne i64 %for.loop.idx3.next, 4096
  br i1 %exitcond, label %for.loop2, label %for.loop.split

for.loop.split:                                   ; preds = %src.addr68.exit
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond11 = icmp ne i64 %for.loop.idx.next, 4096
  br i1 %exitcond11, label %for.loop, label %ret

ret:                                              ; preds = %for.loop.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @copy_out([4096 x [4096 x float]]* noalias "orig.arg.no"="0", [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [4096 x [4096 x float]]* noalias "orig.arg.no"="2", [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.0" %_0_01, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.1" %_0_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.2" %_0_23, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.3" %_0_34, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.4" %_0_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.5" %_0_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.6" %_0_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.7" %_0_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.8" %_0_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.9" %_0_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.10" %_0_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.11" %_0_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.12" %_0_125, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.13" %_0_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.14" %_0_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.15" %_0_15, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.0" %_1_06, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.1" %_1_17, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.2" %_1_28, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.3" %_1_39, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.4" %_1_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.5" %_1_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.6" %_1_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.7" %_1_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.8" %_1_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.9" %_1_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.10" %_1_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.11" %_1_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.12" %_1_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.13" %_1_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.14" %_1_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.15" %_1_15) #5 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.11.12([4096 x [4096 x float]]* %0, [2048 x [1024 x float]]* %_0_0, [2048 x [1024 x float]]* %_0_1, [2048 x [1024 x float]]* %_0_2, [2048 x [1024 x float]]* %_0_3, [2048 x [1024 x float]]* %_1_0, [2048 x [1024 x float]]* %_1_1, [2048 x [1024 x float]]* %_1_2, [2048 x [1024 x float]]* %_1_3)
  call void @onebyonecpy_hls.p0a4096a4096f32.13.14([4096 x [4096 x float]]* %1, [2048 x [256 x float]]* %_0_01, [2048 x [256 x float]]* %_0_12, [2048 x [256 x float]]* %_0_23, [2048 x [256 x float]]* %_0_34, [2048 x [256 x float]]* %_0_4, [2048 x [256 x float]]* %_0_5, [2048 x [256 x float]]* %_0_6, [2048 x [256 x float]]* %_0_7, [2048 x [256 x float]]* %_0_8, [2048 x [256 x float]]* %_0_9, [2048 x [256 x float]]* %_0_10, [2048 x [256 x float]]* %_0_11, [2048 x [256 x float]]* %_0_125, [2048 x [256 x float]]* %_0_13, [2048 x [256 x float]]* %_0_14, [2048 x [256 x float]]* %_0_15, [2048 x [256 x float]]* %_1_06, [2048 x [256 x float]]* %_1_17, [2048 x [256 x float]]* %_1_28, [2048 x [256 x float]]* %_1_39, [2048 x [256 x float]]* %_1_4, [2048 x [256 x float]]* %_1_5, [2048 x [256 x float]]* %_1_6, [2048 x [256 x float]]* %_1_7, [2048 x [256 x float]]* %_1_8, [2048 x [256 x float]]* %_1_9, [2048 x [256 x float]]* %_1_10, [2048 x [256 x float]]* %_1_11, [2048 x [256 x float]]* %_1_12, [2048 x [256 x float]]* %_1_13, [2048 x [256 x float]]* %_1_14, [2048 x [256 x float]]* %_1_15)
  ret void
}

declare void @apatb_test_trmm_hw(float, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*)

; Function Attrs: argmemonly noinline norecurse
define internal void @copy_back([4096 x [4096 x float]]* noalias "orig.arg.no"="0", [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [2048 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [4096 x [4096 x float]]* noalias "orig.arg.no"="2", [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.0" %_0_01, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.1" %_0_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.2" %_0_23, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.3" %_0_34, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.4" %_0_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.5" %_0_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.6" %_0_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.7" %_0_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.8" %_0_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.9" %_0_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.10" %_0_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.11" %_0_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.12" %_0_125, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.13" %_0_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.14" %_0_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0.15" %_0_15, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.0" %_1_06, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.1" %_1_17, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.2" %_1_28, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.3" %_1_39, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.4" %_1_4, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.5" %_1_5, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.6" %_1_6, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.7" %_1_7, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.8" %_1_8, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.9" %_1_9, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.10" %_1_10, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.11" %_1_11, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.12" %_1_12, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.13" %_1_13, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.14" %_1_14, [2048 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1.15" %_1_15) #5 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.13.14([4096 x [4096 x float]]* %1, [2048 x [256 x float]]* %_0_01, [2048 x [256 x float]]* %_0_12, [2048 x [256 x float]]* %_0_23, [2048 x [256 x float]]* %_0_34, [2048 x [256 x float]]* %_0_4, [2048 x [256 x float]]* %_0_5, [2048 x [256 x float]]* %_0_6, [2048 x [256 x float]]* %_0_7, [2048 x [256 x float]]* %_0_8, [2048 x [256 x float]]* %_0_9, [2048 x [256 x float]]* %_0_10, [2048 x [256 x float]]* %_0_11, [2048 x [256 x float]]* %_0_125, [2048 x [256 x float]]* %_0_13, [2048 x [256 x float]]* %_0_14, [2048 x [256 x float]]* %_0_15, [2048 x [256 x float]]* %_1_06, [2048 x [256 x float]]* %_1_17, [2048 x [256 x float]]* %_1_28, [2048 x [256 x float]]* %_1_39, [2048 x [256 x float]]* %_1_4, [2048 x [256 x float]]* %_1_5, [2048 x [256 x float]]* %_1_6, [2048 x [256 x float]]* %_1_7, [2048 x [256 x float]]* %_1_8, [2048 x [256 x float]]* %_1_9, [2048 x [256 x float]]* %_1_10, [2048 x [256 x float]]* %_1_11, [2048 x [256 x float]]* %_1_12, [2048 x [256 x float]]* %_1_13, [2048 x [256 x float]]* %_1_14, [2048 x [256 x float]]* %_1_15)
  ret void
}

define void @test_trmm_hw_stub_wrapper(float, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [1024 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*, [2048 x [256 x float]]*) #6 {
entry:
  %malloccall = tail call i8* @malloc(i64 67108864)
  %41 = bitcast i8* %malloccall to [4096 x [4096 x float]]*
  %malloccall1 = tail call i8* @malloc(i64 67108864)
  %42 = bitcast i8* %malloccall1 to [4096 x [4096 x float]]*
  call void @copy_out([4096 x [4096 x float]]* %41, [2048 x [1024 x float]]* %1, [2048 x [1024 x float]]* %2, [2048 x [1024 x float]]* %3, [2048 x [1024 x float]]* %4, [2048 x [1024 x float]]* %5, [2048 x [1024 x float]]* %6, [2048 x [1024 x float]]* %7, [2048 x [1024 x float]]* %8, [4096 x [4096 x float]]* %42, [2048 x [256 x float]]* %9, [2048 x [256 x float]]* %10, [2048 x [256 x float]]* %11, [2048 x [256 x float]]* %12, [2048 x [256 x float]]* %13, [2048 x [256 x float]]* %14, [2048 x [256 x float]]* %15, [2048 x [256 x float]]* %16, [2048 x [256 x float]]* %17, [2048 x [256 x float]]* %18, [2048 x [256 x float]]* %19, [2048 x [256 x float]]* %20, [2048 x [256 x float]]* %21, [2048 x [256 x float]]* %22, [2048 x [256 x float]]* %23, [2048 x [256 x float]]* %24, [2048 x [256 x float]]* %25, [2048 x [256 x float]]* %26, [2048 x [256 x float]]* %27, [2048 x [256 x float]]* %28, [2048 x [256 x float]]* %29, [2048 x [256 x float]]* %30, [2048 x [256 x float]]* %31, [2048 x [256 x float]]* %32, [2048 x [256 x float]]* %33, [2048 x [256 x float]]* %34, [2048 x [256 x float]]* %35, [2048 x [256 x float]]* %36, [2048 x [256 x float]]* %37, [2048 x [256 x float]]* %38, [2048 x [256 x float]]* %39, [2048 x [256 x float]]* %40)
  %43 = bitcast [4096 x [4096 x float]]* %41 to [4096 x float]*
  %44 = bitcast [4096 x [4096 x float]]* %42 to [4096 x float]*
  call void @test_trmm_hw_stub(float %0, [4096 x float]* %43, [4096 x float]* %44)
  call void @copy_in([4096 x [4096 x float]]* %41, [2048 x [1024 x float]]* %1, [2048 x [1024 x float]]* %2, [2048 x [1024 x float]]* %3, [2048 x [1024 x float]]* %4, [2048 x [1024 x float]]* %5, [2048 x [1024 x float]]* %6, [2048 x [1024 x float]]* %7, [2048 x [1024 x float]]* %8, [4096 x [4096 x float]]* %42, [2048 x [256 x float]]* %9, [2048 x [256 x float]]* %10, [2048 x [256 x float]]* %11, [2048 x [256 x float]]* %12, [2048 x [256 x float]]* %13, [2048 x [256 x float]]* %14, [2048 x [256 x float]]* %15, [2048 x [256 x float]]* %16, [2048 x [256 x float]]* %17, [2048 x [256 x float]]* %18, [2048 x [256 x float]]* %19, [2048 x [256 x float]]* %20, [2048 x [256 x float]]* %21, [2048 x [256 x float]]* %22, [2048 x [256 x float]]* %23, [2048 x [256 x float]]* %24, [2048 x [256 x float]]* %25, [2048 x [256 x float]]* %26, [2048 x [256 x float]]* %27, [2048 x [256 x float]]* %28, [2048 x [256 x float]]* %29, [2048 x [256 x float]]* %30, [2048 x [256 x float]]* %31, [2048 x [256 x float]]* %32, [2048 x [256 x float]]* %33, [2048 x [256 x float]]* %34, [2048 x [256 x float]]* %35, [2048 x [256 x float]]* %36, [2048 x [256 x float]]* %37, [2048 x [256 x float]]* %38, [2048 x [256 x float]]* %39, [2048 x [256 x float]]* %40)
  ret void
}

declare void @test_trmm_hw_stub(float, [4096 x float]*, [4096 x float]*)

attributes #0 = { inaccessiblememonly nounwind }
attributes #1 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #2 = { nounwind }
attributes #3 = { argmemonly noinline norecurse "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #4 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyin" }
attributes #5 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyout" }
attributes #6 = { "fpga.wrapper.func"="stub" }
attributes #7 = { inaccessiblememonly nounwind "xlx.source"="user" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}
!datalayout.transforms.on.top = !{!5, !20}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
!5 = !{!6, !8, !11}
!6 = !{!7}
!7 = !{!"1", [4096 x [4096 x float]]* null}
!8 = !{!9, !10}
!9 = !{!"array_partition", !"type=Cyclic", !"dim=1", !"factor=2"}
!10 = !{!"array_partition", !"type=Cyclic", !"dim=2", !"factor=4"}
!11 = !{!12, !13, !14, !15, !16, !17, !18, !19}
!12 = !{!"1.0.0", [2048 x [1024 x float]]* null}
!13 = !{!"1.0.1", [2048 x [1024 x float]]* null}
!14 = !{!"1.0.2", [2048 x [1024 x float]]* null}
!15 = !{!"1.0.3", [2048 x [1024 x float]]* null}
!16 = !{!"1.1.0", [2048 x [1024 x float]]* null}
!17 = !{!"1.1.1", [2048 x [1024 x float]]* null}
!18 = !{!"1.1.2", [2048 x [1024 x float]]* null}
!19 = !{!"1.1.3", [2048 x [1024 x float]]* null}
!20 = !{!21, !23, !25}
!21 = !{!22}
!22 = !{!"2", [4096 x [4096 x float]]* null}
!23 = !{!9, !24}
!24 = !{!"array_partition", !"type=Cyclic", !"dim=2", !"factor=16"}
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57}
!26 = !{!"2.0.0", [2048 x [256 x float]]* null}
!27 = !{!"2.0.1", [2048 x [256 x float]]* null}
!28 = !{!"2.0.2", [2048 x [256 x float]]* null}
!29 = !{!"2.0.3", [2048 x [256 x float]]* null}
!30 = !{!"2.0.4", [2048 x [256 x float]]* null}
!31 = !{!"2.0.5", [2048 x [256 x float]]* null}
!32 = !{!"2.0.6", [2048 x [256 x float]]* null}
!33 = !{!"2.0.7", [2048 x [256 x float]]* null}
!34 = !{!"2.0.8", [2048 x [256 x float]]* null}
!35 = !{!"2.0.9", [2048 x [256 x float]]* null}
!36 = !{!"2.0.10", [2048 x [256 x float]]* null}
!37 = !{!"2.0.11", [2048 x [256 x float]]* null}
!38 = !{!"2.0.12", [2048 x [256 x float]]* null}
!39 = !{!"2.0.13", [2048 x [256 x float]]* null}
!40 = !{!"2.0.14", [2048 x [256 x float]]* null}
!41 = !{!"2.0.15", [2048 x [256 x float]]* null}
!42 = !{!"2.1.0", [2048 x [256 x float]]* null}
!43 = !{!"2.1.1", [2048 x [256 x float]]* null}
!44 = !{!"2.1.2", [2048 x [256 x float]]* null}
!45 = !{!"2.1.3", [2048 x [256 x float]]* null}
!46 = !{!"2.1.4", [2048 x [256 x float]]* null}
!47 = !{!"2.1.5", [2048 x [256 x float]]* null}
!48 = !{!"2.1.6", [2048 x [256 x float]]* null}
!49 = !{!"2.1.7", [2048 x [256 x float]]* null}
!50 = !{!"2.1.8", [2048 x [256 x float]]* null}
!51 = !{!"2.1.9", [2048 x [256 x float]]* null}
!52 = !{!"2.1.10", [2048 x [256 x float]]* null}
!53 = !{!"2.1.11", [2048 x [256 x float]]* null}
!54 = !{!"2.1.12", [2048 x [256 x float]]* null}
!55 = !{!"2.1.13", [2048 x [256 x float]]* null}
!56 = !{!"2.1.14", [2048 x [256 x float]]* null}
!57 = !{!"2.1.15", [2048 x [256 x float]]* null}
!58 = !DILocation(line: 34, column: 9, scope: !59)
!59 = distinct !DISubprogram(name: "test_trmm", linkageName: "_Z9test_trmmfPA4096_fS0_", scope: !60, file: !60, line: 23, type: !61, isLocal: false, isDefinition: true, scopeLine: 27, flags: DIFlagPrototyped, isOptimized: false, unit: !68, variables: !4)
!60 = !DIFile(filename: "test_trmm_4096.cpp", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!61 = !DISubroutineType(types: !62)
!62 = !{null, !63, !64, !64}
!63 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !63, size: 131072, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 4096)
!68 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus, file: !69, producer: "clang version 7.0.0 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, imports: !70)
!69 = !DIFile(filename: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm/test_trmm_4096/test_trmm_4096/.autopilot/db/test_trmm_4096.pp.0.cpp", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!70 = !{!71, !76, !83, !87, !94, !98, !103, !105, !113, !117, !121, !135, !139, !143, !147, !151, !156, !160, !164, !168, !172, !180, !184, !188, !190, !194, !198, !203, !209, !213, !217, !219, !227, !231, !239, !241, !245, !249, !253, !257, !262, !266, !271, !272, !273, !274, !276, !277, !278, !279, !280, !281, !282, !386, !390, !396, !398, !400, !404, !406, !408, !410, !412, !414, !416, !418, !423, !427, !429, !431, !436, !438, !440, !442, !444, !446, !448, !451, !453, !455, !459, !463, !465, !467, !469, !471, !473, !475, !477, !479, !481, !483, !487, !491, !493, !495, !497, !499, !501, !503, !505, !507, !509, !511, !513, !515, !517, !519, !521, !525, !529, !533, !535, !537, !539, !541, !543, !545, !547, !549, !551, !555, !559, !563, !565, !567, !569, !573, !577, !581, !583, !585, !587, !589, !591, !593, !595, !597, !599, !601, !603, !605, !609, !613, !617, !619, !621, !623, !625, !629, !633, !635, !637, !639, !641, !643, !645, !649, !653, !655, !657, !659, !661, !665, !669, !673, !675, !677, !679, !681, !683, !685, !689, !693, !697, !699, !703, !707, !709, !711, !713, !715, !717, !719, !725, !730}
!71 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !72, entity: !73, file: !75, line: 58)
!72 = !DINamespace(name: "__gnu_debug", scope: null)
!73 = !DINamespace(name: "__debug", scope: !74)
!74 = !DINamespace(name: "std", scope: null)
!75 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/debug/debug.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!76 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !77, file: !82, line: 52)
!77 = !DISubprogram(name: "abs", scope: !78, file: !78, line: 848, type: !79, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!78 = !DIFile(filename: "/usr/include/stdlib.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!79 = !DISubroutineType(types: !80)
!80 = !{!81, !81}
!81 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!82 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/bits/std_abs.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!83 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !84, file: !86, line: 127)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !78, line: 63, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !78, line: 59, size: 64, align: 32, flags: DIFlagFwdDecl, identifier: "_ZTS5div_t")
!86 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/cstdlib", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!87 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !88, file: !86, line: 128)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !78, line: 71, baseType: !89)
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !78, line: 67, size: 128, flags: DIFlagTypePassByValue, elements: !90, identifier: "_ZTS6ldiv_t")
!90 = !{!91, !93}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !89, file: !78, line: 69, baseType: !92, size: 64)
!92 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !89, file: !78, line: 70, baseType: !92, size: 64, offset: 64)
!94 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !95, file: !86, line: 130)
!95 = !DISubprogram(name: "abort", scope: !78, file: !78, line: 598, type: !96, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!96 = !DISubroutineType(types: !97)
!97 = !{null}
!98 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !99, file: !86, line: 134)
!99 = !DISubprogram(name: "atexit", scope: !78, file: !78, line: 602, type: !100, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!100 = !DISubroutineType(types: !101)
!101 = !{!81, !102}
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!103 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !104, file: !86, line: 137)
!104 = !DISubprogram(name: "at_quick_exit", scope: !78, file: !78, line: 607, type: !100, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!105 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !106, file: !86, line: 140)
!106 = !DISubprogram(name: "atof", scope: !78, file: !78, line: 102, type: !107, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!107 = !DISubroutineType(types: !108)
!108 = !{!109, !110}
!109 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!111 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !112)
!112 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!113 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !114, file: !86, line: 141)
!114 = !DISubprogram(name: "atoi", scope: !78, file: !78, line: 105, type: !115, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!115 = !DISubroutineType(types: !116)
!116 = !{!81, !110}
!117 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !118, file: !86, line: 142)
!118 = !DISubprogram(name: "atol", scope: !78, file: !78, line: 108, type: !119, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!119 = !DISubroutineType(types: !120)
!120 = !{!92, !110}
!121 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !122, file: !86, line: 143)
!122 = !DISubprogram(name: "bsearch", scope: !78, file: !78, line: 828, type: !123, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!123 = !DISubroutineType(types: !124)
!124 = !{!125, !126, !126, !128, !128, !131}
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!127 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !129, line: 62, baseType: !130)
!129 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/lnx64/tools/clang-3.9-csynth/lib/clang/7.0.0/include/stddef.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!130 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "__compar_fn_t", file: !78, line: 816, baseType: !132)
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!133 = !DISubroutineType(types: !134)
!134 = !{!81, !126, !126}
!135 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !136, file: !86, line: 144)
!136 = !DISubprogram(name: "calloc", scope: !78, file: !78, line: 543, type: !137, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!137 = !DISubroutineType(types: !138)
!138 = !{!125, !128, !128}
!139 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !140, file: !86, line: 145)
!140 = !DISubprogram(name: "div", scope: !78, file: !78, line: 860, type: !141, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!141 = !DISubroutineType(types: !142)
!142 = !{!84, !81, !81}
!143 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !144, file: !86, line: 146)
!144 = !DISubprogram(name: "exit", scope: !78, file: !78, line: 624, type: !145, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !81}
!147 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !148, file: !86, line: 147)
!148 = !DISubprogram(name: "free", scope: !78, file: !78, line: 555, type: !149, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !125}
!151 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !152, file: !86, line: 148)
!152 = !DISubprogram(name: "getenv", scope: !78, file: !78, line: 641, type: !153, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!153 = !DISubroutineType(types: !154)
!154 = !{!155, !110}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !157, file: !86, line: 149)
!157 = !DISubprogram(name: "labs", scope: !78, file: !78, line: 849, type: !158, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!158 = !DISubroutineType(types: !159)
!159 = !{!92, !92}
!160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !161, file: !86, line: 150)
!161 = !DISubprogram(name: "ldiv", scope: !78, file: !78, line: 862, type: !162, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!162 = !DISubroutineType(types: !163)
!163 = !{!88, !92, !92}
!164 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !165, file: !86, line: 151)
!165 = !DISubprogram(name: "malloc", scope: !78, file: !78, line: 540, type: !166, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!166 = !DISubroutineType(types: !167)
!167 = !{!125, !128}
!168 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !169, file: !86, line: 153)
!169 = !DISubprogram(name: "mblen", scope: !78, file: !78, line: 930, type: !170, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!170 = !DISubroutineType(types: !171)
!171 = !{!81, !110, !128}
!172 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !173, file: !86, line: 154)
!173 = !DISubprogram(name: "mbstowcs", scope: !78, file: !78, line: 941, type: !174, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!174 = !DISubroutineType(types: !175)
!175 = !{!128, !176, !179, !128}
!176 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !177)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 64)
!178 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!179 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !110)
!180 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !181, file: !86, line: 155)
!181 = !DISubprogram(name: "mbtowc", scope: !78, file: !78, line: 933, type: !182, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!182 = !DISubroutineType(types: !183)
!183 = !{!81, !176, !179, !128}
!184 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !185, file: !86, line: 157)
!185 = !DISubprogram(name: "qsort", scope: !78, file: !78, line: 838, type: !186, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!186 = !DISubroutineType(types: !187)
!187 = !{null, !125, !128, !128, !131}
!188 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !189, file: !86, line: 160)
!189 = !DISubprogram(name: "quick_exit", scope: !78, file: !78, line: 630, type: !145, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !191, file: !86, line: 163)
!191 = !DISubprogram(name: "rand", scope: !78, file: !78, line: 454, type: !192, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!192 = !DISubroutineType(types: !193)
!193 = !{!81}
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !195, file: !86, line: 164)
!195 = !DISubprogram(name: "realloc", scope: !78, file: !78, line: 551, type: !196, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!196 = !DISubroutineType(types: !197)
!197 = !{!125, !125, !128}
!198 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !199, file: !86, line: 165)
!199 = !DISubprogram(name: "srand", scope: !78, file: !78, line: 456, type: !200, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !202}
!202 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!203 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !204, file: !86, line: 166)
!204 = !DISubprogram(name: "strtod", scope: !78, file: !78, line: 118, type: !205, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!205 = !DISubroutineType(types: !206)
!206 = !{!109, !179, !207}
!207 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !208)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!209 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !210, file: !86, line: 167)
!210 = !DISubprogram(name: "strtol", scope: !78, file: !78, line: 177, type: !211, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!211 = !DISubroutineType(types: !212)
!212 = !{!92, !179, !207, !81}
!213 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !214, file: !86, line: 168)
!214 = !DISubprogram(name: "strtoul", scope: !78, file: !78, line: 181, type: !215, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!215 = !DISubroutineType(types: !216)
!216 = !{!130, !179, !207, !81}
!217 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !218, file: !86, line: 169)
!218 = !DISubprogram(name: "system", scope: !78, file: !78, line: 791, type: !115, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!219 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !220, file: !86, line: 171)
!220 = !DISubprogram(name: "wcstombs", scope: !78, file: !78, line: 945, type: !221, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!221 = !DISubroutineType(types: !222)
!222 = !{!128, !223, !224, !128}
!223 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !155)
!224 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !225)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 64)
!226 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !178)
!227 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !228, file: !86, line: 172)
!228 = !DISubprogram(name: "wctomb", scope: !78, file: !78, line: 937, type: !229, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!229 = !DISubroutineType(types: !230)
!230 = !{!81, !155, !178}
!231 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !233, file: !86, line: 200)
!232 = !DINamespace(name: "__gnu_cxx", scope: null)
!233 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !78, line: 81, baseType: !234)
!234 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !78, line: 77, size: 128, flags: DIFlagTypePassByValue, elements: !235, identifier: "_ZTS7lldiv_t")
!235 = !{!236, !238}
!236 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !234, file: !78, line: 79, baseType: !237, size: 64)
!237 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !234, file: !78, line: 80, baseType: !237, size: 64, offset: 64)
!239 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !240, file: !86, line: 206)
!240 = !DISubprogram(name: "_Exit", scope: !78, file: !78, line: 636, type: !145, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!241 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !242, file: !86, line: 210)
!242 = !DISubprogram(name: "llabs", scope: !78, file: !78, line: 852, type: !243, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!243 = !DISubroutineType(types: !244)
!244 = !{!237, !237}
!245 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !246, file: !86, line: 216)
!246 = !DISubprogram(name: "lldiv", scope: !78, file: !78, line: 866, type: !247, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!247 = !DISubroutineType(types: !248)
!248 = !{!233, !237, !237}
!249 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !250, file: !86, line: 227)
!250 = !DISubprogram(name: "atoll", scope: !78, file: !78, line: 113, type: !251, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!251 = !DISubroutineType(types: !252)
!252 = !{!237, !110}
!253 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !254, file: !86, line: 228)
!254 = !DISubprogram(name: "strtoll", scope: !78, file: !78, line: 201, type: !255, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!255 = !DISubroutineType(types: !256)
!256 = !{!237, !179, !207, !81}
!257 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !258, file: !86, line: 229)
!258 = !DISubprogram(name: "strtoull", scope: !78, file: !78, line: 206, type: !259, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!259 = !DISubroutineType(types: !260)
!260 = !{!261, !179, !207, !81}
!261 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !263, file: !86, line: 231)
!263 = !DISubprogram(name: "strtof", scope: !78, file: !78, line: 124, type: !264, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!264 = !DISubroutineType(types: !265)
!265 = !{!63, !179, !207}
!266 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !232, entity: !267, file: !86, line: 232)
!267 = !DISubprogram(name: "strtold", scope: !78, file: !78, line: 127, type: !268, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!268 = !DISubroutineType(types: !269)
!269 = !{!270, !179, !207}
!270 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!271 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !233, file: !86, line: 240)
!272 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !240, file: !86, line: 242)
!273 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !242, file: !86, line: 244)
!274 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !275, file: !86, line: 245)
!275 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !232, file: !86, line: 213, type: !247, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!276 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !246, file: !86, line: 246)
!277 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !250, file: !86, line: 248)
!278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !263, file: !86, line: 249)
!279 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !254, file: !86, line: 250)
!280 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !258, file: !86, line: 251)
!281 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !267, file: !86, line: 252)
!282 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !283, file: !284, line: 57)
!283 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "exception_ptr", scope: !285, file: !284, line: 79, size: 64, flags: DIFlagTypePassByReference, elements: !286, identifier: "_ZTSNSt15__exception_ptr13exception_ptrE")
!284 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/bits/exception_ptr.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!285 = !DINamespace(name: "__exception_ptr", scope: !74)
!286 = !{!287, !288, !292, !295, !296, !301, !302, !306, !312, !316, !320, !323, !324, !327, !331}
!287 = !DIDerivedType(tag: DW_TAG_member, name: "_M_exception_object", scope: !283, file: !284, line: 81, baseType: !125, size: 64)
!288 = !DISubprogram(name: "exception_ptr", scope: !283, file: !284, line: 83, type: !289, isLocal: false, isDefinition: false, scopeLine: 83, flags: DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!289 = !DISubroutineType(types: !290)
!290 = !{null, !291, !125}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!292 = !DISubprogram(name: "_M_addref", linkageName: "_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv", scope: !283, file: !284, line: 85, type: !293, isLocal: false, isDefinition: false, scopeLine: 85, flags: DIFlagPrototyped, isOptimized: false)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !291}
!295 = !DISubprogram(name: "_M_release", linkageName: "_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv", scope: !283, file: !284, line: 86, type: !293, isLocal: false, isDefinition: false, scopeLine: 86, flags: DIFlagPrototyped, isOptimized: false)
!296 = !DISubprogram(name: "_M_get", linkageName: "_ZNKSt15__exception_ptr13exception_ptr6_M_getEv", scope: !283, file: !284, line: 88, type: !297, isLocal: false, isDefinition: false, scopeLine: 88, flags: DIFlagPrototyped, isOptimized: false)
!297 = !DISubroutineType(types: !298)
!298 = !{!125, !299}
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!300 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !283)
!301 = !DISubprogram(name: "exception_ptr", scope: !283, file: !284, line: 96, type: !293, isLocal: false, isDefinition: false, scopeLine: 96, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!302 = !DISubprogram(name: "exception_ptr", scope: !283, file: !284, line: 98, type: !303, isLocal: false, isDefinition: false, scopeLine: 98, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!303 = !DISubroutineType(types: !304)
!304 = !{null, !291, !305}
!305 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !300, size: 64)
!306 = !DISubprogram(name: "exception_ptr", scope: !283, file: !284, line: 101, type: !307, isLocal: false, isDefinition: false, scopeLine: 101, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!307 = !DISubroutineType(types: !308)
!308 = !{null, !291, !309}
!309 = !DIDerivedType(tag: DW_TAG_typedef, name: "nullptr_t", scope: !74, file: !310, line: 242, baseType: !311)
!310 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/x86_64-pc-linux-gnu/bits/c++config.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!311 = !DIBasicType(tag: DW_TAG_unspecified_type, name: "decltype(nullptr)")
!312 = !DISubprogram(name: "exception_ptr", scope: !283, file: !284, line: 105, type: !313, isLocal: false, isDefinition: false, scopeLine: 105, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!313 = !DISubroutineType(types: !314)
!314 = !{null, !291, !315}
!315 = !DIDerivedType(tag: DW_TAG_rvalue_reference_type, baseType: !283, size: 64)
!316 = !DISubprogram(name: "operator=", linkageName: "_ZNSt15__exception_ptr13exception_ptraSERKS0_", scope: !283, file: !284, line: 118, type: !317, isLocal: false, isDefinition: false, scopeLine: 118, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!317 = !DISubroutineType(types: !318)
!318 = !{!319, !291, !305}
!319 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !283, size: 64)
!320 = !DISubprogram(name: "operator=", linkageName: "_ZNSt15__exception_ptr13exception_ptraSEOS0_", scope: !283, file: !284, line: 122, type: !321, isLocal: false, isDefinition: false, scopeLine: 122, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!321 = !DISubroutineType(types: !322)
!322 = !{!319, !291, !315}
!323 = !DISubprogram(name: "~exception_ptr", scope: !283, file: !284, line: 129, type: !293, isLocal: false, isDefinition: false, scopeLine: 129, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!324 = !DISubprogram(name: "swap", linkageName: "_ZNSt15__exception_ptr13exception_ptr4swapERS0_", scope: !283, file: !284, line: 132, type: !325, isLocal: false, isDefinition: false, scopeLine: 132, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!325 = !DISubroutineType(types: !326)
!326 = !{null, !291, !319}
!327 = !DISubprogram(name: "operator bool", linkageName: "_ZNKSt15__exception_ptr13exception_ptrcvbEv", scope: !283, file: !284, line: 144, type: !328, isLocal: false, isDefinition: false, scopeLine: 144, flags: DIFlagPublic | DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!328 = !DISubroutineType(types: !329)
!329 = !{!330, !299}
!330 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!331 = !DISubprogram(name: "__cxa_exception_type", linkageName: "_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv", scope: !283, file: !284, line: 153, type: !332, isLocal: false, isDefinition: false, scopeLine: 153, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!332 = !DISubroutineType(types: !333)
!333 = !{!334, !299}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 64)
!335 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !336)
!336 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "type_info", scope: !74, file: !337, line: 88, size: 128, flags: DIFlagTypePassByReference, elements: !338, vtableHolder: !336, identifier: "_ZTSSt9type_info")
!337 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/typeinfo", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!338 = !{!339, !342, !343, !347, !351, !355, !356, !357, !361, !364, !365, !369, !376, !379, !383}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "_vptr$type_info", scope: !337, file: !337, baseType: !340, size: 64, flags: DIFlagArtificial)
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 64)
!341 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "__vtbl_ptr_type", baseType: !192, size: 64)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "__name", scope: !336, file: !337, line: 171, baseType: !110, size: 64, offset: 64, flags: DIFlagProtected)
!343 = !DISubprogram(name: "~type_info", scope: !336, file: !337, line: 95, type: !344, isLocal: false, isDefinition: false, scopeLine: 95, containingType: !336, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 0, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!344 = !DISubroutineType(types: !345)
!345 = !{null, !346}
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!347 = !DISubprogram(name: "name", linkageName: "_ZNKSt9type_info4nameEv", scope: !336, file: !337, line: 99, type: !348, isLocal: false, isDefinition: false, scopeLine: 99, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!348 = !DISubroutineType(types: !349)
!349 = !{!110, !350}
!350 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!351 = !DISubprogram(name: "before", linkageName: "_ZNKSt9type_info6beforeERKS_", scope: !336, file: !337, line: 115, type: !352, isLocal: false, isDefinition: false, scopeLine: 115, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!352 = !DISubroutineType(types: !353)
!353 = !{!330, !350, !354}
!354 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !335, size: 64)
!355 = !DISubprogram(name: "operator==", linkageName: "_ZNKSt9type_infoeqERKS_", scope: !336, file: !337, line: 120, type: !352, isLocal: false, isDefinition: false, scopeLine: 120, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!356 = !DISubprogram(name: "operator!=", linkageName: "_ZNKSt9type_infoneERKS_", scope: !336, file: !337, line: 136, type: !352, isLocal: false, isDefinition: false, scopeLine: 136, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!357 = !DISubprogram(name: "hash_code", linkageName: "_ZNKSt9type_info9hash_codeEv", scope: !336, file: !337, line: 140, type: !358, isLocal: false, isDefinition: false, scopeLine: 140, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!358 = !DISubroutineType(types: !359)
!359 = !{!360, !350}
!360 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", scope: !74, file: !310, line: 238, baseType: !130)
!361 = !DISubprogram(name: "__is_pointer_p", linkageName: "_ZNKSt9type_info14__is_pointer_pEv", scope: !336, file: !337, line: 152, type: !362, isLocal: false, isDefinition: false, scopeLine: 152, containingType: !336, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 2, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!362 = !DISubroutineType(types: !363)
!363 = !{!330, !350}
!364 = !DISubprogram(name: "__is_function_p", linkageName: "_ZNKSt9type_info15__is_function_pEv", scope: !336, file: !337, line: 155, type: !362, isLocal: false, isDefinition: false, scopeLine: 155, containingType: !336, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 3, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!365 = !DISubprogram(name: "__do_catch", linkageName: "_ZNKSt9type_info10__do_catchEPKS_PPvj", scope: !336, file: !337, line: 163, type: !366, isLocal: false, isDefinition: false, scopeLine: 163, containingType: !336, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 4, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!366 = !DISubroutineType(types: !367)
!367 = !{!330, !350, !334, !368, !202}
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 64)
!369 = !DISubprogram(name: "__do_upcast", linkageName: "_ZNKSt9type_info11__do_upcastEPKN10__cxxabiv117__class_type_infoEPPv", scope: !336, file: !337, line: 167, type: !370, isLocal: false, isDefinition: false, scopeLine: 167, containingType: !336, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 5, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!370 = !DISubroutineType(types: !371)
!371 = !{!330, !350, !372, !368}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !373, size: 64)
!373 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !374)
!374 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "__class_type_info", scope: !375, file: !337, line: 45, flags: DIFlagFwdDecl, identifier: "_ZTSN10__cxxabiv117__class_type_infoE")
!375 = !DINamespace(name: "__cxxabiv1", scope: null)
!376 = !DISubprogram(name: "type_info", scope: !336, file: !337, line: 173, type: !377, isLocal: false, isDefinition: false, scopeLine: 173, flags: DIFlagProtected | DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !346, !110}
!379 = !DISubprogram(name: "operator=", linkageName: "_ZNSt9type_infoaSERKS_", scope: !336, file: !337, line: 177, type: !380, isLocal: false, isDefinition: false, scopeLine: 177, flags: DIFlagPrototyped, isOptimized: false)
!380 = !DISubroutineType(types: !381)
!381 = !{!382, !346, !354}
!382 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !336, size: 64)
!383 = !DISubprogram(name: "type_info", scope: !336, file: !337, line: 178, type: !384, isLocal: false, isDefinition: false, scopeLine: 178, flags: DIFlagPrototyped, isOptimized: false)
!384 = !DISubroutineType(types: !385)
!385 = !{null, !346, !354}
!386 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !285, entity: !387, file: !284, line: 73)
!387 = !DISubprogram(name: "rethrow_exception", linkageName: "_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE", scope: !74, file: !284, line: 69, type: !388, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!388 = !DISubroutineType(types: !389)
!389 = !{null, !283}
!390 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !391, file: !395, line: 83)
!391 = !DISubprogram(name: "acos", scope: !392, file: !392, line: 53, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!392 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/mathcalls.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!393 = !DISubroutineType(types: !394)
!394 = !{!109, !109}
!395 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/cmath", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!396 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !397, file: !395, line: 102)
!397 = !DISubprogram(name: "asin", scope: !392, file: !392, line: 55, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!398 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !399, file: !395, line: 121)
!399 = !DISubprogram(name: "atan", scope: !392, file: !392, line: 57, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!400 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !401, file: !395, line: 140)
!401 = !DISubprogram(name: "atan2", scope: !392, file: !392, line: 59, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!402 = !DISubroutineType(types: !403)
!403 = !{!109, !109, !109}
!404 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !405, file: !395, line: 161)
!405 = !DISubprogram(name: "ceil", scope: !392, file: !392, line: 159, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!406 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !407, file: !395, line: 180)
!407 = !DISubprogram(name: "cos", scope: !392, file: !392, line: 62, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!408 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !409, file: !395, line: 199)
!409 = !DISubprogram(name: "cosh", scope: !392, file: !392, line: 71, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!410 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !411, file: !395, line: 218)
!411 = !DISubprogram(name: "exp", scope: !392, file: !392, line: 95, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!412 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !413, file: !395, line: 237)
!413 = !DISubprogram(name: "fabs", scope: !392, file: !392, line: 162, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!414 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !415, file: !395, line: 256)
!415 = !DISubprogram(name: "floor", scope: !392, file: !392, line: 165, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!416 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !417, file: !395, line: 275)
!417 = !DISubprogram(name: "fmod", scope: !392, file: !392, line: 168, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!418 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !419, file: !395, line: 296)
!419 = !DISubprogram(name: "frexp", scope: !392, file: !392, line: 98, type: !420, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!420 = !DISubroutineType(types: !421)
!421 = !{!109, !109, !422}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!423 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !424, file: !395, line: 315)
!424 = !DISubprogram(name: "ldexp", scope: !392, file: !392, line: 101, type: !425, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!425 = !DISubroutineType(types: !426)
!426 = !{!109, !109, !81}
!427 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !428, file: !395, line: 334)
!428 = !DISubprogram(name: "log", scope: !392, file: !392, line: 104, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!429 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !430, file: !395, line: 353)
!430 = !DISubprogram(name: "log10", scope: !392, file: !392, line: 107, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!431 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !432, file: !395, line: 372)
!432 = !DISubprogram(name: "modf", scope: !392, file: !392, line: 110, type: !433, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!433 = !DISubroutineType(types: !434)
!434 = !{!109, !109, !435}
!435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!436 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !437, file: !395, line: 384)
!437 = !DISubprogram(name: "pow", scope: !392, file: !392, line: 140, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!438 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !439, file: !395, line: 421)
!439 = !DISubprogram(name: "sin", scope: !392, file: !392, line: 64, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!440 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !441, file: !395, line: 440)
!441 = !DISubprogram(name: "sinh", scope: !392, file: !392, line: 73, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!442 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !443, file: !395, line: 459)
!443 = !DISubprogram(name: "sqrt", scope: !392, file: !392, line: 143, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!444 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !445, file: !395, line: 478)
!445 = !DISubprogram(name: "tan", scope: !392, file: !392, line: 66, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !447, file: !395, line: 497)
!447 = !DISubprogram(name: "tanh", scope: !392, file: !392, line: 75, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !449, file: !395, line: 1065)
!449 = !DIDerivedType(tag: DW_TAG_typedef, name: "double_t", file: !450, line: 164, baseType: !109)
!450 = !DIFile(filename: "/usr/include/math.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!451 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !452, file: !395, line: 1066)
!452 = !DIDerivedType(tag: DW_TAG_typedef, name: "float_t", file: !450, line: 163, baseType: !63)
!453 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !454, file: !395, line: 1069)
!454 = !DISubprogram(name: "acosh", scope: !392, file: !392, line: 85, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!455 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !456, file: !395, line: 1070)
!456 = !DISubprogram(name: "acoshf", scope: !392, file: !392, line: 85, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!457 = !DISubroutineType(types: !458)
!458 = !{!63, !63}
!459 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !460, file: !395, line: 1071)
!460 = !DISubprogram(name: "acoshl", scope: !392, file: !392, line: 85, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!461 = !DISubroutineType(types: !462)
!462 = !{!270, !270}
!463 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !464, file: !395, line: 1073)
!464 = !DISubprogram(name: "asinh", scope: !392, file: !392, line: 87, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!465 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !466, file: !395, line: 1074)
!466 = !DISubprogram(name: "asinhf", scope: !392, file: !392, line: 87, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!467 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !468, file: !395, line: 1075)
!468 = !DISubprogram(name: "asinhl", scope: !392, file: !392, line: 87, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!469 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !470, file: !395, line: 1077)
!470 = !DISubprogram(name: "atanh", scope: !392, file: !392, line: 89, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!471 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !472, file: !395, line: 1078)
!472 = !DISubprogram(name: "atanhf", scope: !392, file: !392, line: 89, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!473 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !474, file: !395, line: 1079)
!474 = !DISubprogram(name: "atanhl", scope: !392, file: !392, line: 89, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!475 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !476, file: !395, line: 1081)
!476 = !DISubprogram(name: "cbrt", scope: !392, file: !392, line: 152, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!477 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !478, file: !395, line: 1082)
!478 = !DISubprogram(name: "cbrtf", scope: !392, file: !392, line: 152, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !480, file: !395, line: 1083)
!480 = !DISubprogram(name: "cbrtl", scope: !392, file: !392, line: 152, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !482, file: !395, line: 1085)
!482 = !DISubprogram(name: "copysign", scope: !392, file: !392, line: 198, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !484, file: !395, line: 1086)
!484 = !DISubprogram(name: "copysignf", scope: !392, file: !392, line: 198, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!485 = !DISubroutineType(types: !486)
!486 = !{!63, !63, !63}
!487 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !488, file: !395, line: 1087)
!488 = !DISubprogram(name: "copysignl", scope: !392, file: !392, line: 198, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!489 = !DISubroutineType(types: !490)
!490 = !{!270, !270, !270}
!491 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !492, file: !395, line: 1089)
!492 = !DISubprogram(name: "erf", scope: !392, file: !392, line: 231, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!493 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !494, file: !395, line: 1090)
!494 = !DISubprogram(name: "erff", scope: !392, file: !392, line: 231, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!495 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !496, file: !395, line: 1091)
!496 = !DISubprogram(name: "erfl", scope: !392, file: !392, line: 231, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!497 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !498, file: !395, line: 1093)
!498 = !DISubprogram(name: "erfc", scope: !392, file: !392, line: 232, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!499 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !500, file: !395, line: 1094)
!500 = !DISubprogram(name: "erfcf", scope: !392, file: !392, line: 232, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!501 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !502, file: !395, line: 1095)
!502 = !DISubprogram(name: "erfcl", scope: !392, file: !392, line: 232, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!503 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !504, file: !395, line: 1097)
!504 = !DISubprogram(name: "exp2", scope: !392, file: !392, line: 130, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!505 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !506, file: !395, line: 1098)
!506 = !DISubprogram(name: "exp2f", scope: !392, file: !392, line: 130, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!507 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !508, file: !395, line: 1099)
!508 = !DISubprogram(name: "exp2l", scope: !392, file: !392, line: 130, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!509 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !510, file: !395, line: 1101)
!510 = !DISubprogram(name: "expm1", scope: !392, file: !392, line: 119, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!511 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !512, file: !395, line: 1102)
!512 = !DISubprogram(name: "expm1f", scope: !392, file: !392, line: 119, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!513 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !514, file: !395, line: 1103)
!514 = !DISubprogram(name: "expm1l", scope: !392, file: !392, line: 119, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!515 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !516, file: !395, line: 1105)
!516 = !DISubprogram(name: "fdim", scope: !392, file: !392, line: 329, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!517 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !518, file: !395, line: 1106)
!518 = !DISubprogram(name: "fdimf", scope: !392, file: !392, line: 329, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!519 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !520, file: !395, line: 1107)
!520 = !DISubprogram(name: "fdiml", scope: !392, file: !392, line: 329, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!521 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !522, file: !395, line: 1109)
!522 = !DISubprogram(name: "fma", scope: !392, file: !392, line: 340, type: !523, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!523 = !DISubroutineType(types: !524)
!524 = !{!109, !109, !109, !109}
!525 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !526, file: !395, line: 1110)
!526 = !DISubprogram(name: "fmaf", scope: !392, file: !392, line: 340, type: !527, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!527 = !DISubroutineType(types: !528)
!528 = !{!63, !63, !63, !63}
!529 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !530, file: !395, line: 1111)
!530 = !DISubprogram(name: "fmal", scope: !392, file: !392, line: 340, type: !531, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!531 = !DISubroutineType(types: !532)
!532 = !{!270, !270, !270, !270}
!533 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !534, file: !395, line: 1113)
!534 = !DISubprogram(name: "fmax", scope: !392, file: !392, line: 333, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!535 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !536, file: !395, line: 1114)
!536 = !DISubprogram(name: "fmaxf", scope: !392, file: !392, line: 333, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!537 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !538, file: !395, line: 1115)
!538 = !DISubprogram(name: "fmaxl", scope: !392, file: !392, line: 333, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!539 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !540, file: !395, line: 1117)
!540 = !DISubprogram(name: "fmin", scope: !392, file: !392, line: 336, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!541 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !542, file: !395, line: 1118)
!542 = !DISubprogram(name: "fminf", scope: !392, file: !392, line: 336, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!543 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !544, file: !395, line: 1119)
!544 = !DISubprogram(name: "fminl", scope: !392, file: !392, line: 336, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!545 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !546, file: !395, line: 1121)
!546 = !DISubprogram(name: "hypot", scope: !392, file: !392, line: 147, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!547 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !548, file: !395, line: 1122)
!548 = !DISubprogram(name: "hypotf", scope: !392, file: !392, line: 147, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!549 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !550, file: !395, line: 1123)
!550 = !DISubprogram(name: "hypotl", scope: !392, file: !392, line: 147, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!551 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !552, file: !395, line: 1125)
!552 = !DISubprogram(name: "ilogb", scope: !392, file: !392, line: 283, type: !553, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!553 = !DISubroutineType(types: !554)
!554 = !{!81, !109}
!555 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !556, file: !395, line: 1126)
!556 = !DISubprogram(name: "ilogbf", scope: !392, file: !392, line: 283, type: !557, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!557 = !DISubroutineType(types: !558)
!558 = !{!81, !63}
!559 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !560, file: !395, line: 1127)
!560 = !DISubprogram(name: "ilogbl", scope: !392, file: !392, line: 283, type: !561, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!561 = !DISubroutineType(types: !562)
!562 = !{!81, !270}
!563 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !564, file: !395, line: 1129)
!564 = !DISubprogram(name: "lgamma", scope: !392, file: !392, line: 233, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!565 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !566, file: !395, line: 1130)
!566 = !DISubprogram(name: "lgammaf", scope: !392, file: !392, line: 233, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!567 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !568, file: !395, line: 1131)
!568 = !DISubprogram(name: "lgammal", scope: !392, file: !392, line: 233, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!569 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !570, file: !395, line: 1134)
!570 = !DISubprogram(name: "llrint", scope: !392, file: !392, line: 319, type: !571, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!571 = !DISubroutineType(types: !572)
!572 = !{!237, !109}
!573 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !574, file: !395, line: 1135)
!574 = !DISubprogram(name: "llrintf", scope: !392, file: !392, line: 319, type: !575, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!575 = !DISubroutineType(types: !576)
!576 = !{!237, !63}
!577 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !578, file: !395, line: 1136)
!578 = !DISubprogram(name: "llrintl", scope: !392, file: !392, line: 319, type: !579, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!579 = !DISubroutineType(types: !580)
!580 = !{!237, !270}
!581 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !582, file: !395, line: 1138)
!582 = !DISubprogram(name: "llround", scope: !392, file: !392, line: 325, type: !571, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!583 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !584, file: !395, line: 1139)
!584 = !DISubprogram(name: "llroundf", scope: !392, file: !392, line: 325, type: !575, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!585 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !586, file: !395, line: 1140)
!586 = !DISubprogram(name: "llroundl", scope: !392, file: !392, line: 325, type: !579, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!587 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !588, file: !395, line: 1143)
!588 = !DISubprogram(name: "log1p", scope: !392, file: !392, line: 122, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!589 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !590, file: !395, line: 1144)
!590 = !DISubprogram(name: "log1pf", scope: !392, file: !392, line: 122, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!591 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !592, file: !395, line: 1145)
!592 = !DISubprogram(name: "log1pl", scope: !392, file: !392, line: 122, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!593 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !594, file: !395, line: 1147)
!594 = !DISubprogram(name: "log2", scope: !392, file: !392, line: 133, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!595 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !596, file: !395, line: 1148)
!596 = !DISubprogram(name: "log2f", scope: !392, file: !392, line: 133, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!597 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !598, file: !395, line: 1149)
!598 = !DISubprogram(name: "log2l", scope: !392, file: !392, line: 133, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!599 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !600, file: !395, line: 1151)
!600 = !DISubprogram(name: "logb", scope: !392, file: !392, line: 125, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!601 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !602, file: !395, line: 1152)
!602 = !DISubprogram(name: "logbf", scope: !392, file: !392, line: 125, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!603 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !604, file: !395, line: 1153)
!604 = !DISubprogram(name: "logbl", scope: !392, file: !392, line: 125, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!605 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !606, file: !395, line: 1155)
!606 = !DISubprogram(name: "lrint", scope: !392, file: !392, line: 317, type: !607, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!607 = !DISubroutineType(types: !608)
!608 = !{!92, !109}
!609 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !610, file: !395, line: 1156)
!610 = !DISubprogram(name: "lrintf", scope: !392, file: !392, line: 317, type: !611, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!611 = !DISubroutineType(types: !612)
!612 = !{!92, !63}
!613 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !614, file: !395, line: 1157)
!614 = !DISubprogram(name: "lrintl", scope: !392, file: !392, line: 317, type: !615, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!615 = !DISubroutineType(types: !616)
!616 = !{!92, !270}
!617 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !618, file: !395, line: 1159)
!618 = !DISubprogram(name: "lround", scope: !392, file: !392, line: 323, type: !607, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!619 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !620, file: !395, line: 1160)
!620 = !DISubprogram(name: "lroundf", scope: !392, file: !392, line: 323, type: !611, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!621 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !622, file: !395, line: 1161)
!622 = !DISubprogram(name: "lroundl", scope: !392, file: !392, line: 323, type: !615, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!623 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !624, file: !395, line: 1163)
!624 = !DISubprogram(name: "nan", scope: !392, file: !392, line: 203, type: !107, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!625 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !626, file: !395, line: 1164)
!626 = !DISubprogram(name: "nanf", scope: !392, file: !392, line: 203, type: !627, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!627 = !DISubroutineType(types: !628)
!628 = !{!63, !110}
!629 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !630, file: !395, line: 1165)
!630 = !DISubprogram(name: "nanl", scope: !392, file: !392, line: 203, type: !631, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!631 = !DISubroutineType(types: !632)
!632 = !{!270, !110}
!633 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !634, file: !395, line: 1167)
!634 = !DISubprogram(name: "nearbyint", scope: !392, file: !392, line: 297, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!635 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !636, file: !395, line: 1168)
!636 = !DISubprogram(name: "nearbyintf", scope: !392, file: !392, line: 297, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!637 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !638, file: !395, line: 1169)
!638 = !DISubprogram(name: "nearbyintl", scope: !392, file: !392, line: 297, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!639 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !640, file: !395, line: 1171)
!640 = !DISubprogram(name: "nextafter", scope: !392, file: !392, line: 262, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!641 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !642, file: !395, line: 1172)
!642 = !DISubprogram(name: "nextafterf", scope: !392, file: !392, line: 262, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!643 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !644, file: !395, line: 1173)
!644 = !DISubprogram(name: "nextafterl", scope: !392, file: !392, line: 262, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!645 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !646, file: !395, line: 1175)
!646 = !DISubprogram(name: "nexttoward", scope: !392, file: !392, line: 264, type: !647, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!647 = !DISubroutineType(types: !648)
!648 = !{!109, !109, !270}
!649 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !650, file: !395, line: 1176)
!650 = !DISubprogram(name: "nexttowardf", scope: !392, file: !392, line: 264, type: !651, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!651 = !DISubroutineType(types: !652)
!652 = !{!63, !63, !270}
!653 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !654, file: !395, line: 1177)
!654 = !DISubprogram(name: "nexttowardl", scope: !392, file: !392, line: 264, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!655 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !656, file: !395, line: 1179)
!656 = !DISubprogram(name: "remainder", scope: !392, file: !392, line: 275, type: !402, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!657 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !658, file: !395, line: 1180)
!658 = !DISubprogram(name: "remainderf", scope: !392, file: !392, line: 275, type: !485, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!659 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !660, file: !395, line: 1181)
!660 = !DISubprogram(name: "remainderl", scope: !392, file: !392, line: 275, type: !489, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!661 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !662, file: !395, line: 1183)
!662 = !DISubprogram(name: "remquo", scope: !392, file: !392, line: 310, type: !663, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!663 = !DISubroutineType(types: !664)
!664 = !{!109, !109, !109, !422}
!665 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !666, file: !395, line: 1184)
!666 = !DISubprogram(name: "remquof", scope: !392, file: !392, line: 310, type: !667, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!667 = !DISubroutineType(types: !668)
!668 = !{!63, !63, !63, !422}
!669 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !670, file: !395, line: 1185)
!670 = !DISubprogram(name: "remquol", scope: !392, file: !392, line: 310, type: !671, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!671 = !DISubroutineType(types: !672)
!672 = !{!270, !270, !270, !422}
!673 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !674, file: !395, line: 1187)
!674 = !DISubprogram(name: "rint", scope: !392, file: !392, line: 259, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!675 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !676, file: !395, line: 1188)
!676 = !DISubprogram(name: "rintf", scope: !392, file: !392, line: 259, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!677 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !678, file: !395, line: 1189)
!678 = !DISubprogram(name: "rintl", scope: !392, file: !392, line: 259, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!679 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !680, file: !395, line: 1191)
!680 = !DISubprogram(name: "round", scope: !392, file: !392, line: 301, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!681 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !682, file: !395, line: 1192)
!682 = !DISubprogram(name: "roundf", scope: !392, file: !392, line: 301, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!683 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !684, file: !395, line: 1193)
!684 = !DISubprogram(name: "roundl", scope: !392, file: !392, line: 301, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!685 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !686, file: !395, line: 1195)
!686 = !DISubprogram(name: "scalbln", scope: !392, file: !392, line: 293, type: !687, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!687 = !DISubroutineType(types: !688)
!688 = !{!109, !109, !92}
!689 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !690, file: !395, line: 1196)
!690 = !DISubprogram(name: "scalblnf", scope: !392, file: !392, line: 293, type: !691, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!691 = !DISubroutineType(types: !692)
!692 = !{!63, !63, !92}
!693 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !694, file: !395, line: 1197)
!694 = !DISubprogram(name: "scalblnl", scope: !392, file: !392, line: 293, type: !695, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!695 = !DISubroutineType(types: !696)
!696 = !{!270, !270, !92}
!697 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !698, file: !395, line: 1199)
!698 = !DISubprogram(name: "scalbn", scope: !392, file: !392, line: 279, type: !425, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!699 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !700, file: !395, line: 1200)
!700 = !DISubprogram(name: "scalbnf", scope: !392, file: !392, line: 279, type: !701, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!701 = !DISubroutineType(types: !702)
!702 = !{!63, !63, !81}
!703 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !704, file: !395, line: 1201)
!704 = !DISubprogram(name: "scalbnl", scope: !392, file: !392, line: 279, type: !705, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!705 = !DISubroutineType(types: !706)
!706 = !{!270, !270, !81}
!707 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !708, file: !395, line: 1203)
!708 = !DISubprogram(name: "tgamma", scope: !392, file: !392, line: 238, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!709 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !710, file: !395, line: 1204)
!710 = !DISubprogram(name: "tgammaf", scope: !392, file: !392, line: 238, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!711 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !712, file: !395, line: 1205)
!712 = !DISubprogram(name: "tgammal", scope: !392, file: !392, line: 238, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!713 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !714, file: !395, line: 1207)
!714 = !DISubprogram(name: "trunc", scope: !392, file: !392, line: 305, type: !393, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!715 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !716, file: !395, line: 1208)
!716 = !DISubprogram(name: "truncf", scope: !392, file: !392, line: 305, type: !457, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!717 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !74, entity: !718, file: !395, line: 1209)
!718 = !DISubprogram(name: "truncl", scope: !392, file: !392, line: 305, type: !461, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!719 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !68, entity: !720, file: !724, line: 38)
!720 = !DISubprogram(name: "abs", linkageName: "_ZSt3absg", scope: !74, file: !82, line: 102, type: !721, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!721 = !DISubroutineType(types: !722)
!722 = !{!723, !723}
!723 = !DIBasicType(name: "__float128", size: 128, encoding: DW_ATE_float)
!724 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/math.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/trmm")
!725 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !68, entity: !726, file: !724, line: 54)
!726 = !DISubprogram(name: "modf", linkageName: "_ZSt4modfePe", scope: !74, file: !395, line: 380, type: !727, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!727 = !DISubroutineType(types: !728)
!728 = !{!270, !270, !729}
!729 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 64)
!730 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !68, entity: !74, file: !60, line: 18)
!731 = !DILocation(line: 33, column: 9, scope: !59)
!732 = !DILocation(line: 38, column: 9, scope: !59)
!733 = !DILocation(line: 37, column: 9, scope: !59)
