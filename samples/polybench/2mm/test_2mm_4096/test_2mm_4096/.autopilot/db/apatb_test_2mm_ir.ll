; ModuleID = '/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm/test_2mm_4096/test_2mm_4096/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

; Function Attrs: inaccessiblememonly nounwind
declare void @llvm.sideeffect() #0

; Function Attrs: noinline
define void @apatb_test_2mm_ir(float %v0, float %v1, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v2, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v3, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v4, [4096 x float]* noalias nonnull "fpga.decayed.dim.hint"="4096" %v5) local_unnamed_addr #1 {
entry:
  %malloccall_0_0 = call i8* @malloc(i64 4194304)
  %malloccall_0_1 = call i8* @malloc(i64 4194304)
  %malloccall_0_2 = call i8* @malloc(i64 4194304)
  %malloccall_0_3 = call i8* @malloc(i64 4194304)
  %malloccall_1_0 = call i8* @malloc(i64 4194304)
  %malloccall_1_1 = call i8* @malloc(i64 4194304)
  %malloccall_1_2 = call i8* @malloc(i64 4194304)
  %malloccall_1_3 = call i8* @malloc(i64 4194304)
  %malloccall_2_0 = call i8* @malloc(i64 4194304)
  %malloccall_2_1 = call i8* @malloc(i64 4194304)
  %malloccall_2_2 = call i8* @malloc(i64 4194304)
  %malloccall_2_3 = call i8* @malloc(i64 4194304)
  %malloccall_3_0 = call i8* @malloc(i64 4194304)
  %malloccall_3_1 = call i8* @malloc(i64 4194304)
  %malloccall_3_2 = call i8* @malloc(i64 4194304)
  %malloccall_3_3 = call i8* @malloc(i64 4194304)
  %v2_copy_0_0 = bitcast i8* %malloccall_0_0 to [1024 x [1024 x float]]*
  %v2_copy_0_1 = bitcast i8* %malloccall_0_1 to [1024 x [1024 x float]]*
  %v2_copy_0_2 = bitcast i8* %malloccall_0_2 to [1024 x [1024 x float]]*
  %v2_copy_0_3 = bitcast i8* %malloccall_0_3 to [1024 x [1024 x float]]*
  %v2_copy_1_0 = bitcast i8* %malloccall_1_0 to [1024 x [1024 x float]]*
  %v2_copy_1_1 = bitcast i8* %malloccall_1_1 to [1024 x [1024 x float]]*
  %v2_copy_1_2 = bitcast i8* %malloccall_1_2 to [1024 x [1024 x float]]*
  %v2_copy_1_3 = bitcast i8* %malloccall_1_3 to [1024 x [1024 x float]]*
  %v2_copy_2_0 = bitcast i8* %malloccall_2_0 to [1024 x [1024 x float]]*
  %v2_copy_2_1 = bitcast i8* %malloccall_2_1 to [1024 x [1024 x float]]*
  %v2_copy_2_2 = bitcast i8* %malloccall_2_2 to [1024 x [1024 x float]]*
  %v2_copy_2_3 = bitcast i8* %malloccall_2_3 to [1024 x [1024 x float]]*
  %v2_copy_3_0 = bitcast i8* %malloccall_3_0 to [1024 x [1024 x float]]*
  %v2_copy_3_1 = bitcast i8* %malloccall_3_1 to [1024 x [1024 x float]]*
  %v2_copy_3_2 = bitcast i8* %malloccall_3_2 to [1024 x [1024 x float]]*
  %v2_copy_3_3 = bitcast i8* %malloccall_3_3 to [1024 x [1024 x float]]*
  %malloccall1_0 = call i8* @malloc(i64 8388608)
  %malloccall1_1 = call i8* @malloc(i64 8388608)
  %malloccall1_2 = call i8* @malloc(i64 8388608)
  %malloccall1_3 = call i8* @malloc(i64 8388608)
  %malloccall1_4 = call i8* @malloc(i64 8388608)
  %malloccall1_5 = call i8* @malloc(i64 8388608)
  %malloccall1_6 = call i8* @malloc(i64 8388608)
  %malloccall1_7 = call i8* @malloc(i64 8388608)
  %v3_copy_0 = bitcast i8* %malloccall1_0 to [512 x [4096 x float]]*
  %v3_copy_1 = bitcast i8* %malloccall1_1 to [512 x [4096 x float]]*
  %v3_copy_2 = bitcast i8* %malloccall1_2 to [512 x [4096 x float]]*
  %v3_copy_3 = bitcast i8* %malloccall1_3 to [512 x [4096 x float]]*
  %v3_copy_4 = bitcast i8* %malloccall1_4 to [512 x [4096 x float]]*
  %v3_copy_5 = bitcast i8* %malloccall1_5 to [512 x [4096 x float]]*
  %v3_copy_6 = bitcast i8* %malloccall1_6 to [512 x [4096 x float]]*
  %v3_copy_7 = bitcast i8* %malloccall1_7 to [512 x [4096 x float]]*
  %malloccall2_0 = call i8* @malloc(i64 4194304)
  %malloccall2_1 = call i8* @malloc(i64 4194304)
  %malloccall2_2 = call i8* @malloc(i64 4194304)
  %malloccall2_3 = call i8* @malloc(i64 4194304)
  %malloccall2_4 = call i8* @malloc(i64 4194304)
  %malloccall2_5 = call i8* @malloc(i64 4194304)
  %malloccall2_6 = call i8* @malloc(i64 4194304)
  %malloccall2_7 = call i8* @malloc(i64 4194304)
  %malloccall2_8 = call i8* @malloc(i64 4194304)
  %malloccall2_9 = call i8* @malloc(i64 4194304)
  %malloccall2_10 = call i8* @malloc(i64 4194304)
  %malloccall2_11 = call i8* @malloc(i64 4194304)
  %malloccall2_12 = call i8* @malloc(i64 4194304)
  %malloccall2_13 = call i8* @malloc(i64 4194304)
  %malloccall2_14 = call i8* @malloc(i64 4194304)
  %malloccall2_15 = call i8* @malloc(i64 4194304)
  %v4_copy_0 = bitcast i8* %malloccall2_0 to [4096 x [256 x float]]*
  %v4_copy_1 = bitcast i8* %malloccall2_1 to [4096 x [256 x float]]*
  %v4_copy_2 = bitcast i8* %malloccall2_2 to [4096 x [256 x float]]*
  %v4_copy_3 = bitcast i8* %malloccall2_3 to [4096 x [256 x float]]*
  %v4_copy_4 = bitcast i8* %malloccall2_4 to [4096 x [256 x float]]*
  %v4_copy_5 = bitcast i8* %malloccall2_5 to [4096 x [256 x float]]*
  %v4_copy_6 = bitcast i8* %malloccall2_6 to [4096 x [256 x float]]*
  %v4_copy_7 = bitcast i8* %malloccall2_7 to [4096 x [256 x float]]*
  %v4_copy_8 = bitcast i8* %malloccall2_8 to [4096 x [256 x float]]*
  %v4_copy_9 = bitcast i8* %malloccall2_9 to [4096 x [256 x float]]*
  %v4_copy_10 = bitcast i8* %malloccall2_10 to [4096 x [256 x float]]*
  %v4_copy_11 = bitcast i8* %malloccall2_11 to [4096 x [256 x float]]*
  %v4_copy_12 = bitcast i8* %malloccall2_12 to [4096 x [256 x float]]*
  %v4_copy_13 = bitcast i8* %malloccall2_13 to [4096 x [256 x float]]*
  %v4_copy_14 = bitcast i8* %malloccall2_14 to [4096 x [256 x float]]*
  %v4_copy_15 = bitcast i8* %malloccall2_15 to [4096 x [256 x float]]*
  %malloccall3_0_0 = call i8* @malloc(i64 2097152)
  %malloccall3_0_1 = call i8* @malloc(i64 2097152)
  %malloccall3_0_2 = call i8* @malloc(i64 2097152)
  %malloccall3_0_3 = call i8* @malloc(i64 2097152)
  %malloccall3_1_0 = call i8* @malloc(i64 2097152)
  %malloccall3_1_1 = call i8* @malloc(i64 2097152)
  %malloccall3_1_2 = call i8* @malloc(i64 2097152)
  %malloccall3_1_3 = call i8* @malloc(i64 2097152)
  %malloccall3_2_0 = call i8* @malloc(i64 2097152)
  %malloccall3_2_1 = call i8* @malloc(i64 2097152)
  %malloccall3_2_2 = call i8* @malloc(i64 2097152)
  %malloccall3_2_3 = call i8* @malloc(i64 2097152)
  %malloccall3_3_0 = call i8* @malloc(i64 2097152)
  %malloccall3_3_1 = call i8* @malloc(i64 2097152)
  %malloccall3_3_2 = call i8* @malloc(i64 2097152)
  %malloccall3_3_3 = call i8* @malloc(i64 2097152)
  %malloccall3_4_0 = call i8* @malloc(i64 2097152)
  %malloccall3_4_1 = call i8* @malloc(i64 2097152)
  %malloccall3_4_2 = call i8* @malloc(i64 2097152)
  %malloccall3_4_3 = call i8* @malloc(i64 2097152)
  %malloccall3_5_0 = call i8* @malloc(i64 2097152)
  %malloccall3_5_1 = call i8* @malloc(i64 2097152)
  %malloccall3_5_2 = call i8* @malloc(i64 2097152)
  %malloccall3_5_3 = call i8* @malloc(i64 2097152)
  %malloccall3_6_0 = call i8* @malloc(i64 2097152)
  %malloccall3_6_1 = call i8* @malloc(i64 2097152)
  %malloccall3_6_2 = call i8* @malloc(i64 2097152)
  %malloccall3_6_3 = call i8* @malloc(i64 2097152)
  %malloccall3_7_0 = call i8* @malloc(i64 2097152)
  %malloccall3_7_1 = call i8* @malloc(i64 2097152)
  %malloccall3_7_2 = call i8* @malloc(i64 2097152)
  %malloccall3_7_3 = call i8* @malloc(i64 2097152)
  %v5_copy_0_0 = bitcast i8* %malloccall3_0_0 to [512 x [1024 x float]]*
  %v5_copy_0_1 = bitcast i8* %malloccall3_0_1 to [512 x [1024 x float]]*
  %v5_copy_0_2 = bitcast i8* %malloccall3_0_2 to [512 x [1024 x float]]*
  %v5_copy_0_3 = bitcast i8* %malloccall3_0_3 to [512 x [1024 x float]]*
  %v5_copy_1_0 = bitcast i8* %malloccall3_1_0 to [512 x [1024 x float]]*
  %v5_copy_1_1 = bitcast i8* %malloccall3_1_1 to [512 x [1024 x float]]*
  %v5_copy_1_2 = bitcast i8* %malloccall3_1_2 to [512 x [1024 x float]]*
  %v5_copy_1_3 = bitcast i8* %malloccall3_1_3 to [512 x [1024 x float]]*
  %v5_copy_2_0 = bitcast i8* %malloccall3_2_0 to [512 x [1024 x float]]*
  %v5_copy_2_1 = bitcast i8* %malloccall3_2_1 to [512 x [1024 x float]]*
  %v5_copy_2_2 = bitcast i8* %malloccall3_2_2 to [512 x [1024 x float]]*
  %v5_copy_2_3 = bitcast i8* %malloccall3_2_3 to [512 x [1024 x float]]*
  %v5_copy_3_0 = bitcast i8* %malloccall3_3_0 to [512 x [1024 x float]]*
  %v5_copy_3_1 = bitcast i8* %malloccall3_3_1 to [512 x [1024 x float]]*
  %v5_copy_3_2 = bitcast i8* %malloccall3_3_2 to [512 x [1024 x float]]*
  %v5_copy_3_3 = bitcast i8* %malloccall3_3_3 to [512 x [1024 x float]]*
  %v5_copy_4_0 = bitcast i8* %malloccall3_4_0 to [512 x [1024 x float]]*
  %v5_copy_4_1 = bitcast i8* %malloccall3_4_1 to [512 x [1024 x float]]*
  %v5_copy_4_2 = bitcast i8* %malloccall3_4_2 to [512 x [1024 x float]]*
  %v5_copy_4_3 = bitcast i8* %malloccall3_4_3 to [512 x [1024 x float]]*
  %v5_copy_5_0 = bitcast i8* %malloccall3_5_0 to [512 x [1024 x float]]*
  %v5_copy_5_1 = bitcast i8* %malloccall3_5_1 to [512 x [1024 x float]]*
  %v5_copy_5_2 = bitcast i8* %malloccall3_5_2 to [512 x [1024 x float]]*
  %v5_copy_5_3 = bitcast i8* %malloccall3_5_3 to [512 x [1024 x float]]*
  %v5_copy_6_0 = bitcast i8* %malloccall3_6_0 to [512 x [1024 x float]]*
  %v5_copy_6_1 = bitcast i8* %malloccall3_6_1 to [512 x [1024 x float]]*
  %v5_copy_6_2 = bitcast i8* %malloccall3_6_2 to [512 x [1024 x float]]*
  %v5_copy_6_3 = bitcast i8* %malloccall3_6_3 to [512 x [1024 x float]]*
  %v5_copy_7_0 = bitcast i8* %malloccall3_7_0 to [512 x [1024 x float]]*
  %v5_copy_7_1 = bitcast i8* %malloccall3_7_1 to [512 x [1024 x float]]*
  %v5_copy_7_2 = bitcast i8* %malloccall3_7_2 to [512 x [1024 x float]]*
  %v5_copy_7_3 = bitcast i8* %malloccall3_7_3 to [512 x [1024 x float]]*
  %0 = bitcast [4096 x float]* %v2 to [4096 x [4096 x float]]*
  %1 = bitcast [4096 x float]* %v3 to [4096 x [4096 x float]]*
  %2 = bitcast [4096 x float]* %v4 to [4096 x [4096 x float]]*
  %3 = bitcast [4096 x float]* %v5 to [4096 x [4096 x float]]*
  call void @copy_in([4096 x [4096 x float]]* nonnull %0, [1024 x [1024 x float]]* %v2_copy_0_0, [1024 x [1024 x float]]* %v2_copy_0_1, [1024 x [1024 x float]]* %v2_copy_0_2, [1024 x [1024 x float]]* %v2_copy_0_3, [1024 x [1024 x float]]* %v2_copy_1_0, [1024 x [1024 x float]]* %v2_copy_1_1, [1024 x [1024 x float]]* %v2_copy_1_2, [1024 x [1024 x float]]* %v2_copy_1_3, [1024 x [1024 x float]]* %v2_copy_2_0, [1024 x [1024 x float]]* %v2_copy_2_1, [1024 x [1024 x float]]* %v2_copy_2_2, [1024 x [1024 x float]]* %v2_copy_2_3, [1024 x [1024 x float]]* %v2_copy_3_0, [1024 x [1024 x float]]* %v2_copy_3_1, [1024 x [1024 x float]]* %v2_copy_3_2, [1024 x [1024 x float]]* %v2_copy_3_3, [4096 x [4096 x float]]* nonnull %1, [512 x [4096 x float]]* %v3_copy_0, [512 x [4096 x float]]* %v3_copy_1, [512 x [4096 x float]]* %v3_copy_2, [512 x [4096 x float]]* %v3_copy_3, [512 x [4096 x float]]* %v3_copy_4, [512 x [4096 x float]]* %v3_copy_5, [512 x [4096 x float]]* %v3_copy_6, [512 x [4096 x float]]* %v3_copy_7, [4096 x [4096 x float]]* nonnull %2, [4096 x [256 x float]]* %v4_copy_0, [4096 x [256 x float]]* %v4_copy_1, [4096 x [256 x float]]* %v4_copy_2, [4096 x [256 x float]]* %v4_copy_3, [4096 x [256 x float]]* %v4_copy_4, [4096 x [256 x float]]* %v4_copy_5, [4096 x [256 x float]]* %v4_copy_6, [4096 x [256 x float]]* %v4_copy_7, [4096 x [256 x float]]* %v4_copy_8, [4096 x [256 x float]]* %v4_copy_9, [4096 x [256 x float]]* %v4_copy_10, [4096 x [256 x float]]* %v4_copy_11, [4096 x [256 x float]]* %v4_copy_12, [4096 x [256 x float]]* %v4_copy_13, [4096 x [256 x float]]* %v4_copy_14, [4096 x [256 x float]]* %v4_copy_15, [4096 x [4096 x float]]* nonnull %3, [512 x [1024 x float]]* %v5_copy_0_0, [512 x [1024 x float]]* %v5_copy_0_1, [512 x [1024 x float]]* %v5_copy_0_2, [512 x [1024 x float]]* %v5_copy_0_3, [512 x [1024 x float]]* %v5_copy_1_0, [512 x [1024 x float]]* %v5_copy_1_1, [512 x [1024 x float]]* %v5_copy_1_2, [512 x [1024 x float]]* %v5_copy_1_3, [512 x [1024 x float]]* %v5_copy_2_0, [512 x [1024 x float]]* %v5_copy_2_1, [512 x [1024 x float]]* %v5_copy_2_2, [512 x [1024 x float]]* %v5_copy_2_3, [512 x [1024 x float]]* %v5_copy_3_0, [512 x [1024 x float]]* %v5_copy_3_1, [512 x [1024 x float]]* %v5_copy_3_2, [512 x [1024 x float]]* %v5_copy_3_3, [512 x [1024 x float]]* %v5_copy_4_0, [512 x [1024 x float]]* %v5_copy_4_1, [512 x [1024 x float]]* %v5_copy_4_2, [512 x [1024 x float]]* %v5_copy_4_3, [512 x [1024 x float]]* %v5_copy_5_0, [512 x [1024 x float]]* %v5_copy_5_1, [512 x [1024 x float]]* %v5_copy_5_2, [512 x [1024 x float]]* %v5_copy_5_3, [512 x [1024 x float]]* %v5_copy_6_0, [512 x [1024 x float]]* %v5_copy_6_1, [512 x [1024 x float]]* %v5_copy_6_2, [512 x [1024 x float]]* %v5_copy_6_3, [512 x [1024 x float]]* %v5_copy_7_0, [512 x [1024 x float]]* %v5_copy_7_1, [512 x [1024 x float]]* %v5_copy_7_2, [512 x [1024 x float]]* %v5_copy_7_3)
  %_0_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_0_0, i32 0, i32 0
  %_0_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_0_1, i32 0, i32 0
  %_0_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_0_2, i32 0, i32 0
  %_0_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_0_3, i32 0, i32 0
  %_1_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_1_0, i32 0, i32 0
  %_1_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_1_1, i32 0, i32 0
  %_1_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_1_2, i32 0, i32 0
  %_1_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_1_3, i32 0, i32 0
  %_2_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_2_0, i32 0, i32 0
  %_2_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_2_1, i32 0, i32 0
  %_2_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_2_2, i32 0, i32 0
  %_2_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_2_3, i32 0, i32 0
  %_3_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_3_0, i32 0, i32 0
  %_3_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_3_1, i32 0, i32 0
  %_3_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_3_2, i32 0, i32 0
  %_3_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %v2_copy_3_3, i32 0, i32 0
  %_0 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_0, i32 0, i32 0
  %_1 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_1, i32 0, i32 0
  %_2 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_2, i32 0, i32 0
  %_3 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_3, i32 0, i32 0
  %_4 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_4, i32 0, i32 0
  %_5 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_5, i32 0, i32 0
  %_6 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_6, i32 0, i32 0
  %_7 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %v3_copy_7, i32 0, i32 0
  %_04 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_0, i32 0, i32 0
  %_15 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_1, i32 0, i32 0
  %_26 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_2, i32 0, i32 0
  %_37 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_3, i32 0, i32 0
  %_48 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_4, i32 0, i32 0
  %_59 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_5, i32 0, i32 0
  %_610 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_6, i32 0, i32 0
  %_711 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_7, i32 0, i32 0
  %_8 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_8, i32 0, i32 0
  %_9 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_9, i32 0, i32 0
  %_10 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_10, i32 0, i32 0
  %_11 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_11, i32 0, i32 0
  %_12 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_12, i32 0, i32 0
  %_13 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_13, i32 0, i32 0
  %_14 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_14, i32 0, i32 0
  %_1512 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %v4_copy_15, i32 0, i32 0
  %_0_013 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_0_0, i32 0, i32 0
  %_0_114 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_0_1, i32 0, i32 0
  %_0_215 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_0_2, i32 0, i32 0
  %_0_316 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_0_3, i32 0, i32 0
  %_1_017 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_1_0, i32 0, i32 0
  %_1_118 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_1_1, i32 0, i32 0
  %_1_219 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_1_2, i32 0, i32 0
  %_1_320 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_1_3, i32 0, i32 0
  %_2_021 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_2_0, i32 0, i32 0
  %_2_122 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_2_1, i32 0, i32 0
  %_2_223 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_2_2, i32 0, i32 0
  %_2_324 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_2_3, i32 0, i32 0
  %_3_025 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_3_0, i32 0, i32 0
  %_3_126 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_3_1, i32 0, i32 0
  %_3_227 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_3_2, i32 0, i32 0
  %_3_328 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_3_3, i32 0, i32 0
  %_4_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_4_0, i32 0, i32 0
  %_4_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_4_1, i32 0, i32 0
  %_4_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_4_2, i32 0, i32 0
  %_4_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_4_3, i32 0, i32 0
  %_5_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_5_0, i32 0, i32 0
  %_5_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_5_1, i32 0, i32 0
  %_5_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_5_2, i32 0, i32 0
  %_5_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_5_3, i32 0, i32 0
  %_6_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_6_0, i32 0, i32 0
  %_6_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_6_1, i32 0, i32 0
  %_6_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_6_2, i32 0, i32 0
  %_6_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_6_3, i32 0, i32 0
  %_7_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_7_0, i32 0, i32 0
  %_7_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_7_1, i32 0, i32 0
  %_7_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_7_2, i32 0, i32 0
  %_7_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %v5_copy_7_3, i32 0, i32 0
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !101
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !774
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_4, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_5, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_6, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([4096 x float]* %_7, i32 998, i32 1, i32 0, i1 false) ], !dbg !775
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_04, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_15, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_26, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_37, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_48, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_59, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_610, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_711, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_8, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_9, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_10, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_11, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_12, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_13, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_14, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([256 x float]* %_1512, i32 998, i32 1, i32 0, i1 false) ], !dbg !776
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_013, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_114, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_215, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_316, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_017, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_118, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_219, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_320, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_021, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_122, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_223, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_324, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_025, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_126, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_227, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_328, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !777
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_013, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_114, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_215, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_0_316, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_017, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_118, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_219, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_1_320, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_021, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_122, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_223, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_2_324, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_025, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_126, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_227, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_3_328, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_4_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_5_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_6_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_0, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_1, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_2, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @llvm.sideeffect() #6 [ "xlx_array_partition"([1024 x float]* %_7_3, i32 998, i32 1, i32 0, i1 false) ], !dbg !778
  call void @apatb_test_2mm_hw(float %v0, float %v1, [1024 x [1024 x float]]* %v2_copy_0_0, [1024 x [1024 x float]]* %v2_copy_0_1, [1024 x [1024 x float]]* %v2_copy_0_2, [1024 x [1024 x float]]* %v2_copy_0_3, [1024 x [1024 x float]]* %v2_copy_1_0, [1024 x [1024 x float]]* %v2_copy_1_1, [1024 x [1024 x float]]* %v2_copy_1_2, [1024 x [1024 x float]]* %v2_copy_1_3, [1024 x [1024 x float]]* %v2_copy_2_0, [1024 x [1024 x float]]* %v2_copy_2_1, [1024 x [1024 x float]]* %v2_copy_2_2, [1024 x [1024 x float]]* %v2_copy_2_3, [1024 x [1024 x float]]* %v2_copy_3_0, [1024 x [1024 x float]]* %v2_copy_3_1, [1024 x [1024 x float]]* %v2_copy_3_2, [1024 x [1024 x float]]* %v2_copy_3_3, [512 x [4096 x float]]* %v3_copy_0, [512 x [4096 x float]]* %v3_copy_1, [512 x [4096 x float]]* %v3_copy_2, [512 x [4096 x float]]* %v3_copy_3, [512 x [4096 x float]]* %v3_copy_4, [512 x [4096 x float]]* %v3_copy_5, [512 x [4096 x float]]* %v3_copy_6, [512 x [4096 x float]]* %v3_copy_7, [4096 x [256 x float]]* %v4_copy_0, [4096 x [256 x float]]* %v4_copy_1, [4096 x [256 x float]]* %v4_copy_2, [4096 x [256 x float]]* %v4_copy_3, [4096 x [256 x float]]* %v4_copy_4, [4096 x [256 x float]]* %v4_copy_5, [4096 x [256 x float]]* %v4_copy_6, [4096 x [256 x float]]* %v4_copy_7, [4096 x [256 x float]]* %v4_copy_8, [4096 x [256 x float]]* %v4_copy_9, [4096 x [256 x float]]* %v4_copy_10, [4096 x [256 x float]]* %v4_copy_11, [4096 x [256 x float]]* %v4_copy_12, [4096 x [256 x float]]* %v4_copy_13, [4096 x [256 x float]]* %v4_copy_14, [4096 x [256 x float]]* %v4_copy_15, [512 x [1024 x float]]* %v5_copy_0_0, [512 x [1024 x float]]* %v5_copy_0_1, [512 x [1024 x float]]* %v5_copy_0_2, [512 x [1024 x float]]* %v5_copy_0_3, [512 x [1024 x float]]* %v5_copy_1_0, [512 x [1024 x float]]* %v5_copy_1_1, [512 x [1024 x float]]* %v5_copy_1_2, [512 x [1024 x float]]* %v5_copy_1_3, [512 x [1024 x float]]* %v5_copy_2_0, [512 x [1024 x float]]* %v5_copy_2_1, [512 x [1024 x float]]* %v5_copy_2_2, [512 x [1024 x float]]* %v5_copy_2_3, [512 x [1024 x float]]* %v5_copy_3_0, [512 x [1024 x float]]* %v5_copy_3_1, [512 x [1024 x float]]* %v5_copy_3_2, [512 x [1024 x float]]* %v5_copy_3_3, [512 x [1024 x float]]* %v5_copy_4_0, [512 x [1024 x float]]* %v5_copy_4_1, [512 x [1024 x float]]* %v5_copy_4_2, [512 x [1024 x float]]* %v5_copy_4_3, [512 x [1024 x float]]* %v5_copy_5_0, [512 x [1024 x float]]* %v5_copy_5_1, [512 x [1024 x float]]* %v5_copy_5_2, [512 x [1024 x float]]* %v5_copy_5_3, [512 x [1024 x float]]* %v5_copy_6_0, [512 x [1024 x float]]* %v5_copy_6_1, [512 x [1024 x float]]* %v5_copy_6_2, [512 x [1024 x float]]* %v5_copy_6_3, [512 x [1024 x float]]* %v5_copy_7_0, [512 x [1024 x float]]* %v5_copy_7_1, [512 x [1024 x float]]* %v5_copy_7_2, [512 x [1024 x float]]* %v5_copy_7_3)
  call void @copy_back([4096 x [4096 x float]]* %0, [1024 x [1024 x float]]* %v2_copy_0_0, [1024 x [1024 x float]]* %v2_copy_0_1, [1024 x [1024 x float]]* %v2_copy_0_2, [1024 x [1024 x float]]* %v2_copy_0_3, [1024 x [1024 x float]]* %v2_copy_1_0, [1024 x [1024 x float]]* %v2_copy_1_1, [1024 x [1024 x float]]* %v2_copy_1_2, [1024 x [1024 x float]]* %v2_copy_1_3, [1024 x [1024 x float]]* %v2_copy_2_0, [1024 x [1024 x float]]* %v2_copy_2_1, [1024 x [1024 x float]]* %v2_copy_2_2, [1024 x [1024 x float]]* %v2_copy_2_3, [1024 x [1024 x float]]* %v2_copy_3_0, [1024 x [1024 x float]]* %v2_copy_3_1, [1024 x [1024 x float]]* %v2_copy_3_2, [1024 x [1024 x float]]* %v2_copy_3_3, [4096 x [4096 x float]]* %1, [512 x [4096 x float]]* %v3_copy_0, [512 x [4096 x float]]* %v3_copy_1, [512 x [4096 x float]]* %v3_copy_2, [512 x [4096 x float]]* %v3_copy_3, [512 x [4096 x float]]* %v3_copy_4, [512 x [4096 x float]]* %v3_copy_5, [512 x [4096 x float]]* %v3_copy_6, [512 x [4096 x float]]* %v3_copy_7, [4096 x [4096 x float]]* %2, [4096 x [256 x float]]* %v4_copy_0, [4096 x [256 x float]]* %v4_copy_1, [4096 x [256 x float]]* %v4_copy_2, [4096 x [256 x float]]* %v4_copy_3, [4096 x [256 x float]]* %v4_copy_4, [4096 x [256 x float]]* %v4_copy_5, [4096 x [256 x float]]* %v4_copy_6, [4096 x [256 x float]]* %v4_copy_7, [4096 x [256 x float]]* %v4_copy_8, [4096 x [256 x float]]* %v4_copy_9, [4096 x [256 x float]]* %v4_copy_10, [4096 x [256 x float]]* %v4_copy_11, [4096 x [256 x float]]* %v4_copy_12, [4096 x [256 x float]]* %v4_copy_13, [4096 x [256 x float]]* %v4_copy_14, [4096 x [256 x float]]* %v4_copy_15, [4096 x [4096 x float]]* %3, [512 x [1024 x float]]* %v5_copy_0_0, [512 x [1024 x float]]* %v5_copy_0_1, [512 x [1024 x float]]* %v5_copy_0_2, [512 x [1024 x float]]* %v5_copy_0_3, [512 x [1024 x float]]* %v5_copy_1_0, [512 x [1024 x float]]* %v5_copy_1_1, [512 x [1024 x float]]* %v5_copy_1_2, [512 x [1024 x float]]* %v5_copy_1_3, [512 x [1024 x float]]* %v5_copy_2_0, [512 x [1024 x float]]* %v5_copy_2_1, [512 x [1024 x float]]* %v5_copy_2_2, [512 x [1024 x float]]* %v5_copy_2_3, [512 x [1024 x float]]* %v5_copy_3_0, [512 x [1024 x float]]* %v5_copy_3_1, [512 x [1024 x float]]* %v5_copy_3_2, [512 x [1024 x float]]* %v5_copy_3_3, [512 x [1024 x float]]* %v5_copy_4_0, [512 x [1024 x float]]* %v5_copy_4_1, [512 x [1024 x float]]* %v5_copy_4_2, [512 x [1024 x float]]* %v5_copy_4_3, [512 x [1024 x float]]* %v5_copy_5_0, [512 x [1024 x float]]* %v5_copy_5_1, [512 x [1024 x float]]* %v5_copy_5_2, [512 x [1024 x float]]* %v5_copy_5_3, [512 x [1024 x float]]* %v5_copy_6_0, [512 x [1024 x float]]* %v5_copy_6_1, [512 x [1024 x float]]* %v5_copy_6_2, [512 x [1024 x float]]* %v5_copy_6_3, [512 x [1024 x float]]* %v5_copy_7_0, [512 x [1024 x float]]* %v5_copy_7_1, [512 x [1024 x float]]* %v5_copy_7_2, [512 x [1024 x float]]* %v5_copy_7_3)
  call void @free(i8* %malloccall_0_0)
  call void @free(i8* %malloccall_0_1)
  call void @free(i8* %malloccall_0_2)
  call void @free(i8* %malloccall_0_3)
  call void @free(i8* %malloccall_1_0)
  call void @free(i8* %malloccall_1_1)
  call void @free(i8* %malloccall_1_2)
  call void @free(i8* %malloccall_1_3)
  call void @free(i8* %malloccall_2_0)
  call void @free(i8* %malloccall_2_1)
  call void @free(i8* %malloccall_2_2)
  call void @free(i8* %malloccall_2_3)
  call void @free(i8* %malloccall_3_0)
  call void @free(i8* %malloccall_3_1)
  call void @free(i8* %malloccall_3_2)
  call void @free(i8* %malloccall_3_3)
  call void @free(i8* %malloccall1_0)
  call void @free(i8* %malloccall1_1)
  call void @free(i8* %malloccall1_2)
  call void @free(i8* %malloccall1_3)
  call void @free(i8* %malloccall1_4)
  call void @free(i8* %malloccall1_5)
  call void @free(i8* %malloccall1_6)
  call void @free(i8* %malloccall1_7)
  call void @free(i8* %malloccall2_0)
  call void @free(i8* %malloccall2_1)
  call void @free(i8* %malloccall2_2)
  call void @free(i8* %malloccall2_3)
  call void @free(i8* %malloccall2_4)
  call void @free(i8* %malloccall2_5)
  call void @free(i8* %malloccall2_6)
  call void @free(i8* %malloccall2_7)
  call void @free(i8* %malloccall2_8)
  call void @free(i8* %malloccall2_9)
  call void @free(i8* %malloccall2_10)
  call void @free(i8* %malloccall2_11)
  call void @free(i8* %malloccall2_12)
  call void @free(i8* %malloccall2_13)
  call void @free(i8* %malloccall2_14)
  call void @free(i8* %malloccall2_15)
  call void @free(i8* %malloccall3_0_0)
  call void @free(i8* %malloccall3_0_1)
  call void @free(i8* %malloccall3_0_2)
  call void @free(i8* %malloccall3_0_3)
  call void @free(i8* %malloccall3_1_0)
  call void @free(i8* %malloccall3_1_1)
  call void @free(i8* %malloccall3_1_2)
  call void @free(i8* %malloccall3_1_3)
  call void @free(i8* %malloccall3_2_0)
  call void @free(i8* %malloccall3_2_1)
  call void @free(i8* %malloccall3_2_2)
  call void @free(i8* %malloccall3_2_3)
  call void @free(i8* %malloccall3_3_0)
  call void @free(i8* %malloccall3_3_1)
  call void @free(i8* %malloccall3_3_2)
  call void @free(i8* %malloccall3_3_3)
  call void @free(i8* %malloccall3_4_0)
  call void @free(i8* %malloccall3_4_1)
  call void @free(i8* %malloccall3_4_2)
  call void @free(i8* %malloccall3_4_3)
  call void @free(i8* %malloccall3_5_0)
  call void @free(i8* %malloccall3_5_1)
  call void @free(i8* %malloccall3_5_2)
  call void @free(i8* %malloccall3_5_3)
  call void @free(i8* %malloccall3_6_0)
  call void @free(i8* %malloccall3_6_1)
  call void @free(i8* %malloccall3_6_2)
  call void @free(i8* %malloccall3_6_3)
  call void @free(i8* %malloccall3_7_0)
  call void @free(i8* %malloccall3_7_1)
  call void @free(i8* %malloccall3_7_2)
  call void @free(i8* %malloccall3_7_3)
  ret void
}

