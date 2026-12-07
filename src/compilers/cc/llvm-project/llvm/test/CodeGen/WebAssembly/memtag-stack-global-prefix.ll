; RUN: llc < %s -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE
; RUN: llc < %s -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=SHARED

@flag = internal global i32 0, sanitize_memtag

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare ptr @llvm.wasm.memtag.load(i32 immarg, ptr)
declare void @observe(ptr)

; The globals pass emits the tag read before the alloca. The tagged global
; remains observable, while the stack slot has one uninterrupted lifetime.
; PRIVATE-LABEL: define i32 @global_prefix(
; PRIVATE: [[GLOBAL:%[^ ]+]] = call ptr @llvm.wasm.memtag.load(i32 0, ptr @flag)
; PRIVATE: [[SLOT:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i64
; PRIVATE: call void @observe(ptr [[SLOT]])
; PRIVATE: load volatile i32, ptr [[GLOBAL]]
; PRIVATE: done:
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i64(i32 0, ptr [[SLOT]], i64 16)
; PRIVATE-NEXT: ret i32
; SHARED-LABEL: define i32 @global_prefix(
; SHARED: done:
; SHARED: [[BASE:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i64
; SHARED-NEXT: [[PENDING:%[^ ]+]] = call ptr @llvm.wasm.memtag.reserve.i64(i32 0, ptr [[BASE]], i64 16)
; SHARED-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i64(i32 0, ptr [[PENDING]], i64 16)
define i32 @global_prefix() nounwind sanitize_memtag {
entry:
  %slot = alloca [16 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  %v = load volatile i32, ptr @flag
  br label %done
done:
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret i32 %v
}

; A read through a caller-supplied pointer cannot establish the prefix proof.
; PRIVATE-LABEL: define ptr @unknown_prefix(
; PRIVATE: done:
; PRIVATE: [[RAW:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i64
; PRIVATE-NEXT: [[NEW:%[^ ]+]] = call ptr @llvm.wasm.memtag.reserve.i64(i32 0, ptr [[RAW]], i64 16)
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i64(i32 0, ptr [[NEW]], i64 16)
define ptr @unknown_prefix(ptr %arg) nounwind sanitize_memtag {
entry:
  %p = call ptr @llvm.wasm.memtag.load(i32 0, ptr %arg)
  %slot = alloca [16 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  br label %done
done:
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret ptr %p
}
