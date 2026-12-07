; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -wasm-memtag-defer-inactive-stack -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr) nounwind

; A hot return bypasses the slot entirely. The cold path has a full owner
; lifetime and passes the tagged pointer to the existing callee.
; CHECK-LABEL: define void @cold_slot(
; CHECK-NOT: @llvm.wasm.memtag.reserve
; CHECK: br i1 %use
; CHECK: cold:
; CHECK-NEXT: [[OWNER:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i64(i32 0, ptr %slot, i64 32)
; CHECK-NEXT: call void @observe(ptr [[OWNER]])
; CHECK-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i64(i32 0, ptr [[OWNER]], i64 32)
; CHECK-NEXT: br label %exit
; CHECK: exit:
; CHECK-NEXT: ret void
define void @cold_slot(i1 %use) nounwind sanitize_memtag {
entry:
  %slot = alloca [32 x i8], align 16
  br i1 %use, label %cold, label %exit
cold:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  call void @llvm.lifetime.end.p0(ptr %slot)
  br label %exit
exit:
  ret void
}

; Any semantic use before lifetime.start needs the reserved generation.
; CHECK-LABEL: define void @published_before_start(
; CHECK: [[TOKEN:%[^ ]+]] = call ptr @llvm.wasm.memtag.reserve.i64(
; CHECK-NEXT: call void @observe(ptr [[TOKEN]])
; CHECK-NEXT: {{.*}}call ptr @llvm.wasm.memtag.activate.i64(i32 0, ptr [[TOKEN]], i64 32)
define void @published_before_start() nounwind sanitize_memtag {
entry:
  %slot = alloca [32 x i8], align 16
  call void @observe(ptr %slot)
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret void
}