declare noalias i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.3.4([1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.0" %_0_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.1" %_0_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.2" %_0_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.3" %_0_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.0" %_1_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.1" %_1_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.2" %_1_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.3" %_1_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.0" %_2_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.1" %_2_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.2" %_2_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.3" %_2_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.0" %_3_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.1" %_3_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.2" %_3_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.3" %_3_3, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #2 {
entry:
  %1 = icmp eq [1024 x [1024 x float]]* %_0_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 4
  %5 = udiv i64 %for.loop.idx10, 4
  %6 = trunc i64 %4 to i2
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %dst.addr57_0_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %dst.addr57_0_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %dst.addr57_0_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %dst.addr57_0_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %dst.addr57_1_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %dst.addr57_1_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %dst.addr57_1_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %dst.addr57_1_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %dst.addr57_2_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_0, i64 0, i64 %5, i64 %8
  %dst.addr57_2_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_1, i64 0, i64 %5, i64 %8
  %dst.addr57_2_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_2, i64 0, i64 %5, i64 %8
  %dst.addr57_2_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_3, i64 0, i64 %5, i64 %8
  %dst.addr57_3_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_0, i64 0, i64 %5, i64 %8
  %dst.addr57_3_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_1, i64 0, i64 %5, i64 %8
  %dst.addr57_3_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_2, i64 0, i64 %5, i64 %8
  %dst.addr57_3_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_3, i64 0, i64 %5, i64 %8
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %9 = load float, float* %src.addr68, align 4
  %10 = trunc i64 %7 to i2
  switch i2 %6, label %dst.addr57.case.3 [
    i2 0, label %dst.addr57.case.0
    i2 1, label %dst.addr57.case.1
    i2 -2, label %dst.addr57.case.2
  ]

dst.addr57.case.0:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.36 [
    i2 0, label %dst.addr57.case.03
    i2 1, label %dst.addr57.case.14
    i2 -2, label %dst.addr57.case.25
  ]

dst.addr57.case.03:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_0, align 4
  br label %dst.addr57.exit2

dst.addr57.case.14:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_1, align 4
  br label %dst.addr57.exit2

dst.addr57.case.25:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_2, align 4
  br label %dst.addr57.exit2

dst.addr57.case.36:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_3, align 4
  br label %dst.addr57.exit2

dst.addr57.exit2:                                 ; preds = %dst.addr57.case.36, %dst.addr57.case.25, %dst.addr57.case.14, %dst.addr57.case.03
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.312 [
    i2 0, label %dst.addr57.case.09
    i2 1, label %dst.addr57.case.110
    i2 -2, label %dst.addr57.case.211
  ]

dst.addr57.case.09:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_0, align 4
  br label %dst.addr57.exit8

dst.addr57.case.110:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_1, align 4
  br label %dst.addr57.exit8

dst.addr57.case.211:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_2, align 4
  br label %dst.addr57.exit8

dst.addr57.case.312:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_3, align 4
  br label %dst.addr57.exit8

dst.addr57.exit8:                                 ; preds = %dst.addr57.case.312, %dst.addr57.case.211, %dst.addr57.case.110, %dst.addr57.case.09
  br label %dst.addr57.exit

dst.addr57.case.2:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.318 [
    i2 0, label %dst.addr57.case.015
    i2 1, label %dst.addr57.case.116
    i2 -2, label %dst.addr57.case.217
  ]

dst.addr57.case.015:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_0, align 4
  br label %dst.addr57.exit14

dst.addr57.case.116:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_1, align 4
  br label %dst.addr57.exit14

dst.addr57.case.217:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_2, align 4
  br label %dst.addr57.exit14

dst.addr57.case.318:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_3, align 4
  br label %dst.addr57.exit14

dst.addr57.exit14:                                ; preds = %dst.addr57.case.318, %dst.addr57.case.217, %dst.addr57.case.116, %dst.addr57.case.015
  br label %dst.addr57.exit

dst.addr57.case.3:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.324 [
    i2 0, label %dst.addr57.case.021
    i2 1, label %dst.addr57.case.122
    i2 -2, label %dst.addr57.case.223
  ]

dst.addr57.case.021:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_0, align 4
  br label %dst.addr57.exit20

dst.addr57.case.122:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_1, align 4
  br label %dst.addr57.exit20

dst.addr57.case.223:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_2, align 4
  br label %dst.addr57.exit20

dst.addr57.case.324:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_3, align 4
  br label %dst.addr57.exit20

dst.addr57.exit20:                                ; preds = %dst.addr57.case.324, %dst.addr57.case.223, %dst.addr57.case.122, %dst.addr57.case.021
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.exit20, %dst.addr57.exit14, %dst.addr57.exit8, %dst.addr57.exit2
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.5.6([512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0" %_0, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1" %_1, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2" %_2, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3" %_3, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4" %_4, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5" %_5, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6" %_6, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7" %_7, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #2 {
entry:
  %1 = icmp eq [512 x [4096 x float]]* %_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 8
  %5 = udiv i64 %for.loop.idx10, 8
  %6 = trunc i64 %4 to i3
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %dst.addr57_0 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_0, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_1 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_1, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_2 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_2, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_3 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_3, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_4 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_4, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_5 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_5, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_6 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_6, i64 0, i64 %5, i64 %for.loop.idx39
  %dst.addr57_7 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_7, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %7 = load float, float* %src.addr68, align 4
  switch i3 %6, label %dst.addr57.case.7 [
    i3 0, label %dst.addr57.case.0
    i3 1, label %dst.addr57.case.1
    i3 2, label %dst.addr57.case.2
    i3 3, label %dst.addr57.case.3
    i3 -4, label %dst.addr57.case.4
    i3 -3, label %dst.addr57.case.5
    i3 -2, label %dst.addr57.case.6
  ]

dst.addr57.case.0:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_0, align 4
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_1, align 4
  br label %dst.addr57.exit

dst.addr57.case.2:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_2, align 4
  br label %dst.addr57.exit

dst.addr57.case.3:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_3, align 4
  br label %dst.addr57.exit

dst.addr57.case.4:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_4, align 4
  br label %dst.addr57.exit

dst.addr57.case.5:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_5, align 4
  br label %dst.addr57.exit

dst.addr57.case.6:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_6, align 4
  br label %dst.addr57.exit

dst.addr57.case.7:                                ; preds = %for.loop2
  store float %7, float* %dst.addr57_7, align 4
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.case.7, %dst.addr57.case.6, %dst.addr57.case.5, %dst.addr57.case.4, %dst.addr57.case.3, %dst.addr57.case.2, %dst.addr57.case.1, %dst.addr57.case.0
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.7.8([4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0" %_0, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1" %_1, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2" %_2, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3" %_3, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4" %_4, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5" %_5, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6" %_6, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7" %_7, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.8" %_8, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.9" %_9, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.10" %_10, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.11" %_11, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.12" %_12, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.13" %_13, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.14" %_14, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.15" %_15, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #2 {
entry:
  %1 = icmp eq [4096 x [256 x float]]* %_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %4 = urem i64 %for.loop.idx39, 16
  %5 = udiv i64 %for.loop.idx39, 16
  %dst.addr57_0 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_0, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_1 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_1, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_2 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_2, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_3 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_3, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_4 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_4, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_5 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_5, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_6 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_6, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_7 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_7, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_8 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_8, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_9 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_9, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_10 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_10, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_11 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_11, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_12 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_12, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_13 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_13, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_14 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_14, i64 0, i64 %for.loop.idx10, i64 %5
  %dst.addr57_15 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_15, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %6 = load float, float* %src.addr68, align 4
  %7 = trunc i64 %4 to i4
  switch i4 %7, label %dst.addr57.case.15 [
    i4 0, label %dst.addr57.case.0
    i4 1, label %dst.addr57.case.1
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
    i4 -2, label %dst.addr57.case.14
  ]

dst.addr57.case.0:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_0, align 4
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_1, align 4
  br label %dst.addr57.exit

dst.addr57.case.2:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_2, align 4
  br label %dst.addr57.exit

dst.addr57.case.3:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_3, align 4
  br label %dst.addr57.exit

dst.addr57.case.4:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_4, align 4
  br label %dst.addr57.exit

dst.addr57.case.5:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_5, align 4
  br label %dst.addr57.exit

dst.addr57.case.6:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_6, align 4
  br label %dst.addr57.exit

dst.addr57.case.7:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_7, align 4
  br label %dst.addr57.exit

dst.addr57.case.8:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_8, align 4
  br label %dst.addr57.exit

dst.addr57.case.9:                                ; preds = %for.loop2
  store float %6, float* %dst.addr57_9, align 4
  br label %dst.addr57.exit

dst.addr57.case.10:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_10, align 4
  br label %dst.addr57.exit

dst.addr57.case.11:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_11, align 4
  br label %dst.addr57.exit

dst.addr57.case.12:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_12, align 4
  br label %dst.addr57.exit

dst.addr57.case.13:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_13, align 4
  br label %dst.addr57.exit

dst.addr57.case.14:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_14, align 4
  br label %dst.addr57.exit

dst.addr57.case.15:                               ; preds = %for.loop2
  store float %6, float* %dst.addr57_15, align 4
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.case.15, %dst.addr57.case.14, %dst.addr57.case.13, %dst.addr57.case.12, %dst.addr57.case.11, %dst.addr57.case.10, %dst.addr57.case.9, %dst.addr57.case.8, %dst.addr57.case.7, %dst.addr57.case.6, %dst.addr57.case.5, %dst.addr57.case.4, %dst.addr57.case.3, %dst.addr57.case.2, %dst.addr57.case.1, %dst.addr57.case.0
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.9.10([512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.0" %_0_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.1" %_0_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.2" %_0_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.0.3" %_0_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.0" %_1_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.1" %_1_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.2" %_1_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.1.3" %_1_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.0" %_2_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.1" %_2_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.2" %_2_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.2.3" %_2_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.0" %_3_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.1" %_3_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.2" %_3_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.3.3" %_3_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4.0" %_4_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4.1" %_4_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4.2" %_4_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.4.3" %_4_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5.0" %_5_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5.1" %_5_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5.2" %_5_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.5.3" %_5_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6.0" %_6_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6.1" %_6_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6.2" %_6_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.6.3" %_6_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7.0" %_7_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7.1" %_7_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7.2" %_7_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0" "unpacked"="0.7.3" %_7_3, [4096 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1") #2 {
entry:
  %1 = icmp eq [512 x [1024 x float]]* %_0_0, null
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 8
  %5 = udiv i64 %for.loop.idx10, 8
  %6 = trunc i64 %4 to i3
  br label %for.loop2

for.loop2:                                        ; preds = %dst.addr57.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %dst.addr57.exit ]
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %dst.addr57_0_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %dst.addr57_0_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %dst.addr57_0_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %dst.addr57_0_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %dst.addr57_1_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %dst.addr57_1_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %dst.addr57_1_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %dst.addr57_1_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %dst.addr57_2_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_0, i64 0, i64 %5, i64 %8
  %dst.addr57_2_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_1, i64 0, i64 %5, i64 %8
  %dst.addr57_2_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_2, i64 0, i64 %5, i64 %8
  %dst.addr57_2_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_3, i64 0, i64 %5, i64 %8
  %dst.addr57_3_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_0, i64 0, i64 %5, i64 %8
  %dst.addr57_3_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_1, i64 0, i64 %5, i64 %8
  %dst.addr57_3_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_2, i64 0, i64 %5, i64 %8
  %dst.addr57_3_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_3, i64 0, i64 %5, i64 %8
  %dst.addr57_4_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_0, i64 0, i64 %5, i64 %8
  %dst.addr57_4_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_1, i64 0, i64 %5, i64 %8
  %dst.addr57_4_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_2, i64 0, i64 %5, i64 %8
  %dst.addr57_4_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_3, i64 0, i64 %5, i64 %8
  %dst.addr57_5_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_0, i64 0, i64 %5, i64 %8
  %dst.addr57_5_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_1, i64 0, i64 %5, i64 %8
  %dst.addr57_5_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_2, i64 0, i64 %5, i64 %8
  %dst.addr57_5_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_3, i64 0, i64 %5, i64 %8
  %dst.addr57_6_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_0, i64 0, i64 %5, i64 %8
  %dst.addr57_6_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_1, i64 0, i64 %5, i64 %8
  %dst.addr57_6_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_2, i64 0, i64 %5, i64 %8
  %dst.addr57_6_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_3, i64 0, i64 %5, i64 %8
  %dst.addr57_7_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_0, i64 0, i64 %5, i64 %8
  %dst.addr57_7_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_1, i64 0, i64 %5, i64 %8
  %dst.addr57_7_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_2, i64 0, i64 %5, i64 %8
  %dst.addr57_7_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_3, i64 0, i64 %5, i64 %8
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %9 = load float, float* %src.addr68, align 4
  %10 = trunc i64 %7 to i2
  switch i3 %6, label %dst.addr57.case.7 [
    i3 0, label %dst.addr57.case.0
    i3 1, label %dst.addr57.case.1
    i3 2, label %dst.addr57.case.2
    i3 3, label %dst.addr57.case.3
    i3 -4, label %dst.addr57.case.4
    i3 -3, label %dst.addr57.case.5
    i3 -2, label %dst.addr57.case.6
  ]

dst.addr57.case.0:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.36 [
    i2 0, label %dst.addr57.case.03
    i2 1, label %dst.addr57.case.14
    i2 -2, label %dst.addr57.case.25
  ]

dst.addr57.case.03:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_0, align 4
  br label %dst.addr57.exit2

dst.addr57.case.14:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_1, align 4
  br label %dst.addr57.exit2

dst.addr57.case.25:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_2, align 4
  br label %dst.addr57.exit2

dst.addr57.case.36:                               ; preds = %dst.addr57.case.0
  store float %9, float* %dst.addr57_0_3, align 4
  br label %dst.addr57.exit2

dst.addr57.exit2:                                 ; preds = %dst.addr57.case.36, %dst.addr57.case.25, %dst.addr57.case.14, %dst.addr57.case.03
  br label %dst.addr57.exit

dst.addr57.case.1:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.312 [
    i2 0, label %dst.addr57.case.09
    i2 1, label %dst.addr57.case.110
    i2 -2, label %dst.addr57.case.211
  ]

dst.addr57.case.09:                               ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_0, align 4
  br label %dst.addr57.exit8

dst.addr57.case.110:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_1, align 4
  br label %dst.addr57.exit8

dst.addr57.case.211:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_2, align 4
  br label %dst.addr57.exit8

dst.addr57.case.312:                              ; preds = %dst.addr57.case.1
  store float %9, float* %dst.addr57_1_3, align 4
  br label %dst.addr57.exit8

dst.addr57.exit8:                                 ; preds = %dst.addr57.case.312, %dst.addr57.case.211, %dst.addr57.case.110, %dst.addr57.case.09
  br label %dst.addr57.exit

dst.addr57.case.2:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.318 [
    i2 0, label %dst.addr57.case.015
    i2 1, label %dst.addr57.case.116
    i2 -2, label %dst.addr57.case.217
  ]

dst.addr57.case.015:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_0, align 4
  br label %dst.addr57.exit14

dst.addr57.case.116:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_1, align 4
  br label %dst.addr57.exit14

dst.addr57.case.217:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_2, align 4
  br label %dst.addr57.exit14

dst.addr57.case.318:                              ; preds = %dst.addr57.case.2
  store float %9, float* %dst.addr57_2_3, align 4
  br label %dst.addr57.exit14

dst.addr57.exit14:                                ; preds = %dst.addr57.case.318, %dst.addr57.case.217, %dst.addr57.case.116, %dst.addr57.case.015
  br label %dst.addr57.exit

dst.addr57.case.3:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.324 [
    i2 0, label %dst.addr57.case.021
    i2 1, label %dst.addr57.case.122
    i2 -2, label %dst.addr57.case.223
  ]

dst.addr57.case.021:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_0, align 4
  br label %dst.addr57.exit20

dst.addr57.case.122:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_1, align 4
  br label %dst.addr57.exit20

dst.addr57.case.223:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_2, align 4
  br label %dst.addr57.exit20

dst.addr57.case.324:                              ; preds = %dst.addr57.case.3
  store float %9, float* %dst.addr57_3_3, align 4
  br label %dst.addr57.exit20

dst.addr57.exit20:                                ; preds = %dst.addr57.case.324, %dst.addr57.case.223, %dst.addr57.case.122, %dst.addr57.case.021
  br label %dst.addr57.exit

dst.addr57.case.4:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.330 [
    i2 0, label %dst.addr57.case.027
    i2 1, label %dst.addr57.case.128
    i2 -2, label %dst.addr57.case.229
  ]

dst.addr57.case.027:                              ; preds = %dst.addr57.case.4
  store float %9, float* %dst.addr57_4_0, align 4
  br label %dst.addr57.exit26

dst.addr57.case.128:                              ; preds = %dst.addr57.case.4
  store float %9, float* %dst.addr57_4_1, align 4
  br label %dst.addr57.exit26

dst.addr57.case.229:                              ; preds = %dst.addr57.case.4
  store float %9, float* %dst.addr57_4_2, align 4
  br label %dst.addr57.exit26

dst.addr57.case.330:                              ; preds = %dst.addr57.case.4
  store float %9, float* %dst.addr57_4_3, align 4
  br label %dst.addr57.exit26

dst.addr57.exit26:                                ; preds = %dst.addr57.case.330, %dst.addr57.case.229, %dst.addr57.case.128, %dst.addr57.case.027
  br label %dst.addr57.exit

dst.addr57.case.5:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.336 [
    i2 0, label %dst.addr57.case.033
    i2 1, label %dst.addr57.case.134
    i2 -2, label %dst.addr57.case.235
  ]

dst.addr57.case.033:                              ; preds = %dst.addr57.case.5
  store float %9, float* %dst.addr57_5_0, align 4
  br label %dst.addr57.exit32

dst.addr57.case.134:                              ; preds = %dst.addr57.case.5
  store float %9, float* %dst.addr57_5_1, align 4
  br label %dst.addr57.exit32

dst.addr57.case.235:                              ; preds = %dst.addr57.case.5
  store float %9, float* %dst.addr57_5_2, align 4
  br label %dst.addr57.exit32

dst.addr57.case.336:                              ; preds = %dst.addr57.case.5
  store float %9, float* %dst.addr57_5_3, align 4
  br label %dst.addr57.exit32

dst.addr57.exit32:                                ; preds = %dst.addr57.case.336, %dst.addr57.case.235, %dst.addr57.case.134, %dst.addr57.case.033
  br label %dst.addr57.exit

dst.addr57.case.6:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.342 [
    i2 0, label %dst.addr57.case.039
    i2 1, label %dst.addr57.case.140
    i2 -2, label %dst.addr57.case.241
  ]

dst.addr57.case.039:                              ; preds = %dst.addr57.case.6
  store float %9, float* %dst.addr57_6_0, align 4
  br label %dst.addr57.exit38

dst.addr57.case.140:                              ; preds = %dst.addr57.case.6
  store float %9, float* %dst.addr57_6_1, align 4
  br label %dst.addr57.exit38

dst.addr57.case.241:                              ; preds = %dst.addr57.case.6
  store float %9, float* %dst.addr57_6_2, align 4
  br label %dst.addr57.exit38

dst.addr57.case.342:                              ; preds = %dst.addr57.case.6
  store float %9, float* %dst.addr57_6_3, align 4
  br label %dst.addr57.exit38

dst.addr57.exit38:                                ; preds = %dst.addr57.case.342, %dst.addr57.case.241, %dst.addr57.case.140, %dst.addr57.case.039
  br label %dst.addr57.exit

dst.addr57.case.7:                                ; preds = %for.loop2
  switch i2 %10, label %dst.addr57.case.348 [
    i2 0, label %dst.addr57.case.045
    i2 1, label %dst.addr57.case.146
    i2 -2, label %dst.addr57.case.247
  ]

dst.addr57.case.045:                              ; preds = %dst.addr57.case.7
  store float %9, float* %dst.addr57_7_0, align 4
  br label %dst.addr57.exit44

dst.addr57.case.146:                              ; preds = %dst.addr57.case.7
  store float %9, float* %dst.addr57_7_1, align 4
  br label %dst.addr57.exit44

dst.addr57.case.247:                              ; preds = %dst.addr57.case.7
  store float %9, float* %dst.addr57_7_2, align 4
  br label %dst.addr57.exit44

dst.addr57.case.348:                              ; preds = %dst.addr57.case.7
  store float %9, float* %dst.addr57_7_3, align 4
  br label %dst.addr57.exit44

dst.addr57.exit44:                                ; preds = %dst.addr57.case.348, %dst.addr57.case.247, %dst.addr57.case.146, %dst.addr57.case.045
  br label %dst.addr57.exit

dst.addr57.exit:                                  ; preds = %dst.addr57.exit44, %dst.addr57.exit38, %dst.addr57.exit32, %dst.addr57.exit26, %dst.addr57.exit20, %dst.addr57.exit14, %dst.addr57.exit8, %dst.addr57.exit2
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
define internal void @copy_in([4096 x [4096 x float]]* noalias readonly "orig.arg.no"="0", [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.0" %_2_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.1" %_2_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.2" %_2_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.3" %_2_3, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.0" %_3_0, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.1" %_3_1, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.2" %_3_2, [1024 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.3" %_3_3, [4096 x [4096 x float]]* noalias readonly "orig.arg.no"="2", [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0" %_0, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1" %_1, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.2" %_2, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.3" %_3, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.4" %_4, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.5" %_5, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.6" %_6, [512 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.7" %_7, [4096 x [4096 x float]]* noalias readonly "orig.arg.no"="4", [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.0" %_01, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.1" %_12, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.2" %_23, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.3" %_34, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.4" %_45, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.5" %_56, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.6" %_67, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.7" %_78, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.8" %_8, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.9" %_9, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.10" %_10, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.11" %_11, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.12" %_129, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.13" %_13, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.14" %_14, [4096 x [256 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.15" %_15, [4096 x [4096 x float]]* noalias readonly "orig.arg.no"="6", [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.0" %_0_010, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.1" %_0_111, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.2" %_0_212, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.3" %_0_313, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.0" %_1_014, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.1" %_1_115, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.2" %_1_216, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.3" %_1_317, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.0" %_2_018, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.1" %_2_119, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.2" %_2_220, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.3" %_2_321, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.0" %_3_022, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.1" %_3_123, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.2" %_3_224, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.3" %_3_325, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.0" %_4_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.1" %_4_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.2" %_4_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.3" %_4_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.0" %_5_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.1" %_5_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.2" %_5_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.3" %_5_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.0" %_6_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.1" %_6_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.2" %_6_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.3" %_6_3, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.0" %_7_0, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.1" %_7_1, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.2" %_7_2, [512 x [1024 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.3" %_7_3) #3 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.3.4([1024 x [1024 x float]]* %_0_0, [1024 x [1024 x float]]* %_0_1, [1024 x [1024 x float]]* %_0_2, [1024 x [1024 x float]]* %_0_3, [1024 x [1024 x float]]* %_1_0, [1024 x [1024 x float]]* %_1_1, [1024 x [1024 x float]]* %_1_2, [1024 x [1024 x float]]* %_1_3, [1024 x [1024 x float]]* %_2_0, [1024 x [1024 x float]]* %_2_1, [1024 x [1024 x float]]* %_2_2, [1024 x [1024 x float]]* %_2_3, [1024 x [1024 x float]]* %_3_0, [1024 x [1024 x float]]* %_3_1, [1024 x [1024 x float]]* %_3_2, [1024 x [1024 x float]]* %_3_3, [4096 x [4096 x float]]* %0)
  call void @onebyonecpy_hls.p0a4096a4096f32.5.6([512 x [4096 x float]]* %_0, [512 x [4096 x float]]* %_1, [512 x [4096 x float]]* %_2, [512 x [4096 x float]]* %_3, [512 x [4096 x float]]* %_4, [512 x [4096 x float]]* %_5, [512 x [4096 x float]]* %_6, [512 x [4096 x float]]* %_7, [4096 x [4096 x float]]* %1)
  call void @onebyonecpy_hls.p0a4096a4096f32.7.8([4096 x [256 x float]]* %_01, [4096 x [256 x float]]* %_12, [4096 x [256 x float]]* %_23, [4096 x [256 x float]]* %_34, [4096 x [256 x float]]* %_45, [4096 x [256 x float]]* %_56, [4096 x [256 x float]]* %_67, [4096 x [256 x float]]* %_78, [4096 x [256 x float]]* %_8, [4096 x [256 x float]]* %_9, [4096 x [256 x float]]* %_10, [4096 x [256 x float]]* %_11, [4096 x [256 x float]]* %_129, [4096 x [256 x float]]* %_13, [4096 x [256 x float]]* %_14, [4096 x [256 x float]]* %_15, [4096 x [4096 x float]]* %2)
  call void @onebyonecpy_hls.p0a4096a4096f32.9.10([512 x [1024 x float]]* %_0_010, [512 x [1024 x float]]* %_0_111, [512 x [1024 x float]]* %_0_212, [512 x [1024 x float]]* %_0_313, [512 x [1024 x float]]* %_1_014, [512 x [1024 x float]]* %_1_115, [512 x [1024 x float]]* %_1_216, [512 x [1024 x float]]* %_1_317, [512 x [1024 x float]]* %_2_018, [512 x [1024 x float]]* %_2_119, [512 x [1024 x float]]* %_2_220, [512 x [1024 x float]]* %_2_321, [512 x [1024 x float]]* %_3_022, [512 x [1024 x float]]* %_3_123, [512 x [1024 x float]]* %_3_224, [512 x [1024 x float]]* %_3_325, [512 x [1024 x float]]* %_4_0, [512 x [1024 x float]]* %_4_1, [512 x [1024 x float]]* %_4_2, [512 x [1024 x float]]* %_4_3, [512 x [1024 x float]]* %_5_0, [512 x [1024 x float]]* %_5_1, [512 x [1024 x float]]* %_5_2, [512 x [1024 x float]]* %_5_3, [512 x [1024 x float]]* %_6_0, [512 x [1024 x float]]* %_6_1, [512 x [1024 x float]]* %_6_2, [512 x [1024 x float]]* %_6_3, [512 x [1024 x float]]* %_7_0, [512 x [1024 x float]]* %_7_1, [512 x [1024 x float]]* %_7_2, [512 x [1024 x float]]* %_7_3, [4096 x [4096 x float]]* %3)
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal void @onebyonecpy_hls.p0a4096a4096f32.15.16([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.0" %_2_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.1" %_2_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.2" %_2_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.3" %_2_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.0" %_3_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.1" %_3_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.2" %_3_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.3" %_3_3) #2 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [1024 x [1024 x float]]* %_0_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 4
  %5 = udiv i64 %for.loop.idx10, 4
  %6 = trunc i64 %4 to i2
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %src.addr68_0_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %src.addr68_0_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %src.addr68_0_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %src.addr68_0_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %src.addr68_1_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %src.addr68_1_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %src.addr68_1_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %src.addr68_1_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %src.addr68_2_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_0, i64 0, i64 %5, i64 %8
  %src.addr68_2_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_1, i64 0, i64 %5, i64 %8
  %src.addr68_2_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_2, i64 0, i64 %5, i64 %8
  %src.addr68_2_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_2_3, i64 0, i64 %5, i64 %8
  %src.addr68_3_0 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_0, i64 0, i64 %5, i64 %8
  %src.addr68_3_1 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_1, i64 0, i64 %5, i64 %8
  %src.addr68_3_2 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_2, i64 0, i64 %5, i64 %8
  %src.addr68_3_3 = getelementptr [1024 x [1024 x float]], [1024 x [1024 x float]]* %_3_3, i64 0, i64 %5, i64 %8
  %9 = trunc i64 %7 to i2
  switch i2 %6, label %src.addr68.case.3 [
    i2 0, label %src.addr68.case.0
    i2 1, label %src.addr68.case.1
    i2 -2, label %src.addr68.case.2
  ]

src.addr68.case.0:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.36 [
    i2 0, label %src.addr68.case.03
    i2 1, label %src.addr68.case.14
    i2 -2, label %src.addr68.case.25
  ]

src.addr68.case.03:                               ; preds = %src.addr68.case.0
  %_0_07 = load float, float* %src.addr68_0_0, align 4
  br label %src.addr68.exit

src.addr68.case.14:                               ; preds = %src.addr68.case.0
  %_0_18 = load float, float* %src.addr68_0_1, align 4
  br label %src.addr68.exit

src.addr68.case.25:                               ; preds = %src.addr68.case.0
  %_0_29 = load float, float* %src.addr68_0_2, align 4
  br label %src.addr68.exit

src.addr68.case.36:                               ; preds = %src.addr68.case.0
  %_0_310 = load float, float* %src.addr68_0_3, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.316 [
    i2 0, label %src.addr68.case.013
    i2 1, label %src.addr68.case.114
    i2 -2, label %src.addr68.case.215
  ]

src.addr68.case.013:                              ; preds = %src.addr68.case.1
  %_1_017 = load float, float* %src.addr68_1_0, align 4
  br label %src.addr68.exit

src.addr68.case.114:                              ; preds = %src.addr68.case.1
  %_1_118 = load float, float* %src.addr68_1_1, align 4
  br label %src.addr68.exit

src.addr68.case.215:                              ; preds = %src.addr68.case.1
  %_1_219 = load float, float* %src.addr68_1_2, align 4
  br label %src.addr68.exit

src.addr68.case.316:                              ; preds = %src.addr68.case.1
  %_1_320 = load float, float* %src.addr68_1_3, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.326 [
    i2 0, label %src.addr68.case.023
    i2 1, label %src.addr68.case.124
    i2 -2, label %src.addr68.case.225
  ]

src.addr68.case.023:                              ; preds = %src.addr68.case.2
  %_2_027 = load float, float* %src.addr68_2_0, align 4
  br label %src.addr68.exit

src.addr68.case.124:                              ; preds = %src.addr68.case.2
  %_2_128 = load float, float* %src.addr68_2_1, align 4
  br label %src.addr68.exit

src.addr68.case.225:                              ; preds = %src.addr68.case.2
  %_2_229 = load float, float* %src.addr68_2_2, align 4
  br label %src.addr68.exit

src.addr68.case.326:                              ; preds = %src.addr68.case.2
  %_2_330 = load float, float* %src.addr68_2_3, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.336 [
    i2 0, label %src.addr68.case.033
    i2 1, label %src.addr68.case.134
    i2 -2, label %src.addr68.case.235
  ]

src.addr68.case.033:                              ; preds = %src.addr68.case.3
  %_3_037 = load float, float* %src.addr68_3_0, align 4
  br label %src.addr68.exit

src.addr68.case.134:                              ; preds = %src.addr68.case.3
  %_3_138 = load float, float* %src.addr68_3_1, align 4
  br label %src.addr68.exit

src.addr68.case.235:                              ; preds = %src.addr68.case.3
  %_3_239 = load float, float* %src.addr68_3_2, align 4
  br label %src.addr68.exit

src.addr68.case.336:                              ; preds = %src.addr68.case.3
  %_3_340 = load float, float* %src.addr68_3_3, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.336, %src.addr68.case.235, %src.addr68.case.134, %src.addr68.case.033, %src.addr68.case.326, %src.addr68.case.225, %src.addr68.case.124, %src.addr68.case.023, %src.addr68.case.316, %src.addr68.case.215, %src.addr68.case.114, %src.addr68.case.013, %src.addr68.case.36, %src.addr68.case.25, %src.addr68.case.14, %src.addr68.case.03
  %10 = phi float [ %_2_027, %src.addr68.case.023 ], [ %_2_128, %src.addr68.case.124 ], [ %_2_229, %src.addr68.case.225 ], [ %_2_330, %src.addr68.case.326 ], [ %_1_017, %src.addr68.case.013 ], [ %_1_118, %src.addr68.case.114 ], [ %_1_219, %src.addr68.case.215 ], [ %_1_320, %src.addr68.case.316 ], [ %_0_07, %src.addr68.case.03 ], [ %_0_18, %src.addr68.case.14 ], [ %_0_29, %src.addr68.case.25 ], [ %_0_310, %src.addr68.case.36 ], [ %_3_037, %src.addr68.case.033 ], [ %_3_138, %src.addr68.case.134 ], [ %_3_239, %src.addr68.case.235 ], [ %_3_340, %src.addr68.case.336 ]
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.17.18([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0" %_0, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1" %_1, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2" %_2, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3" %_3, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4" %_4, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5" %_5, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6" %_6, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7" %_7) #2 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [512 x [4096 x float]]* %_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 8
  %5 = udiv i64 %for.loop.idx10, 8
  %6 = trunc i64 %4 to i3
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %src.addr68_0 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_0, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_1 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_1, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_2 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_2, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_3 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_3, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_4 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_4, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_5 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_5, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_6 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_6, i64 0, i64 %5, i64 %for.loop.idx39
  %src.addr68_7 = getelementptr [512 x [4096 x float]], [512 x [4096 x float]]* %_7, i64 0, i64 %5, i64 %for.loop.idx39
  switch i3 %6, label %src.addr68.case.7 [
    i3 0, label %src.addr68.case.0
    i3 1, label %src.addr68.case.1
    i3 2, label %src.addr68.case.2
    i3 3, label %src.addr68.case.3
    i3 -4, label %src.addr68.case.4
    i3 -3, label %src.addr68.case.5
    i3 -2, label %src.addr68.case.6
  ]

src.addr68.case.0:                                ; preds = %for.loop2
  %_01 = load float, float* %src.addr68_0, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  %_12 = load float, float* %src.addr68_1, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %for.loop2
  %_23 = load float, float* %src.addr68_2, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %for.loop2
  %_34 = load float, float* %src.addr68_3, align 4
  br label %src.addr68.exit

src.addr68.case.4:                                ; preds = %for.loop2
  %_45 = load float, float* %src.addr68_4, align 4
  br label %src.addr68.exit

src.addr68.case.5:                                ; preds = %for.loop2
  %_56 = load float, float* %src.addr68_5, align 4
  br label %src.addr68.exit

src.addr68.case.6:                                ; preds = %for.loop2
  %_67 = load float, float* %src.addr68_6, align 4
  br label %src.addr68.exit

src.addr68.case.7:                                ; preds = %for.loop2
  %_78 = load float, float* %src.addr68_7, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.7, %src.addr68.case.6, %src.addr68.case.5, %src.addr68.case.4, %src.addr68.case.3, %src.addr68.case.2, %src.addr68.case.1, %src.addr68.case.0
  %7 = phi float [ %_01, %src.addr68.case.0 ], [ %_12, %src.addr68.case.1 ], [ %_23, %src.addr68.case.2 ], [ %_34, %src.addr68.case.3 ], [ %_45, %src.addr68.case.4 ], [ %_56, %src.addr68.case.5 ], [ %_67, %src.addr68.case.6 ], [ %_78, %src.addr68.case.7 ]
  store float %7, float* %dst.addr57, align 4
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.19.20([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0" %_0, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1" %_1, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2" %_2, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3" %_3, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4" %_4, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5" %_5, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6" %_6, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7" %_7, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.8" %_8, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.9" %_9, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.10" %_10, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.11" %_11, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.12" %_12, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.13" %_13, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.14" %_14, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.15" %_15) #2 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [4096 x [256 x float]]* %_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %4 = urem i64 %for.loop.idx39, 16
  %5 = udiv i64 %for.loop.idx39, 16
  %src.addr68_0 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_0, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_1 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_1, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_2 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_2, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_3 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_3, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_4 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_4, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_5 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_5, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_6 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_6, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_7 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_7, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_8 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_8, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_9 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_9, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_10 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_10, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_11 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_11, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_12 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_12, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_13 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_13, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_14 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_14, i64 0, i64 %for.loop.idx10, i64 %5
  %src.addr68_15 = getelementptr [4096 x [256 x float]], [4096 x [256 x float]]* %_15, i64 0, i64 %for.loop.idx10, i64 %5
  %6 = trunc i64 %4 to i4
  switch i4 %6, label %src.addr68.case.15 [
    i4 0, label %src.addr68.case.0
    i4 1, label %src.addr68.case.1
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
    i4 -2, label %src.addr68.case.14
  ]

src.addr68.case.0:                                ; preds = %for.loop2
  %_01 = load float, float* %src.addr68_0, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  %_16 = load float, float* %src.addr68_1, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %for.loop2
  %_27 = load float, float* %src.addr68_2, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %for.loop2
  %_38 = load float, float* %src.addr68_3, align 4
  br label %src.addr68.exit

src.addr68.case.4:                                ; preds = %for.loop2
  %_49 = load float, float* %src.addr68_4, align 4
  br label %src.addr68.exit

src.addr68.case.5:                                ; preds = %for.loop2
  %_510 = load float, float* %src.addr68_5, align 4
  br label %src.addr68.exit

src.addr68.case.6:                                ; preds = %for.loop2
  %_611 = load float, float* %src.addr68_6, align 4
  br label %src.addr68.exit

src.addr68.case.7:                                ; preds = %for.loop2
  %_712 = load float, float* %src.addr68_7, align 4
  br label %src.addr68.exit

src.addr68.case.8:                                ; preds = %for.loop2
  %_813 = load float, float* %src.addr68_8, align 4
  br label %src.addr68.exit

src.addr68.case.9:                                ; preds = %for.loop2
  %_914 = load float, float* %src.addr68_9, align 4
  br label %src.addr68.exit

src.addr68.case.10:                               ; preds = %for.loop2
  %_1015 = load float, float* %src.addr68_10, align 4
  br label %src.addr68.exit

src.addr68.case.11:                               ; preds = %for.loop2
  %_1116 = load float, float* %src.addr68_11, align 4
  br label %src.addr68.exit

src.addr68.case.12:                               ; preds = %for.loop2
  %_1217 = load float, float* %src.addr68_12, align 4
  br label %src.addr68.exit

src.addr68.case.13:                               ; preds = %for.loop2
  %_1318 = load float, float* %src.addr68_13, align 4
  br label %src.addr68.exit

src.addr68.case.14:                               ; preds = %for.loop2
  %_1419 = load float, float* %src.addr68_14, align 4
  br label %src.addr68.exit

src.addr68.case.15:                               ; preds = %for.loop2
  %_1520 = load float, float* %src.addr68_15, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.15, %src.addr68.case.14, %src.addr68.case.13, %src.addr68.case.12, %src.addr68.case.11, %src.addr68.case.10, %src.addr68.case.9, %src.addr68.case.8, %src.addr68.case.7, %src.addr68.case.6, %src.addr68.case.5, %src.addr68.case.4, %src.addr68.case.3, %src.addr68.case.2, %src.addr68.case.1, %src.addr68.case.0
  %7 = phi float [ %_01, %src.addr68.case.0 ], [ %_16, %src.addr68.case.1 ], [ %_27, %src.addr68.case.2 ], [ %_38, %src.addr68.case.3 ], [ %_49, %src.addr68.case.4 ], [ %_510, %src.addr68.case.5 ], [ %_611, %src.addr68.case.6 ], [ %_712, %src.addr68.case.7 ], [ %_813, %src.addr68.case.8 ], [ %_914, %src.addr68.case.9 ], [ %_1015, %src.addr68.case.10 ], [ %_1116, %src.addr68.case.11 ], [ %_1217, %src.addr68.case.12 ], [ %_1318, %src.addr68.case.13 ], [ %_1419, %src.addr68.case.14 ], [ %_1520, %src.addr68.case.15 ]
  store float %7, float* %dst.addr57, align 4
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
define internal void @onebyonecpy_hls.p0a4096a4096f32.21.22([4096 x [4096 x float]]* noalias "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="0", [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.0" %_2_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.1" %_2_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.2" %_2_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.3" %_2_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.0" %_3_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.1" %_3_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.2" %_3_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.3" %_3_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4.0" %_4_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4.1" %_4_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4.2" %_4_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.4.3" %_4_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5.0" %_5_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5.1" %_5_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5.2" %_5_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.5.3" %_5_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6.0" %_6_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6.1" %_6_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6.2" %_6_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.6.3" %_6_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7.0" %_7_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7.1" %_7_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7.2" %_7_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.7.3" %_7_3) #2 {
entry:
  %1 = icmp eq [4096 x [4096 x float]]* %0, null
  %2 = icmp eq [512 x [1024 x float]]* %_0_0, null
  %3 = or i1 %1, %2
  br i1 %3, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  %4 = urem i64 %for.loop.idx10, 8
  %5 = udiv i64 %for.loop.idx10, 8
  %6 = trunc i64 %4 to i3
  br label %for.loop2

for.loop2:                                        ; preds = %src.addr68.exit, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %src.addr68.exit ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %7 = urem i64 %for.loop.idx39, 4
  %8 = udiv i64 %for.loop.idx39, 4
  %src.addr68_0_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_0, i64 0, i64 %5, i64 %8
  %src.addr68_0_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_1, i64 0, i64 %5, i64 %8
  %src.addr68_0_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_2, i64 0, i64 %5, i64 %8
  %src.addr68_0_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_0_3, i64 0, i64 %5, i64 %8
  %src.addr68_1_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_0, i64 0, i64 %5, i64 %8
  %src.addr68_1_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_1, i64 0, i64 %5, i64 %8
  %src.addr68_1_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_2, i64 0, i64 %5, i64 %8
  %src.addr68_1_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_1_3, i64 0, i64 %5, i64 %8
  %src.addr68_2_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_0, i64 0, i64 %5, i64 %8
  %src.addr68_2_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_1, i64 0, i64 %5, i64 %8
  %src.addr68_2_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_2, i64 0, i64 %5, i64 %8
  %src.addr68_2_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_2_3, i64 0, i64 %5, i64 %8
  %src.addr68_3_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_0, i64 0, i64 %5, i64 %8
  %src.addr68_3_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_1, i64 0, i64 %5, i64 %8
  %src.addr68_3_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_2, i64 0, i64 %5, i64 %8
  %src.addr68_3_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_3_3, i64 0, i64 %5, i64 %8
  %src.addr68_4_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_0, i64 0, i64 %5, i64 %8
  %src.addr68_4_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_1, i64 0, i64 %5, i64 %8
  %src.addr68_4_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_2, i64 0, i64 %5, i64 %8
  %src.addr68_4_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_4_3, i64 0, i64 %5, i64 %8
  %src.addr68_5_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_0, i64 0, i64 %5, i64 %8
  %src.addr68_5_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_1, i64 0, i64 %5, i64 %8
  %src.addr68_5_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_2, i64 0, i64 %5, i64 %8
  %src.addr68_5_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_5_3, i64 0, i64 %5, i64 %8
  %src.addr68_6_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_0, i64 0, i64 %5, i64 %8
  %src.addr68_6_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_1, i64 0, i64 %5, i64 %8
  %src.addr68_6_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_2, i64 0, i64 %5, i64 %8
  %src.addr68_6_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_6_3, i64 0, i64 %5, i64 %8
  %src.addr68_7_0 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_0, i64 0, i64 %5, i64 %8
  %src.addr68_7_1 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_1, i64 0, i64 %5, i64 %8
  %src.addr68_7_2 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_2, i64 0, i64 %5, i64 %8
  %src.addr68_7_3 = getelementptr [512 x [1024 x float]], [512 x [1024 x float]]* %_7_3, i64 0, i64 %5, i64 %8
  %9 = trunc i64 %7 to i2
  switch i3 %6, label %src.addr68.case.7 [
    i3 0, label %src.addr68.case.0
    i3 1, label %src.addr68.case.1
    i3 2, label %src.addr68.case.2
    i3 3, label %src.addr68.case.3
    i3 -4, label %src.addr68.case.4
    i3 -3, label %src.addr68.case.5
    i3 -2, label %src.addr68.case.6
  ]

src.addr68.case.0:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.36 [
    i2 0, label %src.addr68.case.03
    i2 1, label %src.addr68.case.14
    i2 -2, label %src.addr68.case.25
  ]

src.addr68.case.03:                               ; preds = %src.addr68.case.0
  %_0_07 = load float, float* %src.addr68_0_0, align 4
  br label %src.addr68.exit

src.addr68.case.14:                               ; preds = %src.addr68.case.0
  %_0_18 = load float, float* %src.addr68_0_1, align 4
  br label %src.addr68.exit

src.addr68.case.25:                               ; preds = %src.addr68.case.0
  %_0_29 = load float, float* %src.addr68_0_2, align 4
  br label %src.addr68.exit

src.addr68.case.36:                               ; preds = %src.addr68.case.0
  %_0_310 = load float, float* %src.addr68_0_3, align 4
  br label %src.addr68.exit

src.addr68.case.1:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.316 [
    i2 0, label %src.addr68.case.013
    i2 1, label %src.addr68.case.114
    i2 -2, label %src.addr68.case.215
  ]

src.addr68.case.013:                              ; preds = %src.addr68.case.1
  %_1_017 = load float, float* %src.addr68_1_0, align 4
  br label %src.addr68.exit

src.addr68.case.114:                              ; preds = %src.addr68.case.1
  %_1_118 = load float, float* %src.addr68_1_1, align 4
  br label %src.addr68.exit

src.addr68.case.215:                              ; preds = %src.addr68.case.1
  %_1_219 = load float, float* %src.addr68_1_2, align 4
  br label %src.addr68.exit

src.addr68.case.316:                              ; preds = %src.addr68.case.1
  %_1_320 = load float, float* %src.addr68_1_3, align 4
  br label %src.addr68.exit

src.addr68.case.2:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.326 [
    i2 0, label %src.addr68.case.023
    i2 1, label %src.addr68.case.124
    i2 -2, label %src.addr68.case.225
  ]

src.addr68.case.023:                              ; preds = %src.addr68.case.2
  %_2_027 = load float, float* %src.addr68_2_0, align 4
  br label %src.addr68.exit

src.addr68.case.124:                              ; preds = %src.addr68.case.2
  %_2_128 = load float, float* %src.addr68_2_1, align 4
  br label %src.addr68.exit

src.addr68.case.225:                              ; preds = %src.addr68.case.2
  %_2_229 = load float, float* %src.addr68_2_2, align 4
  br label %src.addr68.exit

src.addr68.case.326:                              ; preds = %src.addr68.case.2
  %_2_330 = load float, float* %src.addr68_2_3, align 4
  br label %src.addr68.exit

src.addr68.case.3:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.336 [
    i2 0, label %src.addr68.case.033
    i2 1, label %src.addr68.case.134
    i2 -2, label %src.addr68.case.235
  ]

src.addr68.case.033:                              ; preds = %src.addr68.case.3
  %_3_037 = load float, float* %src.addr68_3_0, align 4
  br label %src.addr68.exit

src.addr68.case.134:                              ; preds = %src.addr68.case.3
  %_3_138 = load float, float* %src.addr68_3_1, align 4
  br label %src.addr68.exit

src.addr68.case.235:                              ; preds = %src.addr68.case.3
  %_3_239 = load float, float* %src.addr68_3_2, align 4
  br label %src.addr68.exit

src.addr68.case.336:                              ; preds = %src.addr68.case.3
  %_3_340 = load float, float* %src.addr68_3_3, align 4
  br label %src.addr68.exit

src.addr68.case.4:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.346 [
    i2 0, label %src.addr68.case.043
    i2 1, label %src.addr68.case.144
    i2 -2, label %src.addr68.case.245
  ]

src.addr68.case.043:                              ; preds = %src.addr68.case.4
  %_4_047 = load float, float* %src.addr68_4_0, align 4
  br label %src.addr68.exit

src.addr68.case.144:                              ; preds = %src.addr68.case.4
  %_4_148 = load float, float* %src.addr68_4_1, align 4
  br label %src.addr68.exit

src.addr68.case.245:                              ; preds = %src.addr68.case.4
  %_4_249 = load float, float* %src.addr68_4_2, align 4
  br label %src.addr68.exit

src.addr68.case.346:                              ; preds = %src.addr68.case.4
  %_4_350 = load float, float* %src.addr68_4_3, align 4
  br label %src.addr68.exit

src.addr68.case.5:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.356 [
    i2 0, label %src.addr68.case.053
    i2 1, label %src.addr68.case.154
    i2 -2, label %src.addr68.case.255
  ]

src.addr68.case.053:                              ; preds = %src.addr68.case.5
  %_5_057 = load float, float* %src.addr68_5_0, align 4
  br label %src.addr68.exit

src.addr68.case.154:                              ; preds = %src.addr68.case.5
  %_5_158 = load float, float* %src.addr68_5_1, align 4
  br label %src.addr68.exit

src.addr68.case.255:                              ; preds = %src.addr68.case.5
  %_5_259 = load float, float* %src.addr68_5_2, align 4
  br label %src.addr68.exit

src.addr68.case.356:                              ; preds = %src.addr68.case.5
  %_5_360 = load float, float* %src.addr68_5_3, align 4
  br label %src.addr68.exit

src.addr68.case.6:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.366 [
    i2 0, label %src.addr68.case.063
    i2 1, label %src.addr68.case.164
    i2 -2, label %src.addr68.case.265
  ]

src.addr68.case.063:                              ; preds = %src.addr68.case.6
  %_6_067 = load float, float* %src.addr68_6_0, align 4
  br label %src.addr68.exit

src.addr68.case.164:                              ; preds = %src.addr68.case.6
  %_6_168 = load float, float* %src.addr68_6_1, align 4
  br label %src.addr68.exit

src.addr68.case.265:                              ; preds = %src.addr68.case.6
  %_6_269 = load float, float* %src.addr68_6_2, align 4
  br label %src.addr68.exit

src.addr68.case.366:                              ; preds = %src.addr68.case.6
  %_6_370 = load float, float* %src.addr68_6_3, align 4
  br label %src.addr68.exit

src.addr68.case.7:                                ; preds = %for.loop2
  switch i2 %9, label %src.addr68.case.376 [
    i2 0, label %src.addr68.case.073
    i2 1, label %src.addr68.case.174
    i2 -2, label %src.addr68.case.275
  ]

src.addr68.case.073:                              ; preds = %src.addr68.case.7
  %_7_077 = load float, float* %src.addr68_7_0, align 4
  br label %src.addr68.exit

src.addr68.case.174:                              ; preds = %src.addr68.case.7
  %_7_178 = load float, float* %src.addr68_7_1, align 4
  br label %src.addr68.exit

src.addr68.case.275:                              ; preds = %src.addr68.case.7
  %_7_279 = load float, float* %src.addr68_7_2, align 4
  br label %src.addr68.exit

src.addr68.case.376:                              ; preds = %src.addr68.case.7
  %_7_380 = load float, float* %src.addr68_7_3, align 4
  br label %src.addr68.exit

src.addr68.exit:                                  ; preds = %src.addr68.case.376, %src.addr68.case.275, %src.addr68.case.174, %src.addr68.case.073, %src.addr68.case.366, %src.addr68.case.265, %src.addr68.case.164, %src.addr68.case.063, %src.addr68.case.356, %src.addr68.case.255, %src.addr68.case.154, %src.addr68.case.053, %src.addr68.case.346, %src.addr68.case.245, %src.addr68.case.144, %src.addr68.case.043, %src.addr68.case.336, %src.addr68.case.235, %src.addr68.case.134, %src.addr68.case.033, %src.addr68.case.326, %src.addr68.case.225, %src.addr68.case.124, %src.addr68.case.023, %src.addr68.case.316, %src.addr68.case.215, %src.addr68.case.114, %src.addr68.case.013, %src.addr68.case.36, %src.addr68.case.25, %src.addr68.case.14, %src.addr68.case.03
  %10 = phi float [ %_6_067, %src.addr68.case.063 ], [ %_6_168, %src.addr68.case.164 ], [ %_6_269, %src.addr68.case.265 ], [ %_6_370, %src.addr68.case.366 ], [ %_5_057, %src.addr68.case.053 ], [ %_5_158, %src.addr68.case.154 ], [ %_5_259, %src.addr68.case.255 ], [ %_5_360, %src.addr68.case.356 ], [ %_4_047, %src.addr68.case.043 ], [ %_4_148, %src.addr68.case.144 ], [ %_4_249, %src.addr68.case.245 ], [ %_4_350, %src.addr68.case.346 ], [ %_3_037, %src.addr68.case.033 ], [ %_3_138, %src.addr68.case.134 ], [ %_3_239, %src.addr68.case.235 ], [ %_3_340, %src.addr68.case.336 ], [ %_2_027, %src.addr68.case.023 ], [ %_2_128, %src.addr68.case.124 ], [ %_2_229, %src.addr68.case.225 ], [ %_2_330, %src.addr68.case.326 ], [ %_1_017, %src.addr68.case.013 ], [ %_1_118, %src.addr68.case.114 ], [ %_1_219, %src.addr68.case.215 ], [ %_1_320, %src.addr68.case.316 ], [ %_0_07, %src.addr68.case.03 ], [ %_0_18, %src.addr68.case.14 ], [ %_0_29, %src.addr68.case.25 ], [ %_0_310, %src.addr68.case.36 ], [ %_7_077, %src.addr68.case.073 ], [ %_7_178, %src.addr68.case.174 ], [ %_7_279, %src.addr68.case.275 ], [ %_7_380, %src.addr68.case.376 ]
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
define internal void @copy_out([4096 x [4096 x float]]* noalias "orig.arg.no"="0", [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.0" %_2_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.1" %_2_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.2" %_2_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.3" %_2_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.0" %_3_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.1" %_3_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.2" %_3_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.3" %_3_3, [4096 x [4096 x float]]* noalias "orig.arg.no"="2", [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0" %_0, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1" %_1, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.2" %_2, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.3" %_3, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.4" %_4, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.5" %_5, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.6" %_6, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.7" %_7, [4096 x [4096 x float]]* noalias "orig.arg.no"="4", [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.0" %_01, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.1" %_12, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.2" %_23, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.3" %_34, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.4" %_45, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.5" %_56, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.6" %_67, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.7" %_78, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.8" %_8, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.9" %_9, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.10" %_10, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.11" %_11, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.12" %_129, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.13" %_13, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.14" %_14, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.15" %_15, [4096 x [4096 x float]]* noalias "orig.arg.no"="6", [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.0" %_0_010, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.1" %_0_111, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.2" %_0_212, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.3" %_0_313, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.0" %_1_014, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.1" %_1_115, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.2" %_1_216, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.3" %_1_317, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.0" %_2_018, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.1" %_2_119, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.2" %_2_220, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.3" %_2_321, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.0" %_3_022, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.1" %_3_123, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.2" %_3_224, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.3" %_3_325, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.0" %_4_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.1" %_4_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.2" %_4_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.3" %_4_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.0" %_5_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.1" %_5_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.2" %_5_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.3" %_5_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.0" %_6_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.1" %_6_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.2" %_6_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.3" %_6_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.0" %_7_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.1" %_7_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.2" %_7_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.3" %_7_3) #4 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.15.16([4096 x [4096 x float]]* %0, [1024 x [1024 x float]]* %_0_0, [1024 x [1024 x float]]* %_0_1, [1024 x [1024 x float]]* %_0_2, [1024 x [1024 x float]]* %_0_3, [1024 x [1024 x float]]* %_1_0, [1024 x [1024 x float]]* %_1_1, [1024 x [1024 x float]]* %_1_2, [1024 x [1024 x float]]* %_1_3, [1024 x [1024 x float]]* %_2_0, [1024 x [1024 x float]]* %_2_1, [1024 x [1024 x float]]* %_2_2, [1024 x [1024 x float]]* %_2_3, [1024 x [1024 x float]]* %_3_0, [1024 x [1024 x float]]* %_3_1, [1024 x [1024 x float]]* %_3_2, [1024 x [1024 x float]]* %_3_3)
  call void @onebyonecpy_hls.p0a4096a4096f32.17.18([4096 x [4096 x float]]* %1, [512 x [4096 x float]]* %_0, [512 x [4096 x float]]* %_1, [512 x [4096 x float]]* %_2, [512 x [4096 x float]]* %_3, [512 x [4096 x float]]* %_4, [512 x [4096 x float]]* %_5, [512 x [4096 x float]]* %_6, [512 x [4096 x float]]* %_7)
  call void @onebyonecpy_hls.p0a4096a4096f32.19.20([4096 x [4096 x float]]* %2, [4096 x [256 x float]]* %_01, [4096 x [256 x float]]* %_12, [4096 x [256 x float]]* %_23, [4096 x [256 x float]]* %_34, [4096 x [256 x float]]* %_45, [4096 x [256 x float]]* %_56, [4096 x [256 x float]]* %_67, [4096 x [256 x float]]* %_78, [4096 x [256 x float]]* %_8, [4096 x [256 x float]]* %_9, [4096 x [256 x float]]* %_10, [4096 x [256 x float]]* %_11, [4096 x [256 x float]]* %_129, [4096 x [256 x float]]* %_13, [4096 x [256 x float]]* %_14, [4096 x [256 x float]]* %_15)
  call void @onebyonecpy_hls.p0a4096a4096f32.21.22([4096 x [4096 x float]]* %3, [512 x [1024 x float]]* %_0_010, [512 x [1024 x float]]* %_0_111, [512 x [1024 x float]]* %_0_212, [512 x [1024 x float]]* %_0_313, [512 x [1024 x float]]* %_1_014, [512 x [1024 x float]]* %_1_115, [512 x [1024 x float]]* %_1_216, [512 x [1024 x float]]* %_1_317, [512 x [1024 x float]]* %_2_018, [512 x [1024 x float]]* %_2_119, [512 x [1024 x float]]* %_2_220, [512 x [1024 x float]]* %_2_321, [512 x [1024 x float]]* %_3_022, [512 x [1024 x float]]* %_3_123, [512 x [1024 x float]]* %_3_224, [512 x [1024 x float]]* %_3_325, [512 x [1024 x float]]* %_4_0, [512 x [1024 x float]]* %_4_1, [512 x [1024 x float]]* %_4_2, [512 x [1024 x float]]* %_4_3, [512 x [1024 x float]]* %_5_0, [512 x [1024 x float]]* %_5_1, [512 x [1024 x float]]* %_5_2, [512 x [1024 x float]]* %_5_3, [512 x [1024 x float]]* %_6_0, [512 x [1024 x float]]* %_6_1, [512 x [1024 x float]]* %_6_2, [512 x [1024 x float]]* %_6_3, [512 x [1024 x float]]* %_7_0, [512 x [1024 x float]]* %_7_1, [512 x [1024 x float]]* %_7_2, [512 x [1024 x float]]* %_7_3)
  ret void
}

declare void @apatb_test_2mm_hw(float, float, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*)

; Function Attrs: argmemonly noinline norecurse
define internal void @copy_back([4096 x [4096 x float]]* noalias "orig.arg.no"="0", [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.0" %_0_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.1" %_0_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.2" %_0_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.0.3" %_0_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.0" %_1_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.1" %_1_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.2" %_1_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.1.3" %_1_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.0" %_2_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.1" %_2_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.2" %_2_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.2.3" %_2_3, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.0" %_3_0, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.1" %_3_1, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.2" %_3_2, [1024 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="1" "unpacked"="1.3.3" %_3_3, [4096 x [4096 x float]]* noalias "orig.arg.no"="2", [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.0" %_0, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.1" %_1, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.2" %_2, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.3" %_3, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.4" %_4, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.5" %_5, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.6" %_6, [512 x [4096 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="3" "unpacked"="3.7" %_7, [4096 x [4096 x float]]* noalias "orig.arg.no"="4", [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.0" %_01, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.1" %_12, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.2" %_23, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.3" %_34, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.4" %_45, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.5" %_56, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.6" %_67, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.7" %_78, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.8" %_8, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.9" %_9, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.10" %_10, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.11" %_11, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.12" %_129, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.13" %_13, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.14" %_14, [4096 x [256 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="5" "unpacked"="5.15" %_15, [4096 x [4096 x float]]* noalias "orig.arg.no"="6", [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.0" %_0_010, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.1" %_0_111, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.2" %_0_212, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.0.3" %_0_313, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.0" %_1_014, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.1" %_1_115, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.2" %_1_216, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.1.3" %_1_317, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.0" %_2_018, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.1" %_2_119, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.2" %_2_220, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.2.3" %_2_321, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.0" %_3_022, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.1" %_3_123, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.2" %_3_224, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.3.3" %_3_325, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.0" %_4_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.1" %_4_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.2" %_4_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.4.3" %_4_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.0" %_5_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.1" %_5_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.2" %_5_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.5.3" %_5_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.0" %_6_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.1" %_6_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.2" %_6_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.6.3" %_6_3, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.0" %_7_0, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.1" %_7_1, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.2" %_7_2, [512 x [1024 x float]]* noalias readonly "fpga.caller.interfaces"="layout_transformed" "orig.arg.no"="7" "unpacked"="7.7.3" %_7_3) #4 {
entry:
  call void @onebyonecpy_hls.p0a4096a4096f32.21.22([4096 x [4096 x float]]* %3, [512 x [1024 x float]]* %_0_010, [512 x [1024 x float]]* %_0_111, [512 x [1024 x float]]* %_0_212, [512 x [1024 x float]]* %_0_313, [512 x [1024 x float]]* %_1_014, [512 x [1024 x float]]* %_1_115, [512 x [1024 x float]]* %_1_216, [512 x [1024 x float]]* %_1_317, [512 x [1024 x float]]* %_2_018, [512 x [1024 x float]]* %_2_119, [512 x [1024 x float]]* %_2_220, [512 x [1024 x float]]* %_2_321, [512 x [1024 x float]]* %_3_022, [512 x [1024 x float]]* %_3_123, [512 x [1024 x float]]* %_3_224, [512 x [1024 x float]]* %_3_325, [512 x [1024 x float]]* %_4_0, [512 x [1024 x float]]* %_4_1, [512 x [1024 x float]]* %_4_2, [512 x [1024 x float]]* %_4_3, [512 x [1024 x float]]* %_5_0, [512 x [1024 x float]]* %_5_1, [512 x [1024 x float]]* %_5_2, [512 x [1024 x float]]* %_5_3, [512 x [1024 x float]]* %_6_0, [512 x [1024 x float]]* %_6_1, [512 x [1024 x float]]* %_6_2, [512 x [1024 x float]]* %_6_3, [512 x [1024 x float]]* %_7_0, [512 x [1024 x float]]* %_7_1, [512 x [1024 x float]]* %_7_2, [512 x [1024 x float]]* %_7_3)
  ret void
}

define void @test_2mm_hw_stub_wrapper(float, float, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [1024 x [1024 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [512 x [4096 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [4096 x [256 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*, [512 x [1024 x float]]*) #5 {
entry:
  %malloccall = tail call i8* @malloc(i64 67108864)
  %74 = bitcast i8* %malloccall to [4096 x [4096 x float]]*
  %malloccall1 = tail call i8* @malloc(i64 67108864)
  %75 = bitcast i8* %malloccall1 to [4096 x [4096 x float]]*
  %malloccall2 = tail call i8* @malloc(i64 67108864)
  %76 = bitcast i8* %malloccall2 to [4096 x [4096 x float]]*
  %malloccall3 = tail call i8* @malloc(i64 67108864)
  %77 = bitcast i8* %malloccall3 to [4096 x [4096 x float]]*
  call void @copy_out([4096 x [4096 x float]]* %74, [1024 x [1024 x float]]* %2, [1024 x [1024 x float]]* %3, [1024 x [1024 x float]]* %4, [1024 x [1024 x float]]* %5, [1024 x [1024 x float]]* %6, [1024 x [1024 x float]]* %7, [1024 x [1024 x float]]* %8, [1024 x [1024 x float]]* %9, [1024 x [1024 x float]]* %10, [1024 x [1024 x float]]* %11, [1024 x [1024 x float]]* %12, [1024 x [1024 x float]]* %13, [1024 x [1024 x float]]* %14, [1024 x [1024 x float]]* %15, [1024 x [1024 x float]]* %16, [1024 x [1024 x float]]* %17, [4096 x [4096 x float]]* %75, [512 x [4096 x float]]* %18, [512 x [4096 x float]]* %19, [512 x [4096 x float]]* %20, [512 x [4096 x float]]* %21, [512 x [4096 x float]]* %22, [512 x [4096 x float]]* %23, [512 x [4096 x float]]* %24, [512 x [4096 x float]]* %25, [4096 x [4096 x float]]* %76, [4096 x [256 x float]]* %26, [4096 x [256 x float]]* %27, [4096 x [256 x float]]* %28, [4096 x [256 x float]]* %29, [4096 x [256 x float]]* %30, [4096 x [256 x float]]* %31, [4096 x [256 x float]]* %32, [4096 x [256 x float]]* %33, [4096 x [256 x float]]* %34, [4096 x [256 x float]]* %35, [4096 x [256 x float]]* %36, [4096 x [256 x float]]* %37, [4096 x [256 x float]]* %38, [4096 x [256 x float]]* %39, [4096 x [256 x float]]* %40, [4096 x [256 x float]]* %41, [4096 x [4096 x float]]* %77, [512 x [1024 x float]]* %42, [512 x [1024 x float]]* %43, [512 x [1024 x float]]* %44, [512 x [1024 x float]]* %45, [512 x [1024 x float]]* %46, [512 x [1024 x float]]* %47, [512 x [1024 x float]]* %48, [512 x [1024 x float]]* %49, [512 x [1024 x float]]* %50, [512 x [1024 x float]]* %51, [512 x [1024 x float]]* %52, [512 x [1024 x float]]* %53, [512 x [1024 x float]]* %54, [512 x [1024 x float]]* %55, [512 x [1024 x float]]* %56, [512 x [1024 x float]]* %57, [512 x [1024 x float]]* %58, [512 x [1024 x float]]* %59, [512 x [1024 x float]]* %60, [512 x [1024 x float]]* %61, [512 x [1024 x float]]* %62, [512 x [1024 x float]]* %63, [512 x [1024 x float]]* %64, [512 x [1024 x float]]* %65, [512 x [1024 x float]]* %66, [512 x [1024 x float]]* %67, [512 x [1024 x float]]* %68, [512 x [1024 x float]]* %69, [512 x [1024 x float]]* %70, [512 x [1024 x float]]* %71, [512 x [1024 x float]]* %72, [512 x [1024 x float]]* %73)
  %78 = bitcast [4096 x [4096 x float]]* %74 to [4096 x float]*
  %79 = bitcast [4096 x [4096 x float]]* %75 to [4096 x float]*
  %80 = bitcast [4096 x [4096 x float]]* %76 to [4096 x float]*
  %81 = bitcast [4096 x [4096 x float]]* %77 to [4096 x float]*
  call void @test_2mm_hw_stub(float %0, float %1, [4096 x float]* %78, [4096 x float]* %79, [4096 x float]* %80, [4096 x float]* %81)
  call void @copy_in([4096 x [4096 x float]]* %74, [1024 x [1024 x float]]* %2, [1024 x [1024 x float]]* %3, [1024 x [1024 x float]]* %4, [1024 x [1024 x float]]* %5, [1024 x [1024 x float]]* %6, [1024 x [1024 x float]]* %7, [1024 x [1024 x float]]* %8, [1024 x [1024 x float]]* %9, [1024 x [1024 x float]]* %10, [1024 x [1024 x float]]* %11, [1024 x [1024 x float]]* %12, [1024 x [1024 x float]]* %13, [1024 x [1024 x float]]* %14, [1024 x [1024 x float]]* %15, [1024 x [1024 x float]]* %16, [1024 x [1024 x float]]* %17, [4096 x [4096 x float]]* %75, [512 x [4096 x float]]* %18, [512 x [4096 x float]]* %19, [512 x [4096 x float]]* %20, [512 x [4096 x float]]* %21, [512 x [4096 x float]]* %22, [512 x [4096 x float]]* %23, [512 x [4096 x float]]* %24, [512 x [4096 x float]]* %25, [4096 x [4096 x float]]* %76, [4096 x [256 x float]]* %26, [4096 x [256 x float]]* %27, [4096 x [256 x float]]* %28, [4096 x [256 x float]]* %29, [4096 x [256 x float]]* %30, [4096 x [256 x float]]* %31, [4096 x [256 x float]]* %32, [4096 x [256 x float]]* %33, [4096 x [256 x float]]* %34, [4096 x [256 x float]]* %35, [4096 x [256 x float]]* %36, [4096 x [256 x float]]* %37, [4096 x [256 x float]]* %38, [4096 x [256 x float]]* %39, [4096 x [256 x float]]* %40, [4096 x [256 x float]]* %41, [4096 x [4096 x float]]* %77, [512 x [1024 x float]]* %42, [512 x [1024 x float]]* %43, [512 x [1024 x float]]* %44, [512 x [1024 x float]]* %45, [512 x [1024 x float]]* %46, [512 x [1024 x float]]* %47, [512 x [1024 x float]]* %48, [512 x [1024 x float]]* %49, [512 x [1024 x float]]* %50, [512 x [1024 x float]]* %51, [512 x [1024 x float]]* %52, [512 x [1024 x float]]* %53, [512 x [1024 x float]]* %54, [512 x [1024 x float]]* %55, [512 x [1024 x float]]* %56, [512 x [1024 x float]]* %57, [512 x [1024 x float]]* %58, [512 x [1024 x float]]* %59, [512 x [1024 x float]]* %60, [512 x [1024 x float]]* %61, [512 x [1024 x float]]* %62, [512 x [1024 x float]]* %63, [512 x [1024 x float]]* %64, [512 x [1024 x float]]* %65, [512 x [1024 x float]]* %66, [512 x [1024 x float]]* %67, [512 x [1024 x float]]* %68, [512 x [1024 x float]]* %69, [512 x [1024 x float]]* %70, [512 x [1024 x float]]* %71, [512 x [1024 x float]]* %72, [512 x [1024 x float]]* %73)
  ret void
}

declare void @test_2mm_hw_stub(float, float, [4096 x float]*, [4096 x float]*, [4096 x float]*, [4096 x float]*)

attributes #0 = { inaccessiblememonly nounwind }
attributes #1 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #2 = { argmemonly noinline norecurse "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyin" }
attributes #4 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }
attributes #6 = { inaccessiblememonly nounwind "xlx.source"="user" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}
!datalayout.transforms.on.top = !{!5, !28, !42, !64}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
!5 = !{!6, !8, !11}
!6 = !{!7}
!7 = !{!"2", [4096 x [4096 x float]]* null}
!8 = !{!9, !10}
!9 = !{!"array_partition", !"type=Cyclic", !"dim=1", !"factor=4"}
!10 = !{!"array_partition", !"type=Cyclic", !"dim=2", !"factor=4"}
!11 = !{!12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27}
!12 = !{!"2.0.0", [1024 x [1024 x float]]* null}
!13 = !{!"2.0.1", [1024 x [1024 x float]]* null}
!14 = !{!"2.0.2", [1024 x [1024 x float]]* null}
!15 = !{!"2.0.3", [1024 x [1024 x float]]* null}
!16 = !{!"2.1.0", [1024 x [1024 x float]]* null}
!17 = !{!"2.1.1", [1024 x [1024 x float]]* null}
!18 = !{!"2.1.2", [1024 x [1024 x float]]* null}
!19 = !{!"2.1.3", [1024 x [1024 x float]]* null}
!20 = !{!"2.2.0", [1024 x [1024 x float]]* null}
!21 = !{!"2.2.1", [1024 x [1024 x float]]* null}
!22 = !{!"2.2.2", [1024 x [1024 x float]]* null}
!23 = !{!"2.2.3", [1024 x [1024 x float]]* null}
!24 = !{!"2.3.0", [1024 x [1024 x float]]* null}
!25 = !{!"2.3.1", [1024 x [1024 x float]]* null}
!26 = !{!"2.3.2", [1024 x [1024 x float]]* null}
!27 = !{!"2.3.3", [1024 x [1024 x float]]* null}
!28 = !{!29, !31, !33}
!29 = !{!30}
!30 = !{!"3", [4096 x [4096 x float]]* null}
!31 = !{!32}
!32 = !{!"array_partition", !"type=Cyclic", !"dim=1", !"factor=8"}
!33 = !{!34, !35, !36, !37, !38, !39, !40, !41}
!34 = !{!"3.0", [512 x [4096 x float]]* null}
!35 = !{!"3.1", [512 x [4096 x float]]* null}
!36 = !{!"3.2", [512 x [4096 x float]]* null}
!37 = !{!"3.3", [512 x [4096 x float]]* null}
!38 = !{!"3.4", [512 x [4096 x float]]* null}
!39 = !{!"3.5", [512 x [4096 x float]]* null}
!40 = !{!"3.6", [512 x [4096 x float]]* null}
!41 = !{!"3.7", [512 x [4096 x float]]* null}
!42 = !{!43, !45, !47}
!43 = !{!44}
!44 = !{!"4", [4096 x [4096 x float]]* null}
!45 = !{!46}
!46 = !{!"array_partition", !"type=Cyclic", !"dim=2", !"factor=16"}
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63}
!48 = !{!"4.0", [4096 x [256 x float]]* null}
!49 = !{!"4.1", [4096 x [256 x float]]* null}
!50 = !{!"4.2", [4096 x [256 x float]]* null}
!51 = !{!"4.3", [4096 x [256 x float]]* null}
!52 = !{!"4.4", [4096 x [256 x float]]* null}
!53 = !{!"4.5", [4096 x [256 x float]]* null}
!54 = !{!"4.6", [4096 x [256 x float]]* null}
!55 = !{!"4.7", [4096 x [256 x float]]* null}
!56 = !{!"4.8", [4096 x [256 x float]]* null}
!57 = !{!"4.9", [4096 x [256 x float]]* null}
!58 = !{!"4.10", [4096 x [256 x float]]* null}
!59 = !{!"4.11", [4096 x [256 x float]]* null}
!60 = !{!"4.12", [4096 x [256 x float]]* null}
!61 = !{!"4.13", [4096 x [256 x float]]* null}
!62 = !{!"4.14", [4096 x [256 x float]]* null}
!63 = !{!"4.15", [4096 x [256 x float]]* null}
!64 = !{!65, !67, !68}
!65 = !{!66}
!66 = !{!"5", [4096 x [4096 x float]]* null}
!67 = !{!32, !10}
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100}
!69 = !{!"5.0.0", [512 x [1024 x float]]* null}
!70 = !{!"5.0.1", [512 x [1024 x float]]* null}
!71 = !{!"5.0.2", [512 x [1024 x float]]* null}
!72 = !{!"5.0.3", [512 x [1024 x float]]* null}
!73 = !{!"5.1.0", [512 x [1024 x float]]* null}
!74 = !{!"5.1.1", [512 x [1024 x float]]* null}
!75 = !{!"5.1.2", [512 x [1024 x float]]* null}
!76 = !{!"5.1.3", [512 x [1024 x float]]* null}
!77 = !{!"5.2.0", [512 x [1024 x float]]* null}
!78 = !{!"5.2.1", [512 x [1024 x float]]* null}
!79 = !{!"5.2.2", [512 x [1024 x float]]* null}
!80 = !{!"5.2.3", [512 x [1024 x float]]* null}
!81 = !{!"5.3.0", [512 x [1024 x float]]* null}
!82 = !{!"5.3.1", [512 x [1024 x float]]* null}
!83 = !{!"5.3.2", [512 x [1024 x float]]* null}
!84 = !{!"5.3.3", [512 x [1024 x float]]* null}
!85 = !{!"5.4.0", [512 x [1024 x float]]* null}
!86 = !{!"5.4.1", [512 x [1024 x float]]* null}
!87 = !{!"5.4.2", [512 x [1024 x float]]* null}
!88 = !{!"5.4.3", [512 x [1024 x float]]* null}
!89 = !{!"5.5.0", [512 x [1024 x float]]* null}
!90 = !{!"5.5.1", [512 x [1024 x float]]* null}
!91 = !{!"5.5.2", [512 x [1024 x float]]* null}
!92 = !{!"5.5.3", [512 x [1024 x float]]* null}
!93 = !{!"5.6.0", [512 x [1024 x float]]* null}
!94 = !{!"5.6.1", [512 x [1024 x float]]* null}
!95 = !{!"5.6.2", [512 x [1024 x float]]* null}
!96 = !{!"5.6.3", [512 x [1024 x float]]* null}
!97 = !{!"5.7.0", [512 x [1024 x float]]* null}
!98 = !{!"5.7.1", [512 x [1024 x float]]* null}
!99 = !{!"5.7.2", [512 x [1024 x float]]* null}
!100 = !{!"5.7.3", [512 x [1024 x float]]* null}
!101 = !DILocation(line: 40, column: 9, scope: !102)
!102 = distinct !DISubprogram(name: "test_2mm", linkageName: "_Z8test_2mmffPA4096_fS0_S0_S0_", scope: !103, file: !103, line: 23, type: !104, isLocal: false, isDefinition: true, scopeLine: 30, flags: DIFlagPrototyped, isOptimized: false, unit: !111, variables: !4)
!103 = !DIFile(filename: "test_2mm_4096.cpp", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!104 = !DISubroutineType(types: !105)
!105 = !{null, !106, !106, !107, !107, !107, !107}
!106 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 131072, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 4096)
!111 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus, file: !112, producer: "clang version 7.0.0 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, imports: !113)
!112 = !DIFile(filename: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm/test_2mm_4096/test_2mm_4096/.autopilot/db/test_2mm_4096.pp.0.cpp", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!113 = !{!114, !119, !126, !130, !137, !141, !146, !148, !156, !160, !164, !178, !182, !186, !190, !194, !199, !203, !207, !211, !215, !223, !227, !231, !233, !237, !241, !246, !252, !256, !260, !262, !270, !274, !282, !284, !288, !292, !296, !300, !305, !309, !314, !315, !316, !317, !319, !320, !321, !322, !323, !324, !325, !429, !433, !439, !441, !443, !447, !449, !451, !453, !455, !457, !459, !461, !466, !470, !472, !474, !479, !481, !483, !485, !487, !489, !491, !494, !496, !498, !502, !506, !508, !510, !512, !514, !516, !518, !520, !522, !524, !526, !530, !534, !536, !538, !540, !542, !544, !546, !548, !550, !552, !554, !556, !558, !560, !562, !564, !568, !572, !576, !578, !580, !582, !584, !586, !588, !590, !592, !594, !598, !602, !606, !608, !610, !612, !616, !620, !624, !626, !628, !630, !632, !634, !636, !638, !640, !642, !644, !646, !648, !652, !656, !660, !662, !664, !666, !668, !672, !676, !678, !680, !682, !684, !686, !688, !692, !696, !698, !700, !702, !704, !708, !712, !716, !718, !720, !722, !724, !726, !728, !732, !736, !740, !742, !746, !750, !752, !754, !756, !758, !760, !762, !768, !773}
!114 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !115, entity: !116, file: !118, line: 58)
!115 = !DINamespace(name: "__gnu_debug", scope: null)
!116 = !DINamespace(name: "__debug", scope: !117)
!117 = !DINamespace(name: "std", scope: null)
!118 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/debug/debug.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!119 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !120, file: !125, line: 52)
!120 = !DISubprogram(name: "abs", scope: !121, file: !121, line: 848, type: !122, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!121 = !DIFile(filename: "/usr/include/stdlib.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!122 = !DISubroutineType(types: !123)
!123 = !{!124, !124}
!124 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!125 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/bits/std_abs.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!126 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !127, file: !129, line: 127)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !121, line: 63, baseType: !128)
!128 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !121, line: 59, size: 64, align: 32, flags: DIFlagFwdDecl, identifier: "_ZTS5div_t")
!129 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/cstdlib", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!130 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !131, file: !129, line: 128)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !121, line: 71, baseType: !132)
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !121, line: 67, size: 128, flags: DIFlagTypePassByValue, elements: !133, identifier: "_ZTS6ldiv_t")
!133 = !{!134, !136}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !132, file: !121, line: 69, baseType: !135, size: 64)
!135 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !132, file: !121, line: 70, baseType: !135, size: 64, offset: 64)
!137 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !138, file: !129, line: 130)
!138 = !DISubprogram(name: "abort", scope: !121, file: !121, line: 598, type: !139, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!139 = !DISubroutineType(types: !140)
!140 = !{null}
!141 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !142, file: !129, line: 134)
!142 = !DISubprogram(name: "atexit", scope: !121, file: !121, line: 602, type: !143, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!143 = !DISubroutineType(types: !144)
!144 = !{!124, !145}
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!146 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !147, file: !129, line: 137)
!147 = !DISubprogram(name: "at_quick_exit", scope: !121, file: !121, line: 607, type: !143, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!148 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !149, file: !129, line: 140)
!149 = !DISubprogram(name: "atof", scope: !121, file: !121, line: 102, type: !150, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!150 = !DISubroutineType(types: !151)
!151 = !{!152, !153}
!152 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 64)
!154 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !155)
!155 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !157, file: !129, line: 141)
!157 = !DISubprogram(name: "atoi", scope: !121, file: !121, line: 105, type: !158, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!158 = !DISubroutineType(types: !159)
!159 = !{!124, !153}
!160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !161, file: !129, line: 142)
!161 = !DISubprogram(name: "atol", scope: !121, file: !121, line: 108, type: !162, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!162 = !DISubroutineType(types: !163)
!163 = !{!135, !153}
!164 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !165, file: !129, line: 143)
!165 = !DISubprogram(name: "bsearch", scope: !121, file: !121, line: 828, type: !166, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!166 = !DISubroutineType(types: !167)
!167 = !{!168, !169, !169, !171, !171, !174}
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!170 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !172, line: 62, baseType: !173)
!172 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/lnx64/tools/clang-3.9-csynth/lib/clang/7.0.0/include/stddef.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!173 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "__compar_fn_t", file: !121, line: 816, baseType: !175)
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 64)
!176 = !DISubroutineType(types: !177)
!177 = !{!124, !169, !169}
!178 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !179, file: !129, line: 144)
!179 = !DISubprogram(name: "calloc", scope: !121, file: !121, line: 543, type: !180, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!180 = !DISubroutineType(types: !181)
!181 = !{!168, !171, !171}
!182 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !183, file: !129, line: 145)
!183 = !DISubprogram(name: "div", scope: !121, file: !121, line: 860, type: !184, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!184 = !DISubroutineType(types: !185)
!185 = !{!127, !124, !124}
!186 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !187, file: !129, line: 146)
!187 = !DISubprogram(name: "exit", scope: !121, file: !121, line: 624, type: !188, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!188 = !DISubroutineType(types: !189)
!189 = !{null, !124}
!190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !191, file: !129, line: 147)
!191 = !DISubprogram(name: "free", scope: !121, file: !121, line: 555, type: !192, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!192 = !DISubroutineType(types: !193)
!193 = !{null, !168}
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !195, file: !129, line: 148)
!195 = !DISubprogram(name: "getenv", scope: !121, file: !121, line: 641, type: !196, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!196 = !DISubroutineType(types: !197)
!197 = !{!198, !153}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!199 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !200, file: !129, line: 149)
!200 = !DISubprogram(name: "labs", scope: !121, file: !121, line: 849, type: !201, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!201 = !DISubroutineType(types: !202)
!202 = !{!135, !135}
!203 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !204, file: !129, line: 150)
!204 = !DISubprogram(name: "ldiv", scope: !121, file: !121, line: 862, type: !205, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!205 = !DISubroutineType(types: !206)
!206 = !{!131, !135, !135}
!207 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !208, file: !129, line: 151)
!208 = !DISubprogram(name: "malloc", scope: !121, file: !121, line: 540, type: !209, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!209 = !DISubroutineType(types: !210)
!210 = !{!168, !171}
!211 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !212, file: !129, line: 153)
!212 = !DISubprogram(name: "mblen", scope: !121, file: !121, line: 930, type: !213, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!213 = !DISubroutineType(types: !214)
!214 = !{!124, !153, !171}
!215 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !216, file: !129, line: 154)
!216 = !DISubprogram(name: "mbstowcs", scope: !121, file: !121, line: 941, type: !217, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!217 = !DISubroutineType(types: !218)
!218 = !{!171, !219, !222, !171}
!219 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !220)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 64)
!221 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!222 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !153)
!223 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !224, file: !129, line: 155)
!224 = !DISubprogram(name: "mbtowc", scope: !121, file: !121, line: 933, type: !225, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!225 = !DISubroutineType(types: !226)
!226 = !{!124, !219, !222, !171}
!227 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !228, file: !129, line: 157)
!228 = !DISubprogram(name: "qsort", scope: !121, file: !121, line: 838, type: !229, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!229 = !DISubroutineType(types: !230)
!230 = !{null, !168, !171, !171, !174}
!231 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !232, file: !129, line: 160)
!232 = !DISubprogram(name: "quick_exit", scope: !121, file: !121, line: 630, type: !188, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!233 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !234, file: !129, line: 163)
!234 = !DISubprogram(name: "rand", scope: !121, file: !121, line: 454, type: !235, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!235 = !DISubroutineType(types: !236)
!236 = !{!124}
!237 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !238, file: !129, line: 164)
!238 = !DISubprogram(name: "realloc", scope: !121, file: !121, line: 551, type: !239, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!239 = !DISubroutineType(types: !240)
!240 = !{!168, !168, !171}
!241 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !242, file: !129, line: 165)
!242 = !DISubprogram(name: "srand", scope: !121, file: !121, line: 456, type: !243, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!243 = !DISubroutineType(types: !244)
!244 = !{null, !245}
!245 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!246 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !247, file: !129, line: 166)
!247 = !DISubprogram(name: "strtod", scope: !121, file: !121, line: 118, type: !248, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!248 = !DISubroutineType(types: !249)
!249 = !{!152, !222, !250}
!250 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !251)
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 64)
!252 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !253, file: !129, line: 167)
!253 = !DISubprogram(name: "strtol", scope: !121, file: !121, line: 177, type: !254, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!254 = !DISubroutineType(types: !255)
!255 = !{!135, !222, !250, !124}
!256 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !257, file: !129, line: 168)
!257 = !DISubprogram(name: "strtoul", scope: !121, file: !121, line: 181, type: !258, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!258 = !DISubroutineType(types: !259)
!259 = !{!173, !222, !250, !124}
!260 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !261, file: !129, line: 169)
!261 = !DISubprogram(name: "system", scope: !121, file: !121, line: 791, type: !158, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !263, file: !129, line: 171)
!263 = !DISubprogram(name: "wcstombs", scope: !121, file: !121, line: 945, type: !264, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!264 = !DISubroutineType(types: !265)
!265 = !{!171, !266, !267, !171}
!266 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !198)
!267 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !268)
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 64)
!269 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !221)
!270 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !271, file: !129, line: 172)
!271 = !DISubprogram(name: "wctomb", scope: !121, file: !121, line: 937, type: !272, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!272 = !DISubroutineType(types: !273)
!273 = !{!124, !198, !221}
!274 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !276, file: !129, line: 200)
!275 = !DINamespace(name: "__gnu_cxx", scope: null)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !121, line: 81, baseType: !277)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !121, line: 77, size: 128, flags: DIFlagTypePassByValue, elements: !278, identifier: "_ZTS7lldiv_t")
!278 = !{!279, !281}
!279 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !277, file: !121, line: 79, baseType: !280, size: 64)
!280 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !277, file: !121, line: 80, baseType: !280, size: 64, offset: 64)
!282 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !283, file: !129, line: 206)
!283 = !DISubprogram(name: "_Exit", scope: !121, file: !121, line: 636, type: !188, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!284 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !285, file: !129, line: 210)
!285 = !DISubprogram(name: "llabs", scope: !121, file: !121, line: 852, type: !286, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!286 = !DISubroutineType(types: !287)
!287 = !{!280, !280}
!288 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !289, file: !129, line: 216)
!289 = !DISubprogram(name: "lldiv", scope: !121, file: !121, line: 866, type: !290, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!290 = !DISubroutineType(types: !291)
!291 = !{!276, !280, !280}
!292 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !293, file: !129, line: 227)
!293 = !DISubprogram(name: "atoll", scope: !121, file: !121, line: 113, type: !294, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!294 = !DISubroutineType(types: !295)
!295 = !{!280, !153}
!296 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !297, file: !129, line: 228)
!297 = !DISubprogram(name: "strtoll", scope: !121, file: !121, line: 201, type: !298, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!298 = !DISubroutineType(types: !299)
!299 = !{!280, !222, !250, !124}
!300 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !301, file: !129, line: 229)
!301 = !DISubprogram(name: "strtoull", scope: !121, file: !121, line: 206, type: !302, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!302 = !DISubroutineType(types: !303)
!303 = !{!304, !222, !250, !124}
!304 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!305 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !306, file: !129, line: 231)
!306 = !DISubprogram(name: "strtof", scope: !121, file: !121, line: 124, type: !307, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!307 = !DISubroutineType(types: !308)
!308 = !{!106, !222, !250}
!309 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !275, entity: !310, file: !129, line: 232)
!310 = !DISubprogram(name: "strtold", scope: !121, file: !121, line: 127, type: !311, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!311 = !DISubroutineType(types: !312)
!312 = !{!313, !222, !250}
!313 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!314 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !276, file: !129, line: 240)
!315 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !283, file: !129, line: 242)
!316 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !285, file: !129, line: 244)
!317 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !318, file: !129, line: 245)
!318 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !275, file: !129, line: 213, type: !290, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!319 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !289, file: !129, line: 246)
!320 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !293, file: !129, line: 248)
!321 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !306, file: !129, line: 249)
!322 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !297, file: !129, line: 250)
!323 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !301, file: !129, line: 251)
!324 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !310, file: !129, line: 252)
!325 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !326, file: !327, line: 57)
!326 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "exception_ptr", scope: !328, file: !327, line: 79, size: 64, flags: DIFlagTypePassByReference, elements: !329, identifier: "_ZTSNSt15__exception_ptr13exception_ptrE")
!327 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/bits/exception_ptr.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!328 = !DINamespace(name: "__exception_ptr", scope: !117)
!329 = !{!330, !331, !335, !338, !339, !344, !345, !349, !355, !359, !363, !366, !367, !370, !374}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "_M_exception_object", scope: !326, file: !327, line: 81, baseType: !168, size: 64)
!331 = !DISubprogram(name: "exception_ptr", scope: !326, file: !327, line: 83, type: !332, isLocal: false, isDefinition: false, scopeLine: 83, flags: DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!332 = !DISubroutineType(types: !333)
!333 = !{null, !334, !168}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !326, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!335 = !DISubprogram(name: "_M_addref", linkageName: "_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv", scope: !326, file: !327, line: 85, type: !336, isLocal: false, isDefinition: false, scopeLine: 85, flags: DIFlagPrototyped, isOptimized: false)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !334}
!338 = !DISubprogram(name: "_M_release", linkageName: "_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv", scope: !326, file: !327, line: 86, type: !336, isLocal: false, isDefinition: false, scopeLine: 86, flags: DIFlagPrototyped, isOptimized: false)
!339 = !DISubprogram(name: "_M_get", linkageName: "_ZNKSt15__exception_ptr13exception_ptr6_M_getEv", scope: !326, file: !327, line: 88, type: !340, isLocal: false, isDefinition: false, scopeLine: 88, flags: DIFlagPrototyped, isOptimized: false)
!340 = !DISubroutineType(types: !341)
!341 = !{!168, !342}
!342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !343, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!343 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !326)
!344 = !DISubprogram(name: "exception_ptr", scope: !326, file: !327, line: 96, type: !336, isLocal: false, isDefinition: false, scopeLine: 96, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!345 = !DISubprogram(name: "exception_ptr", scope: !326, file: !327, line: 98, type: !346, isLocal: false, isDefinition: false, scopeLine: 98, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!346 = !DISubroutineType(types: !347)
!347 = !{null, !334, !348}
!348 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !343, size: 64)
!349 = !DISubprogram(name: "exception_ptr", scope: !326, file: !327, line: 101, type: !350, isLocal: false, isDefinition: false, scopeLine: 101, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!350 = !DISubroutineType(types: !351)
!351 = !{null, !334, !352}
!352 = !DIDerivedType(tag: DW_TAG_typedef, name: "nullptr_t", scope: !117, file: !353, line: 242, baseType: !354)
!353 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/x86_64-pc-linux-gnu/bits/c++config.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!354 = !DIBasicType(tag: DW_TAG_unspecified_type, name: "decltype(nullptr)")
!355 = !DISubprogram(name: "exception_ptr", scope: !326, file: !327, line: 105, type: !356, isLocal: false, isDefinition: false, scopeLine: 105, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !334, !358}
!358 = !DIDerivedType(tag: DW_TAG_rvalue_reference_type, baseType: !326, size: 64)
!359 = !DISubprogram(name: "operator=", linkageName: "_ZNSt15__exception_ptr13exception_ptraSERKS0_", scope: !326, file: !327, line: 118, type: !360, isLocal: false, isDefinition: false, scopeLine: 118, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!360 = !DISubroutineType(types: !361)
!361 = !{!362, !334, !348}
!362 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !326, size: 64)
!363 = !DISubprogram(name: "operator=", linkageName: "_ZNSt15__exception_ptr13exception_ptraSEOS0_", scope: !326, file: !327, line: 122, type: !364, isLocal: false, isDefinition: false, scopeLine: 122, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!364 = !DISubroutineType(types: !365)
!365 = !{!362, !334, !358}
!366 = !DISubprogram(name: "~exception_ptr", scope: !326, file: !327, line: 129, type: !336, isLocal: false, isDefinition: false, scopeLine: 129, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!367 = !DISubprogram(name: "swap", linkageName: "_ZNSt15__exception_ptr13exception_ptr4swapERS0_", scope: !326, file: !327, line: 132, type: !368, isLocal: false, isDefinition: false, scopeLine: 132, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!368 = !DISubroutineType(types: !369)
!369 = !{null, !334, !362}
!370 = !DISubprogram(name: "operator bool", linkageName: "_ZNKSt15__exception_ptr13exception_ptrcvbEv", scope: !326, file: !327, line: 144, type: !371, isLocal: false, isDefinition: false, scopeLine: 144, flags: DIFlagPublic | DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!371 = !DISubroutineType(types: !372)
!372 = !{!373, !342}
!373 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!374 = !DISubprogram(name: "__cxa_exception_type", linkageName: "_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv", scope: !326, file: !327, line: 153, type: !375, isLocal: false, isDefinition: false, scopeLine: 153, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!375 = !DISubroutineType(types: !376)
!376 = !{!377, !342}
!377 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !378, size: 64)
!378 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !379)
!379 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "type_info", scope: !117, file: !380, line: 88, size: 128, flags: DIFlagTypePassByReference, elements: !381, vtableHolder: !379, identifier: "_ZTSSt9type_info")
!380 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/typeinfo", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!381 = !{!382, !385, !386, !390, !394, !398, !399, !400, !404, !407, !408, !412, !419, !422, !426}
!382 = !DIDerivedType(tag: DW_TAG_member, name: "_vptr$type_info", scope: !380, file: !380, baseType: !383, size: 64, flags: DIFlagArtificial)
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !384, size: 64)
!384 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "__vtbl_ptr_type", baseType: !235, size: 64)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "__name", scope: !379, file: !380, line: 171, baseType: !153, size: 64, offset: 64, flags: DIFlagProtected)
!386 = !DISubprogram(name: "~type_info", scope: !379, file: !380, line: 95, type: !387, isLocal: false, isDefinition: false, scopeLine: 95, containingType: !379, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 0, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !389}
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!390 = !DISubprogram(name: "name", linkageName: "_ZNKSt9type_info4nameEv", scope: !379, file: !380, line: 99, type: !391, isLocal: false, isDefinition: false, scopeLine: 99, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!391 = !DISubroutineType(types: !392)
!392 = !{!153, !393}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !378, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!394 = !DISubprogram(name: "before", linkageName: "_ZNKSt9type_info6beforeERKS_", scope: !379, file: !380, line: 115, type: !395, isLocal: false, isDefinition: false, scopeLine: 115, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!395 = !DISubroutineType(types: !396)
!396 = !{!373, !393, !397}
!397 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !378, size: 64)
!398 = !DISubprogram(name: "operator==", linkageName: "_ZNKSt9type_infoeqERKS_", scope: !379, file: !380, line: 120, type: !395, isLocal: false, isDefinition: false, scopeLine: 120, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!399 = !DISubprogram(name: "operator!=", linkageName: "_ZNKSt9type_infoneERKS_", scope: !379, file: !380, line: 136, type: !395, isLocal: false, isDefinition: false, scopeLine: 136, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!400 = !DISubprogram(name: "hash_code", linkageName: "_ZNKSt9type_info9hash_codeEv", scope: !379, file: !380, line: 140, type: !401, isLocal: false, isDefinition: false, scopeLine: 140, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!401 = !DISubroutineType(types: !402)
!402 = !{!403, !393}
!403 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", scope: !117, file: !353, line: 238, baseType: !173)
!404 = !DISubprogram(name: "__is_pointer_p", linkageName: "_ZNKSt9type_info14__is_pointer_pEv", scope: !379, file: !380, line: 152, type: !405, isLocal: false, isDefinition: false, scopeLine: 152, containingType: !379, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 2, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!405 = !DISubroutineType(types: !406)
!406 = !{!373, !393}
!407 = !DISubprogram(name: "__is_function_p", linkageName: "_ZNKSt9type_info15__is_function_pEv", scope: !379, file: !380, line: 155, type: !405, isLocal: false, isDefinition: false, scopeLine: 155, containingType: !379, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 3, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!408 = !DISubprogram(name: "__do_catch", linkageName: "_ZNKSt9type_info10__do_catchEPKS_PPvj", scope: !379, file: !380, line: 163, type: !409, isLocal: false, isDefinition: false, scopeLine: 163, containingType: !379, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 4, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!409 = !DISubroutineType(types: !410)
!410 = !{!373, !393, !377, !411, !245}
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64)
!412 = !DISubprogram(name: "__do_upcast", linkageName: "_ZNKSt9type_info11__do_upcastEPKN10__cxxabiv117__class_type_infoEPPv", scope: !379, file: !380, line: 167, type: !413, isLocal: false, isDefinition: false, scopeLine: 167, containingType: !379, virtuality: DW_VIRTUALITY_virtual, virtualIndex: 5, flags: DIFlagPublic | DIFlagPrototyped, isOptimized: false)
!413 = !DISubroutineType(types: !414)
!414 = !{!373, !393, !415, !411}
!415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !416, size: 64)
!416 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !417)
!417 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "__class_type_info", scope: !418, file: !380, line: 45, flags: DIFlagFwdDecl, identifier: "_ZTSN10__cxxabiv117__class_type_infoE")
!418 = !DINamespace(name: "__cxxabiv1", scope: null)
!419 = !DISubprogram(name: "type_info", scope: !379, file: !380, line: 173, type: !420, isLocal: false, isDefinition: false, scopeLine: 173, flags: DIFlagProtected | DIFlagExplicit | DIFlagPrototyped, isOptimized: false)
!420 = !DISubroutineType(types: !421)
!421 = !{null, !389, !153}
!422 = !DISubprogram(name: "operator=", linkageName: "_ZNSt9type_infoaSERKS_", scope: !379, file: !380, line: 177, type: !423, isLocal: false, isDefinition: false, scopeLine: 177, flags: DIFlagPrototyped, isOptimized: false)
!423 = !DISubroutineType(types: !424)
!424 = !{!425, !389, !397}
!425 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !379, size: 64)
!426 = !DISubprogram(name: "type_info", scope: !379, file: !380, line: 178, type: !427, isLocal: false, isDefinition: false, scopeLine: 178, flags: DIFlagPrototyped, isOptimized: false)
!427 = !DISubroutineType(types: !428)
!428 = !{null, !389, !397}
!429 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !328, entity: !430, file: !327, line: 73)
!430 = !DISubprogram(name: "rethrow_exception", linkageName: "_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE", scope: !117, file: !327, line: 69, type: !431, isLocal: false, isDefinition: false, flags: DIFlagPrototyped | DIFlagNoReturn, isOptimized: false)
!431 = !DISubroutineType(types: !432)
!432 = !{null, !326}
!433 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !434, file: !438, line: 83)
!434 = !DISubprogram(name: "acos", scope: !435, file: !435, line: 53, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!435 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/mathcalls.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!436 = !DISubroutineType(types: !437)
!437 = !{!152, !152}
!438 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/cmath", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!439 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !440, file: !438, line: 102)
!440 = !DISubprogram(name: "asin", scope: !435, file: !435, line: 55, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!441 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !442, file: !438, line: 121)
!442 = !DISubprogram(name: "atan", scope: !435, file: !435, line: 57, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!443 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !444, file: !438, line: 140)
!444 = !DISubprogram(name: "atan2", scope: !435, file: !435, line: 59, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!445 = !DISubroutineType(types: !446)
!446 = !{!152, !152, !152}
!447 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !448, file: !438, line: 161)
!448 = !DISubprogram(name: "ceil", scope: !435, file: !435, line: 159, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!449 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !450, file: !438, line: 180)
!450 = !DISubprogram(name: "cos", scope: !435, file: !435, line: 62, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!451 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !452, file: !438, line: 199)
!452 = !DISubprogram(name: "cosh", scope: !435, file: !435, line: 71, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!453 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !454, file: !438, line: 218)
!454 = !DISubprogram(name: "exp", scope: !435, file: !435, line: 95, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!455 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !456, file: !438, line: 237)
!456 = !DISubprogram(name: "fabs", scope: !435, file: !435, line: 162, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!457 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !458, file: !438, line: 256)
!458 = !DISubprogram(name: "floor", scope: !435, file: !435, line: 165, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!459 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !460, file: !438, line: 275)
!460 = !DISubprogram(name: "fmod", scope: !435, file: !435, line: 168, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!461 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !462, file: !438, line: 296)
!462 = !DISubprogram(name: "frexp", scope: !435, file: !435, line: 98, type: !463, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!463 = !DISubroutineType(types: !464)
!464 = !{!152, !152, !465}
!465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!466 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !467, file: !438, line: 315)
!467 = !DISubprogram(name: "ldexp", scope: !435, file: !435, line: 101, type: !468, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!468 = !DISubroutineType(types: !469)
!469 = !{!152, !152, !124}
!470 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !471, file: !438, line: 334)
!471 = !DISubprogram(name: "log", scope: !435, file: !435, line: 104, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!472 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !473, file: !438, line: 353)
!473 = !DISubprogram(name: "log10", scope: !435, file: !435, line: 107, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!474 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !475, file: !438, line: 372)
!475 = !DISubprogram(name: "modf", scope: !435, file: !435, line: 110, type: !476, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!476 = !DISubroutineType(types: !477)
!477 = !{!152, !152, !478}
!478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !480, file: !438, line: 384)
!480 = !DISubprogram(name: "pow", scope: !435, file: !435, line: 140, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !482, file: !438, line: 421)
!482 = !DISubprogram(name: "sin", scope: !435, file: !435, line: 64, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !484, file: !438, line: 440)
!484 = !DISubprogram(name: "sinh", scope: !435, file: !435, line: 73, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!485 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !486, file: !438, line: 459)
!486 = !DISubprogram(name: "sqrt", scope: !435, file: !435, line: 143, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!487 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !488, file: !438, line: 478)
!488 = !DISubprogram(name: "tan", scope: !435, file: !435, line: 66, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!489 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !490, file: !438, line: 497)
!490 = !DISubprogram(name: "tanh", scope: !435, file: !435, line: 75, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!491 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !492, file: !438, line: 1065)
!492 = !DIDerivedType(tag: DW_TAG_typedef, name: "double_t", file: !493, line: 164, baseType: !152)
!493 = !DIFile(filename: "/usr/include/math.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!494 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !495, file: !438, line: 1066)
!495 = !DIDerivedType(tag: DW_TAG_typedef, name: "float_t", file: !493, line: 163, baseType: !106)
!496 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !497, file: !438, line: 1069)
!497 = !DISubprogram(name: "acosh", scope: !435, file: !435, line: 85, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!498 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !499, file: !438, line: 1070)
!499 = !DISubprogram(name: "acoshf", scope: !435, file: !435, line: 85, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!500 = !DISubroutineType(types: !501)
!501 = !{!106, !106}
!502 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !503, file: !438, line: 1071)
!503 = !DISubprogram(name: "acoshl", scope: !435, file: !435, line: 85, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!504 = !DISubroutineType(types: !505)
!505 = !{!313, !313}
!506 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !507, file: !438, line: 1073)
!507 = !DISubprogram(name: "asinh", scope: !435, file: !435, line: 87, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!508 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !509, file: !438, line: 1074)
!509 = !DISubprogram(name: "asinhf", scope: !435, file: !435, line: 87, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!510 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !511, file: !438, line: 1075)
!511 = !DISubprogram(name: "asinhl", scope: !435, file: !435, line: 87, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!512 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !513, file: !438, line: 1077)
!513 = !DISubprogram(name: "atanh", scope: !435, file: !435, line: 89, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!514 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !515, file: !438, line: 1078)
!515 = !DISubprogram(name: "atanhf", scope: !435, file: !435, line: 89, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!516 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !517, file: !438, line: 1079)
!517 = !DISubprogram(name: "atanhl", scope: !435, file: !435, line: 89, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!518 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !519, file: !438, line: 1081)
!519 = !DISubprogram(name: "cbrt", scope: !435, file: !435, line: 152, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!520 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !521, file: !438, line: 1082)
!521 = !DISubprogram(name: "cbrtf", scope: !435, file: !435, line: 152, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!522 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !523, file: !438, line: 1083)
!523 = !DISubprogram(name: "cbrtl", scope: !435, file: !435, line: 152, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!524 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !525, file: !438, line: 1085)
!525 = !DISubprogram(name: "copysign", scope: !435, file: !435, line: 198, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!526 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !527, file: !438, line: 1086)
!527 = !DISubprogram(name: "copysignf", scope: !435, file: !435, line: 198, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!528 = !DISubroutineType(types: !529)
!529 = !{!106, !106, !106}
!530 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !531, file: !438, line: 1087)
!531 = !DISubprogram(name: "copysignl", scope: !435, file: !435, line: 198, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!532 = !DISubroutineType(types: !533)
!533 = !{!313, !313, !313}
!534 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !535, file: !438, line: 1089)
!535 = !DISubprogram(name: "erf", scope: !435, file: !435, line: 231, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!536 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !537, file: !438, line: 1090)
!537 = !DISubprogram(name: "erff", scope: !435, file: !435, line: 231, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!538 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !539, file: !438, line: 1091)
!539 = !DISubprogram(name: "erfl", scope: !435, file: !435, line: 231, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!540 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !541, file: !438, line: 1093)
!541 = !DISubprogram(name: "erfc", scope: !435, file: !435, line: 232, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!542 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !543, file: !438, line: 1094)
!543 = !DISubprogram(name: "erfcf", scope: !435, file: !435, line: 232, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!544 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !545, file: !438, line: 1095)
!545 = !DISubprogram(name: "erfcl", scope: !435, file: !435, line: 232, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!546 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !547, file: !438, line: 1097)
!547 = !DISubprogram(name: "exp2", scope: !435, file: !435, line: 130, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!548 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !549, file: !438, line: 1098)
!549 = !DISubprogram(name: "exp2f", scope: !435, file: !435, line: 130, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!550 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !551, file: !438, line: 1099)
!551 = !DISubprogram(name: "exp2l", scope: !435, file: !435, line: 130, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!552 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !553, file: !438, line: 1101)
!553 = !DISubprogram(name: "expm1", scope: !435, file: !435, line: 119, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!554 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !555, file: !438, line: 1102)
!555 = !DISubprogram(name: "expm1f", scope: !435, file: !435, line: 119, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!556 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !557, file: !438, line: 1103)
!557 = !DISubprogram(name: "expm1l", scope: !435, file: !435, line: 119, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!558 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !559, file: !438, line: 1105)
!559 = !DISubprogram(name: "fdim", scope: !435, file: !435, line: 329, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!560 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !561, file: !438, line: 1106)
!561 = !DISubprogram(name: "fdimf", scope: !435, file: !435, line: 329, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!562 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !563, file: !438, line: 1107)
!563 = !DISubprogram(name: "fdiml", scope: !435, file: !435, line: 329, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!564 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !565, file: !438, line: 1109)
!565 = !DISubprogram(name: "fma", scope: !435, file: !435, line: 340, type: !566, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!566 = !DISubroutineType(types: !567)
!567 = !{!152, !152, !152, !152}
!568 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !569, file: !438, line: 1110)
!569 = !DISubprogram(name: "fmaf", scope: !435, file: !435, line: 340, type: !570, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!570 = !DISubroutineType(types: !571)
!571 = !{!106, !106, !106, !106}
!572 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !573, file: !438, line: 1111)
!573 = !DISubprogram(name: "fmal", scope: !435, file: !435, line: 340, type: !574, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!574 = !DISubroutineType(types: !575)
!575 = !{!313, !313, !313, !313}
!576 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !577, file: !438, line: 1113)
!577 = !DISubprogram(name: "fmax", scope: !435, file: !435, line: 333, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!578 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !579, file: !438, line: 1114)
!579 = !DISubprogram(name: "fmaxf", scope: !435, file: !435, line: 333, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!580 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !581, file: !438, line: 1115)
!581 = !DISubprogram(name: "fmaxl", scope: !435, file: !435, line: 333, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!582 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !583, file: !438, line: 1117)
!583 = !DISubprogram(name: "fmin", scope: !435, file: !435, line: 336, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!584 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !585, file: !438, line: 1118)
!585 = !DISubprogram(name: "fminf", scope: !435, file: !435, line: 336, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!586 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !587, file: !438, line: 1119)
!587 = !DISubprogram(name: "fminl", scope: !435, file: !435, line: 336, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!588 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !589, file: !438, line: 1121)
!589 = !DISubprogram(name: "hypot", scope: !435, file: !435, line: 147, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!590 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !591, file: !438, line: 1122)
!591 = !DISubprogram(name: "hypotf", scope: !435, file: !435, line: 147, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!592 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !593, file: !438, line: 1123)
!593 = !DISubprogram(name: "hypotl", scope: !435, file: !435, line: 147, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!594 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !595, file: !438, line: 1125)
!595 = !DISubprogram(name: "ilogb", scope: !435, file: !435, line: 283, type: !596, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!596 = !DISubroutineType(types: !597)
!597 = !{!124, !152}
!598 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !599, file: !438, line: 1126)
!599 = !DISubprogram(name: "ilogbf", scope: !435, file: !435, line: 283, type: !600, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!600 = !DISubroutineType(types: !601)
!601 = !{!124, !106}
!602 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !603, file: !438, line: 1127)
!603 = !DISubprogram(name: "ilogbl", scope: !435, file: !435, line: 283, type: !604, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!604 = !DISubroutineType(types: !605)
!605 = !{!124, !313}
!606 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !607, file: !438, line: 1129)
!607 = !DISubprogram(name: "lgamma", scope: !435, file: !435, line: 233, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!608 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !609, file: !438, line: 1130)
!609 = !DISubprogram(name: "lgammaf", scope: !435, file: !435, line: 233, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!610 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !611, file: !438, line: 1131)
!611 = !DISubprogram(name: "lgammal", scope: !435, file: !435, line: 233, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!612 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !613, file: !438, line: 1134)
!613 = !DISubprogram(name: "llrint", scope: !435, file: !435, line: 319, type: !614, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!614 = !DISubroutineType(types: !615)
!615 = !{!280, !152}
!616 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !617, file: !438, line: 1135)
!617 = !DISubprogram(name: "llrintf", scope: !435, file: !435, line: 319, type: !618, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!618 = !DISubroutineType(types: !619)
!619 = !{!280, !106}
!620 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !621, file: !438, line: 1136)
!621 = !DISubprogram(name: "llrintl", scope: !435, file: !435, line: 319, type: !622, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!622 = !DISubroutineType(types: !623)
!623 = !{!280, !313}
!624 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !625, file: !438, line: 1138)
!625 = !DISubprogram(name: "llround", scope: !435, file: !435, line: 325, type: !614, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!626 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !627, file: !438, line: 1139)
!627 = !DISubprogram(name: "llroundf", scope: !435, file: !435, line: 325, type: !618, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!628 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !629, file: !438, line: 1140)
!629 = !DISubprogram(name: "llroundl", scope: !435, file: !435, line: 325, type: !622, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!630 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !631, file: !438, line: 1143)
!631 = !DISubprogram(name: "log1p", scope: !435, file: !435, line: 122, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!632 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !633, file: !438, line: 1144)
!633 = !DISubprogram(name: "log1pf", scope: !435, file: !435, line: 122, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!634 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !635, file: !438, line: 1145)
!635 = !DISubprogram(name: "log1pl", scope: !435, file: !435, line: 122, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!636 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !637, file: !438, line: 1147)
!637 = !DISubprogram(name: "log2", scope: !435, file: !435, line: 133, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!638 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !639, file: !438, line: 1148)
!639 = !DISubprogram(name: "log2f", scope: !435, file: !435, line: 133, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!640 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !641, file: !438, line: 1149)
!641 = !DISubprogram(name: "log2l", scope: !435, file: !435, line: 133, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!642 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !643, file: !438, line: 1151)
!643 = !DISubprogram(name: "logb", scope: !435, file: !435, line: 125, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!644 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !645, file: !438, line: 1152)
!645 = !DISubprogram(name: "logbf", scope: !435, file: !435, line: 125, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!646 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !647, file: !438, line: 1153)
!647 = !DISubprogram(name: "logbl", scope: !435, file: !435, line: 125, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!648 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !649, file: !438, line: 1155)
!649 = !DISubprogram(name: "lrint", scope: !435, file: !435, line: 317, type: !650, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!650 = !DISubroutineType(types: !651)
!651 = !{!135, !152}
!652 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !653, file: !438, line: 1156)
!653 = !DISubprogram(name: "lrintf", scope: !435, file: !435, line: 317, type: !654, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!654 = !DISubroutineType(types: !655)
!655 = !{!135, !106}
!656 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !657, file: !438, line: 1157)
!657 = !DISubprogram(name: "lrintl", scope: !435, file: !435, line: 317, type: !658, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!658 = !DISubroutineType(types: !659)
!659 = !{!135, !313}
!660 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !661, file: !438, line: 1159)
!661 = !DISubprogram(name: "lround", scope: !435, file: !435, line: 323, type: !650, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!662 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !663, file: !438, line: 1160)
!663 = !DISubprogram(name: "lroundf", scope: !435, file: !435, line: 323, type: !654, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!664 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !665, file: !438, line: 1161)
!665 = !DISubprogram(name: "lroundl", scope: !435, file: !435, line: 323, type: !658, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!666 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !667, file: !438, line: 1163)
!667 = !DISubprogram(name: "nan", scope: !435, file: !435, line: 203, type: !150, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!668 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !669, file: !438, line: 1164)
!669 = !DISubprogram(name: "nanf", scope: !435, file: !435, line: 203, type: !670, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!670 = !DISubroutineType(types: !671)
!671 = !{!106, !153}
!672 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !673, file: !438, line: 1165)
!673 = !DISubprogram(name: "nanl", scope: !435, file: !435, line: 203, type: !674, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!674 = !DISubroutineType(types: !675)
!675 = !{!313, !153}
!676 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !677, file: !438, line: 1167)
!677 = !DISubprogram(name: "nearbyint", scope: !435, file: !435, line: 297, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!678 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !679, file: !438, line: 1168)
!679 = !DISubprogram(name: "nearbyintf", scope: !435, file: !435, line: 297, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!680 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !681, file: !438, line: 1169)
!681 = !DISubprogram(name: "nearbyintl", scope: !435, file: !435, line: 297, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!682 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !683, file: !438, line: 1171)
!683 = !DISubprogram(name: "nextafter", scope: !435, file: !435, line: 262, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!684 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !685, file: !438, line: 1172)
!685 = !DISubprogram(name: "nextafterf", scope: !435, file: !435, line: 262, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!686 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !687, file: !438, line: 1173)
!687 = !DISubprogram(name: "nextafterl", scope: !435, file: !435, line: 262, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!688 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !689, file: !438, line: 1175)
!689 = !DISubprogram(name: "nexttoward", scope: !435, file: !435, line: 264, type: !690, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!690 = !DISubroutineType(types: !691)
!691 = !{!152, !152, !313}
!692 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !693, file: !438, line: 1176)
!693 = !DISubprogram(name: "nexttowardf", scope: !435, file: !435, line: 264, type: !694, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!694 = !DISubroutineType(types: !695)
!695 = !{!106, !106, !313}
!696 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !697, file: !438, line: 1177)
!697 = !DISubprogram(name: "nexttowardl", scope: !435, file: !435, line: 264, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!698 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !699, file: !438, line: 1179)
!699 = !DISubprogram(name: "remainder", scope: !435, file: !435, line: 275, type: !445, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!700 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !701, file: !438, line: 1180)
!701 = !DISubprogram(name: "remainderf", scope: !435, file: !435, line: 275, type: !528, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!702 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !703, file: !438, line: 1181)
!703 = !DISubprogram(name: "remainderl", scope: !435, file: !435, line: 275, type: !532, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!704 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !705, file: !438, line: 1183)
!705 = !DISubprogram(name: "remquo", scope: !435, file: !435, line: 310, type: !706, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!706 = !DISubroutineType(types: !707)
!707 = !{!152, !152, !152, !465}
!708 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !709, file: !438, line: 1184)
!709 = !DISubprogram(name: "remquof", scope: !435, file: !435, line: 310, type: !710, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!710 = !DISubroutineType(types: !711)
!711 = !{!106, !106, !106, !465}
!712 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !713, file: !438, line: 1185)
!713 = !DISubprogram(name: "remquol", scope: !435, file: !435, line: 310, type: !714, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!714 = !DISubroutineType(types: !715)
!715 = !{!313, !313, !313, !465}
!716 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !717, file: !438, line: 1187)
!717 = !DISubprogram(name: "rint", scope: !435, file: !435, line: 259, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!718 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !719, file: !438, line: 1188)
!719 = !DISubprogram(name: "rintf", scope: !435, file: !435, line: 259, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!720 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !721, file: !438, line: 1189)
!721 = !DISubprogram(name: "rintl", scope: !435, file: !435, line: 259, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!722 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !723, file: !438, line: 1191)
!723 = !DISubprogram(name: "round", scope: !435, file: !435, line: 301, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!724 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !725, file: !438, line: 1192)
!725 = !DISubprogram(name: "roundf", scope: !435, file: !435, line: 301, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!726 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !727, file: !438, line: 1193)
!727 = !DISubprogram(name: "roundl", scope: !435, file: !435, line: 301, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!728 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !729, file: !438, line: 1195)
!729 = !DISubprogram(name: "scalbln", scope: !435, file: !435, line: 293, type: !730, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!730 = !DISubroutineType(types: !731)
!731 = !{!152, !152, !135}
!732 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !733, file: !438, line: 1196)
!733 = !DISubprogram(name: "scalblnf", scope: !435, file: !435, line: 293, type: !734, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!734 = !DISubroutineType(types: !735)
!735 = !{!106, !106, !135}
!736 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !737, file: !438, line: 1197)
!737 = !DISubprogram(name: "scalblnl", scope: !435, file: !435, line: 293, type: !738, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!738 = !DISubroutineType(types: !739)
!739 = !{!313, !313, !135}
!740 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !741, file: !438, line: 1199)
!741 = !DISubprogram(name: "scalbn", scope: !435, file: !435, line: 279, type: !468, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!742 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !743, file: !438, line: 1200)
!743 = !DISubprogram(name: "scalbnf", scope: !435, file: !435, line: 279, type: !744, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!744 = !DISubroutineType(types: !745)
!745 = !{!106, !106, !124}
!746 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !747, file: !438, line: 1201)
!747 = !DISubprogram(name: "scalbnl", scope: !435, file: !435, line: 279, type: !748, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!748 = !DISubroutineType(types: !749)
!749 = !{!313, !313, !124}
!750 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !751, file: !438, line: 1203)
!751 = !DISubprogram(name: "tgamma", scope: !435, file: !435, line: 238, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!752 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !753, file: !438, line: 1204)
!753 = !DISubprogram(name: "tgammaf", scope: !435, file: !435, line: 238, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!754 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !755, file: !438, line: 1205)
!755 = !DISubprogram(name: "tgammal", scope: !435, file: !435, line: 238, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!756 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !757, file: !438, line: 1207)
!757 = !DISubprogram(name: "trunc", scope: !435, file: !435, line: 305, type: !436, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!758 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !759, file: !438, line: 1208)
!759 = !DISubprogram(name: "truncf", scope: !435, file: !435, line: 305, type: !500, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!760 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !117, entity: !761, file: !438, line: 1209)
!761 = !DISubprogram(name: "truncl", scope: !435, file: !435, line: 305, type: !504, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!762 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !111, entity: !763, file: !767, line: 38)
!763 = !DISubprogram(name: "abs", linkageName: "_ZSt3absg", scope: !117, file: !125, line: 102, type: !764, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!764 = !DISubroutineType(types: !765)
!765 = !{!766, !766}
!766 = !DIBasicType(name: "__float128", size: 128, encoding: DW_ATE_float)
!767 = !DIFile(filename: "/home/yuyes/Xilinx/Vitis_HLS/2022.2/tps/lnx64/gcc-8.3.0/lib/gcc/x86_64-pc-linux-gnu/8.3.0/../../../../include/c++/8.3.0/math.h", directory: "/home/yuyes/workdir/pom/scalehls/samples/polybench/2mm")
!768 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !111, entity: !769, file: !767, line: 54)
!769 = !DISubprogram(name: "modf", linkageName: "_ZSt4modfePe", scope: !117, file: !438, line: 380, type: !770, isLocal: false, isDefinition: false, flags: DIFlagPrototyped, isOptimized: false)
!770 = !DISubroutineType(types: !771)
!771 = !{!313, !313, !772}
!772 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 64)
!773 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !111, entity: !117, file: !103, line: 18)
!774 = !DILocation(line: 39, column: 9, scope: !102)
!775 = !DILocation(line: 43, column: 9, scope: !102)
!776 = !DILocation(line: 46, column: 9, scope: !102)
!777 = !DILocation(line: 50, column: 9, scope: !102)
!778 = !DILocation(line: 49, column: 9, scope: !102)
