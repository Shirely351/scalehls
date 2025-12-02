; ModuleID = '/home/yuyes/workdir/pom/scalehls/samples/polybench/syr2k/test_syr2k_4096/test_syr2k_4096/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

; Function Attrs: noinline
define void @apatb_test_syr2k_ir(float %v0, float %v1, [4096 x float]* noalias nocapture nonnull "fpga.decayed.dim.hint"="4096" %v2, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v3, [4096 x float]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4096" %v4) local_unnamed_addr #0 {
entry:
  %malloccall = tail call i8* @malloc(i64 67108864)
  %v2_copy = bitcast i8* %malloccall to [4096 x [4096 x float]]*
  %malloccall1 = tail call i8* @malloc(i64 67108864)
  %v3_copy = bitcast i8* %malloccall1 to [4096 x [4096 x float]]*
  %malloccall2 = tail call i8* @malloc(i64 67108864)
  %v4_copy = bitcast i8* %malloccall2 to [4096 x [4096 x float]]*
  %0 = bitcast [4096 x float]* %v2 to [4096 x [4096 x float]]*
  %1 = bitcast [4096 x float]* %v3 to [4096 x [4096 x float]]*
  %2 = bitcast [4096 x float]* %v4 to [4096 x [4096 x float]]*
  call fastcc void @copy_in([4096 x [4096 x float]]* nonnull %0, [4096 x [4096 x float]]* %v2_copy, [4096 x [4096 x float]]* nonnull %1, [4096 x [4096 x float]]* %v3_copy, [4096 x [4096 x float]]* nonnull %2, [4096 x [4096 x float]]* %v4_copy)
  %3 = getelementptr inbounds [4096 x [4096 x float]], [4096 x [4096 x float]]* %v2_copy, i32 0, i32 0
  %4 = getelementptr inbounds [4096 x [4096 x float]], [4096 x [4096 x float]]* %v3_copy, i32 0, i32 0
  %5 = getelementptr inbounds [4096 x [4096 x float]], [4096 x [4096 x float]]* %v4_copy, i32 0, i32 0
  call void @apatb_test_syr2k_hw(float %v0, float %v1, [4096 x float]* %3, [4096 x float]* %4, [4096 x float]* %5)
  call void @copy_back([4096 x [4096 x float]]* %0, [4096 x [4096 x float]]* %v2_copy, [4096 x [4096 x float]]* %1, [4096 x [4096 x float]]* %v3_copy, [4096 x [4096 x float]]* %2, [4096 x [4096 x float]]* %v4_copy)
  tail call void @free(i8* %malloccall)
  tail call void @free(i8* %malloccall1)
  tail call void @free(i8* %malloccall2)
  ret void
}

declare noalias i8* @malloc(i64) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse
define internal fastcc void @copy_in([4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias) unnamed_addr #1 {
entry:
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %1, [4096 x [4096 x float]]* %0)
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %3, [4096 x [4096 x float]]* %2)
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %5, [4096 x [4096 x float]]* %4)
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly) unnamed_addr #2 {
entry:
  %2 = icmp eq [4096 x [4096 x float]]* %0, null
  %3 = icmp eq [4096 x [4096 x float]]* %1, null
  %4 = or i1 %2, %3
  br i1 %4, label %ret, label %copy

copy:                                             ; preds = %entry
  br label %for.loop

for.loop:                                         ; preds = %for.loop.split, %copy
  %for.loop.idx10 = phi i64 [ 0, %copy ], [ %for.loop.idx.next, %for.loop.split ]
  br label %for.loop2

for.loop2:                                        ; preds = %for.loop2, %for.loop
  %for.loop.idx39 = phi i64 [ 0, %for.loop ], [ %for.loop.idx3.next, %for.loop2 ]
  %dst.addr57 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %0, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %src.addr68 = getelementptr [4096 x [4096 x float]], [4096 x [4096 x float]]* %1, i64 0, i64 %for.loop.idx10, i64 %for.loop.idx39
  %5 = load float, float* %src.addr68, align 4
  store float %5, float* %dst.addr57, align 4
  %for.loop.idx3.next = add nuw nsw i64 %for.loop.idx39, 1
  %exitcond = icmp ne i64 %for.loop.idx3.next, 4096
  br i1 %exitcond, label %for.loop2, label %for.loop.split

for.loop.split:                                   ; preds = %for.loop2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond11 = icmp ne i64 %for.loop.idx.next, 4096
  br i1 %exitcond11, label %for.loop, label %ret

ret:                                              ; preds = %for.loop.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse
define internal fastcc void @copy_out([4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly) unnamed_addr #3 {
entry:
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %0, [4096 x [4096 x float]]* %1)
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %2, [4096 x [4096 x float]]* %3)
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %4, [4096 x [4096 x float]]* %5)
  ret void
}

declare void @free(i8*) local_unnamed_addr

declare void @apatb_test_syr2k_hw(float, float, [4096 x float]*, [4096 x float]*, [4096 x float]*)

; Function Attrs: argmemonly noinline norecurse
define internal fastcc void @copy_back([4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly, [4096 x [4096 x float]]* noalias, [4096 x [4096 x float]]* noalias readonly) unnamed_addr #3 {
entry:
  call fastcc void @onebyonecpy_hls.p0a4096a4096f32([4096 x [4096 x float]]* %0, [4096 x [4096 x float]]* %1)
  ret void
}

define void @test_syr2k_hw_stub_wrapper(float, float, [4096 x float]*, [4096 x float]*, [4096 x float]*) #4 {
entry:
  %5 = bitcast [4096 x float]* %2 to [4096 x [4096 x float]]*
  %6 = bitcast [4096 x float]* %3 to [4096 x [4096 x float]]*
  %7 = bitcast [4096 x float]* %4 to [4096 x [4096 x float]]*
  call void @copy_out([4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %5, [4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %6, [4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %7)
  %8 = bitcast [4096 x [4096 x float]]* %5 to [4096 x float]*
  %9 = bitcast [4096 x [4096 x float]]* %6 to [4096 x float]*
  %10 = bitcast [4096 x [4096 x float]]* %7 to [4096 x float]*
  call void @test_syr2k_hw_stub(float %0, float %1, [4096 x float]* %8, [4096 x float]* %9, [4096 x float]* %10)
  call void @copy_in([4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %5, [4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %6, [4096 x [4096 x float]]* null, [4096 x [4096 x float]]* %7)
  ret void
}

declare void @test_syr2k_hw_stub(float, float, [4096 x float]*, [4096 x float]*, [4096 x float]*)

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse "fpga.wrapper.func"="copyout" }
attributes #4 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
