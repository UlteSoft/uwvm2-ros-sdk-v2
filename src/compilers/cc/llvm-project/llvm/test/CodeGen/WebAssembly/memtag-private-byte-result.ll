; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging < %s | FileCheck %s
; RUN: llc -mtriple=wasm64 -mattr=+memtag,+atomics,+bulk-memory -wasm-promote-local-byte-results -verify-each -stop-after=wasm-stack-tagging < %s | FileCheck %s

declare void @llvm.lifetime.start.p0(ptr captures(none))
declare void @llvm.lifetime.end.p0(ptr captures(none))
declare void @observe(ptr) nounwind

define internal fastcc void @write(ptr %out, double %x) sanitize_memtag nounwind {
entry:
  store double %x, ptr %out, align 8
  %middle = getelementptr inbounds i8, ptr %out, i64 8
  store i32 2, ptr %middle, align 8
  %last = getelementptr inbounds i8, ptr %out, i64 16
  store double 3.000000e+00, ptr %last, align 8
  ret void
}

; CHECK-LABEL: define double @private_result(
; CHECK-NOT: alloca
; CHECK-NOT: @write
; CHECK-NOT: @llvm.wasm.memtag
; CHECK: ret double
define double @private_result(double %x) sanitize_memtag nounwind {
entry:
  %result = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr %result)
  call fastcc void @write(ptr %result, double %x)
  %a = load double, ptr %result, align 8
  %middle = getelementptr inbounds i8, ptr %result, i64 8
  %b = load i32, ptr %middle, align 8
  %last = getelementptr inbounds i8, ptr %result, i64 16
  %c = load double, ptr %last, align 8
  call void @llvm.lifetime.end.p0(ptr %result)
  %d = sitofp i32 %b to double
  %e = fadd double %a, %d
  %f = fadd double %e, %c
  ret double %f
}

; CHECK-LABEL: define double @observed_result(
; CHECK: call {{.*}}@llvm.wasm.memtag.
; CHECK: call fastcc void @write
; CHECK: call void @observe
; CHECK: ret double
define double @observed_result(double %x) sanitize_memtag nounwind {
entry:
  %result = alloca [24 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr %result)
  call fastcc void @write(ptr %result, double %x)
  call void @observe(ptr %result)
  %a = load double, ptr %result, align 8
  %last = getelementptr inbounds i8, ptr %result, i64 16
  %b = load double, ptr %last, align 8
  call void @llvm.lifetime.end.p0(ptr %result)
  %sum = fadd double %a, %b
  ret double %sum
}
