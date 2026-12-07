; RUN: llc -O2 -mtriple=wasm64 -mattr=+memtag -wasm-memtag-forward-stack-initialization -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1 immarg)
declare void @observe(ptr) nounwind

; The temporary never escapes. Preserve the destination's tagged lifetime
; when its first external use is after the move.
; CHECK-LABEL: define void @initialize_directly(
; CHECK-NOT: %temp
; CHECK: %dst = alloca [64 x i8], align 32
; CHECK: @llvm.wasm.memtag.{{claim|reserve}}
; CHECK: store i64 %value
; CHECK-NOT: @llvm.memcpy
; CHECK: call void @observe
; CHECK: @llvm.wasm.memtag.release
define void @initialize_directly(i64 %value) sanitize_memtag nounwind {
entry:
  %temp = alloca [64 x i8], align 32
  %dst = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %dst)
  call void @llvm.lifetime.start.p0(ptr %temp)
  br label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %field = getelementptr inbounds i64, ptr %temp, i64 %i
  store i64 %value, ptr %field, align 8
  %next = add nuw i64 %i, 1
  %done = icmp eq i64 %next, 8
  br i1 %done, label %move, label %loop

move:
  call void @llvm.memcpy.p0.p0.i64(ptr %dst, ptr %temp, i64 64, i1 false)
  call void @llvm.lifetime.end.p0(ptr %temp)
  call void @observe(ptr %dst)
  call void @llvm.lifetime.end.p0(ptr %dst)
  ret void
}

; CHECK-LABEL: define void @published_initializer(
; CHECK: %temp = alloca
; CHECK: %dst = alloca
; CHECK: @llvm.memcpy
define void @published_initializer(i64 %value) sanitize_memtag nounwind {
  %temp = alloca [64 x i8], align 16
  %dst = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %dst)
  call void @llvm.lifetime.start.p0(ptr %temp)
  store i64 %value, ptr %temp
  call void @observe(ptr %temp)
  call void @llvm.memcpy.p0.p0.i64(ptr %dst, ptr %temp, i64 64, i1 false)
  call void @llvm.lifetime.end.p0(ptr %temp)
  call void @observe(ptr %dst)
  call void @llvm.lifetime.end.p0(ptr %dst)
  ret void
}

; CHECK-LABEL: define void @observed_destination(
; CHECK: %temp = alloca
; CHECK: %dst = alloca
; CHECK: @llvm.memcpy
define void @observed_destination(i64 %value) sanitize_memtag nounwind {
  %temp = alloca [64 x i8], align 16
  %dst = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %dst)
  call void @llvm.lifetime.start.p0(ptr %temp)
  store i64 %value, ptr %temp
  store i64 7, ptr %dst
  call void @observe(ptr %dst)
  call void @llvm.memcpy.p0.p0.i64(ptr %dst, ptr %temp, i64 64, i1 false)
  call void @llvm.lifetime.end.p0(ptr %temp)
  call void @observe(ptr %dst)
  call void @llvm.lifetime.end.p0(ptr %dst)
  ret void
}

; CHECK-LABEL: define i64 @bounded_lookup(
; CHECK-NOT: alloca
; CHECK-NOT: @llvm.wasm.memtag
; CHECK: select i1
; CHECK: ret i64
define i64 @bounded_lookup(i64 %value) sanitize_memtag nounwind {
  %table = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %table)
  store <4 x i64> <i64 2, i64 15, i64 63, i64 125>, ptr %table
  %index = and i64 %value, 3
  %entry = getelementptr inbounds i64, ptr %table, i64 %index
  %result = load i64, ptr %entry
  call void @llvm.lifetime.end.p0(ptr %table)
  ret i64 %result
}

; CHECK-LABEL: define i64 @unproven_lookup(
; CHECK: %table = alloca
; CHECK: @llvm.wasm.memtag.claim
; CHECK: load i64
define i64 @unproven_lookup(i64 %index) sanitize_memtag nounwind {
  %table = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %table)
  store <4 x i64> <i64 2, i64 15, i64 63, i64 125>, ptr %table
  %entry = getelementptr inbounds i64, ptr %table, i64 %index
  %result = load i64, ptr %entry
  call void @llvm.lifetime.end.p0(ptr %table)
  ret i64 %result
}

; An i1 index represents zero or minus one after GEP sign extension.
; CHECK-LABEL: define i64 @signed_narrow_lookup(
; CHECK: %table = alloca
; CHECK: @llvm.wasm.memtag.claim
; CHECK: load i64
define i64 @signed_narrow_lookup(i1 %index) sanitize_memtag nounwind {
  %table = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %table)
  store <4 x i64> <i64 2, i64 15, i64 63, i64 125>, ptr %table
  %entry = getelementptr inbounds i64, ptr %table, i1 %index
  %result = load i64, ptr %entry
  call void @llvm.lifetime.end.p0(ptr %table)
  ret i64 %result
}
