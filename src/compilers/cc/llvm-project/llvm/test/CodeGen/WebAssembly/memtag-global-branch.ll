; RUN: llc < %s -wasm-memtag-private-memory -verify-each -stop-after=WebAssembly-globals-tagging | FileCheck %s --check-prefixes=CHECK,PRIVATE
; RUN: llc < %s -verify-each -stop-after=WebAssembly-globals-tagging | FileCheck %s --check-prefixes=CHECK,GENERAL
; RUN: llc < %s -wasm-memtag-private-memory -verify-each -filetype=obj -o /dev/null

target triple = "wasm32-unknown-unknown"
@slot = internal global i32 0, sanitize_memtag
declare void @retag()

; The cold PHI input uses the snapshot from before the call. A private-memory
; build can skip the lookup entirely on the hot edge.
; CHECK-LABEL: define ptr @slot_lookup(
; CHECK: entry:
; GENERAL-NEXT: [[G:%.*]] = call ptr @llvm.wasm.memtag.load(i32 0, ptr @slot)
; CHECK-NEXT: [[V:%.*]] = load ptr, ptr %receiver
; CHECK-NEXT: [[N:%.*]] = icmp eq ptr [[V]], null
; CHECK-NEXT: br i1 [[N]], label %cold, label %exit
; CHECK: cold:
; PRIVATE-NEXT: [[P:%.*]] = call ptr @llvm.wasm.memtag.load(i32 0, ptr @slot)
; CHECK-NEXT: call void @retag()
; CHECK: exit:
; PRIVATE-NEXT: %result = phi ptr [ [[P]], %cold ], [ [[V]], %entry ]
; GENERAL-NEXT: %result = phi ptr [ [[G]], %cold ], [ [[V]], %entry ]
define ptr @slot_lookup(ptr %receiver) sanitize_memtag {
entry:
  %v = load ptr, ptr %receiver
  %nil = icmp eq ptr %v, null
  br i1 %nil, label %cold, label %exit
cold:
  call void @retag()
  br label %exit
exit:
  %result = phi ptr [ @slot, %cold ], [ %v, %entry ]
  ret ptr %result
}

; A retag in the entry block must never change which pointer is returned.
; CHECK-LABEL: define ptr @entry_call(
; CHECK: [[P:%.*]] = call ptr @llvm.wasm.memtag.load(i32 0, ptr @slot)
; CHECK-NEXT: call void @retag()
; CHECK: ret ptr [[P]]
define ptr @entry_call(i1 %cond) sanitize_memtag {
entry:
  call void @retag()
  br i1 %cond, label %cold, label %hot
cold:
  ret ptr @slot
hot:
  ret ptr null
}

; A backedge must not refresh the pointer on a later iteration.
; CHECK-LABEL: define void @loop(
; CHECK: entry:
; CHECK-NEXT: [[P:%.*]] = call ptr @llvm.wasm.memtag.load(i32 0, ptr @slot)
; CHECK-NEXT: br i1
; CHECK: loop:
; CHECK-NEXT: call void @retag()
; CHECK-NEXT: store volatile i32 1, ptr [[P]]
define void @loop(i1 %start, i1 %again) sanitize_memtag {
entry:
  br i1 %start, label %loop, label %exit
loop:
  call void @retag()
  store volatile i32 1, ptr @slot
  br i1 %again, label %loop, label %exit
exit:
  ret void
}

; The resulting object must carry the private-memory linking requirement.
; PRIVATE: !{i32 1, !"wasm-feature-shared-mem", i32 45}
