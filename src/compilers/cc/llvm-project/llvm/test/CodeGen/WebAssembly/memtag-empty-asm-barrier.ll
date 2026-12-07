; RUN: llc -O0 -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s
; RUN: llc -O2 -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=SCALAR

declare void @can_unwind(ptr)
declare void @observe(ptr) nounwind
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)

; CHECK-LABEL: define void @empty_barrier(
; CHECK: call void asm sideeffect "", "r,~{memory}"
; CHECK: invoke void @can_unwind
; CHECK: cleanuppad
; CHECK: cleanupret
define void @empty_barrier() sanitize_memtag {
entry:
  %slot = alloca i64, align 8
  store i64 42, ptr %slot, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %slot)
  call void @can_unwind(ptr %slot)
  ret void
}

; SCALAR-LABEL: define i64 @scalar_barrier(
; SCALAR-NOT: alloca
; SCALAR: [[RESULT:%.*]] = call i64 asm sideeffect "", "=r,0,~{memory}"(i64 %input)
; SCALAR-NOT: memtag.
; SCALAR: ret i64 [[RESULT]]
define i64 @scalar_barrier(i64 %input) nounwind sanitize_memtag {
entry:
  %slot = alloca [8 x i8], align 8
  call void @llvm.lifetime.start.p0(ptr %slot)
  store i64 %input, ptr %slot, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %slot)
  %output = load i64, ptr %slot, align 8
  br label %done

done:
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret i64 %output
}

; SCALAR-LABEL: define i64 @published_barrier_slot(
; SCALAR: call ptr @llvm.wasm.memtag.claim.i64
; SCALAR: call void asm sideeffect "", "r,~{memory}"
; SCALAR: call void @observe(ptr
; SCALAR: call ptr @llvm.wasm.memtag.release.i64
define i64 @published_barrier_slot(i64 %input) nounwind sanitize_memtag {
entry:
  %slot = alloca [8 x i8], align 8
  store i64 %input, ptr %slot, align 8
  call void asm sideeffect "", "r,~{memory}"(ptr %slot)
  %output = load i64, ptr %slot, align 8
  call void @observe(ptr %slot)
  ret i64 %output
}
