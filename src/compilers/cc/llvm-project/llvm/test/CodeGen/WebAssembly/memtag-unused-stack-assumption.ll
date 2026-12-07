; RUN: llc -mtriple=wasm64 -mattr=+memtag -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s

declare void @llvm.assume(i1)
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr) nounwind

; A lowered nonnull hint is the only address use apart from the writes.
; CHECK-LABEL: define void @write_only(
; CHECK-NOT: alloca
; CHECK-NOT: llvm.memtag
; CHECK-NOT: llvm.wasm.memtag
; CHECK-NEXT: entry:
; CHECK-NEXT: ret void
define void @write_only(i64 %value) nounwind sanitize_memtag {
entry:
  %slot = alloca [24 x i8], align 8
  %bits = ptrtoint ptr %slot to i64
  %address = and i64 %bits, 281474976710648
  %nonnull = icmp ne i64 %address, 0
  call void @llvm.assume(i1 %nonnull)
  call void @llvm.lifetime.start.p0(ptr %slot)
  %field = getelementptr inbounds i8, ptr %slot, i64 8
  store i64 %value, ptr %field, align 8
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret void
}

; Publishing the pointer still needs a real tagged generation.
; CHECK-LABEL: define void @address_escapes(
; CHECK: @llvm.wasm.memtag.
; CHECK: call void @observe(ptr
; CHECK: @llvm.wasm.memtag.release.i64
define void @address_escapes(i64 %value) nounwind sanitize_memtag {
entry:
  %slot = alloca [24 x i8], align 8
  %bits = ptrtoint ptr %slot to i64
  %address = and i64 %bits, 281474976710648
  %nonnull = icmp ne i64 %address, 0
  call void @llvm.assume(i1 %nonnull)
  call void @llvm.lifetime.start.p0(ptr %slot)
  store i64 %value, ptr %slot, align 8
  call void @observe(ptr %slot)
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret void
}
