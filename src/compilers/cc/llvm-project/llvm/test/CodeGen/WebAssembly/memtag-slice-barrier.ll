; RUN: llc -O2 -mtriple=wasm64 -mattr=+memtag -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr) nounwind

; The two-word slice spill is local, but its pointer still addresses the
; original allocation and retains its full tagged representation.
; CHECK-LABEL: define i64 @slice_barrier(
; CHECK-NOT: alloca
; CHECK-NOT: wasm.memtag
; CHECK: call ptr asm sideeffect "", "=r,0,~{memory}"(ptr %data)
; CHECK-NEXT: {{.*}}call i64 asm sideeffect "", "=r,0,~{memory}"(i64 %size)
; CHECK: load volatile i8
define i64 @slice_barrier(ptr %data, i64 %size, i1 %take) sanitize_memtag nounwind {
entry:
  %spill = alloca [16 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr %spill)
  br i1 %take, label %use, label %done

use:
  %length = getelementptr inbounds i8, ptr %spill, i64 8
  store ptr %data, ptr %spill, align 8
  store i64 %size, ptr %length, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %spill) nounwind
  %pointer = load ptr, ptr %spill, align 8
  %extent = load i64, ptr %length, align 8
  %value = load volatile i8, ptr %pointer, align 1
  %wide = zext i8 %value to i64
  %result = add i64 %wide, %extent
  br label %done

done:
  %out = phi i64 [ 0, %entry ], [ %result, %use ]
  call void @llvm.lifetime.end.p0(ptr %spill)
  ret i64 %out
}

; CHECK-LABEL: define i64 @observed_spill(
; CHECK: alloca
; CHECK: call ptr @llvm.wasm.memtag.claim
; CHECK: call void @observe
define i64 @observed_spill(ptr %data, i64 %size) sanitize_memtag nounwind {
  %spill = alloca [16 x i8], align 8
  %length = getelementptr inbounds i8, ptr %spill, i64 8
  store ptr %data, ptr %spill, align 8
  store i64 %size, ptr %length, align 8
  call void @observe(ptr %spill)
  call void asm sideeffect "", "r,~{memory}"(ptr %spill) nounwind
  %extent = load i64, ptr %length, align 8
  ret i64 %extent
}
