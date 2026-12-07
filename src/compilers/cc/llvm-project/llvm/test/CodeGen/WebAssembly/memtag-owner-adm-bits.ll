; RUN: llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=IR
; RUN: llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -verify-machineinstrs -asm-verbose=false %s -o - | FileCheck %s --check-prefix=ASM

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe_address(ptr) nounwind
declare void @observe_bits(i64) nounwind
declare void @may_throw(ptr)
declare i32 @__gxx_wasm_personality_v0(...)

; The first iteration's field address is loop-invariant in untagged IR.
; After the rotated lifetime start, both direct accesses use the live slot.
; IR-LABEL: define i8 @rotated_field_uses(
; IR: loop:
; IR: [[CURSOR:%[^ ]+]] = getelementptr inbounds [32 x i8], ptr {{%[^ ,]+}}, i64 0, i64 31
; IR-NEXT: store i8 %value, ptr [[CURSOR]]
; IR: [[READ:%[^ ]+]] = getelementptr inbounds [32 x i8], ptr {{%[^ ,]+}}, i64 0, i64 31
; IR-NEXT: %byte = load volatile i8, ptr [[READ]]
; IR: latch:
; IR: call ptr @llvm.wasm.memtag.activate.i64(
define i8 @rotated_field_uses(i8 %value, i1 %again) nounwind sanitize_memtag {
entry:
  %slot = alloca [32 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  %field = getelementptr inbounds [32 x i8], ptr %slot, i64 0, i64 31
  br label %loop
loop:
  store i8 %value, ptr %field, align 1
  %byte = load volatile i8, ptr %field, align 1
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %latch, label %done
latch:
  call void @llvm.lifetime.start.p0(ptr %slot)
  br label %loop
done:
  ret i8 %byte
}

; Each iteration publishes the same field offset of a newly live object.
; Both the complete iterator and a separately consumed copy of its high bits
; must use the generation of this iteration. Bits captured while live stay
; valid integer values at the observation after the end.
; IR-LABEL: define void @iterations(
; IR: body:
; IR: [[LIVE:%[^ ]+]] = call ptr @llvm.wasm.memtag.activate.i64(
; IR: [[BITS:%[^ ]+]] = ptrtoint ptr [[LIVE]] to i64
; IR-NEXT: [[TAG:%[^ ]+]] = and i64 [[BITS]], -281474976710656
; IR-NEXT: [[JOIN:%[^ ]+]] = or disjoint i64 %low, [[TAG]]
; IR-NEXT: [[FIELD:%[^ ]+]] = inttoptr i64 [[JOIN]] to ptr
; IR-NEXT: call void @observe_address(ptr [[FIELD]])
; IR: [[OBS_BITS:%[^ ]+]] = ptrtoint ptr [[LIVE]] to i64
; IR-NEXT: [[OBS_TAG:%[^ ]+]] = and i64 [[OBS_BITS]], -281474976710656
; IR-NEXT: call void @observe_bits(i64 [[OBS_TAG]])
; IR: %captured = ptrtoint ptr [[LIVE]] to i64
; IR: finish:
; IR: call ptr @llvm.wasm.memtag.release.i64(
; IR: call void @observe_bits(i64 %captured)
define void @iterations(i1 %again) nounwind sanitize_memtag {
entry:
  %slot = alloca [2 x i64], align 16
  %base = ptrtoint ptr %slot to i64
  %high = and i64 %base, -281474976710656
  %second = getelementptr inbounds i8, ptr %slot, i64 8
  %address = ptrtoint ptr %second to i64
  %low = and i64 %address, 281474976710648
  %joined = or disjoint i64 %low, %high
  %field = inttoptr i64 %joined to ptr
  br label %body
body:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe_address(ptr %field)
  call void @observe_bits(i64 %high)
  %captured = ptrtoint ptr %slot to i64
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  call void @observe_bits(i64 %captured)
  br i1 %again, label %body, label %return
return:
  ret void
}

; A byte cursor into an aligned object may be hoisted as an integer OR.
; It must use the current iteration's tag even if its offset is invariant.
; IR-LABEL: define void @aligned_byte_cursor(
; IR: body:
; IR: [[OWNER:%[^ ]+]] = call ptr @llvm.wasm.memtag.activate.i64(
; IR: [[BASE:%[^ ]+]] = ptrtoint ptr [[OWNER]] to i64
; IR-NEXT: [[BYTE:%[^ ]+]] = or disjoint i64 [[BASE]], 3
; IR-NEXT: [[PTR:%[^ ]+]] = inttoptr i64 [[BYTE]] to ptr
; IR-NEXT: call void @observe_address(ptr [[PTR]])
define void @aligned_byte_cursor(i1 %again) nounwind sanitize_memtag {
entry:
  %slot = alloca i32, align 4
  %base = ptrtoint ptr %slot to i64
  %byte = or disjoint i64 %base, 3
  %cursor = inttoptr i64 %byte to ptr
  br label %body
body:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe_address(ptr %cursor)
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %body, label %return
return:
  ret void
}

; Native EH carries the current owner across funclets in a Wasm local.
; Extracting its ADM field must read that register at pointer width.
; IR-LABEL: define void @funclet_high_bits(
; IR-NOT: %memtag.active = alloca
; IR: resumed:
; IR: [[TOKEN:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; IR-NEXT: %bits = ptrtoint ptr [[TOKEN]] to i64
; IR-NEXT: %high = and i64 %bits, -281474976710656
; ASM-LABEL: funclet_high_bits:
; ASM-NOT: i64.load16_u
; ASM: call observe_bits
; ASM-NOT: i64.load16_u
; ASM: end_function
define void @funclet_high_bits() sanitize_memtag personality ptr @__gxx_wasm_personality_v0 {
entry:
  %slot = alloca [2 x i64], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  invoke void @may_throw(ptr %slot) to label %resumed unwind label %cleanup
resumed:
  %bits = ptrtoint ptr %slot to i64
  %high = and i64 %bits, -281474976710656
  call void @observe_bits(i64 %high)
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret void
cleanup:
  %pad = cleanuppad within none []
  cleanupret from %pad unwind to caller
}

; This end is reached both with and without a start. The dynamic state
; distinguishes the incoming cases even when the function has a personality.
; IR-LABEL: define void @mixed_state(
; IR: %memtag.active = alloca i32, {{.*}}addrspace(1)
; IR: load i32, ptr addrspace(1) %memtag.active
define void @mixed_state(i1 %take) nounwind sanitize_memtag personality ptr @__gxx_wasm_personality_v0 {
entry:
  %slot = alloca [2 x i64], align 16
  br i1 %take, label %start, label %end
start:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe_address(ptr %slot)
  br label %end
end:
  call void @llvm.lifetime.end.p0(ptr %slot)
  ret void
}

!llvm.module.flags = !{!0}
!0 = !{i32 1, !"wasm.abi.adm.bits", i32 16}
