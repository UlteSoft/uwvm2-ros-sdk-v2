; RUN: llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -wasm-enable-sjlj -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s
; RUN: llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -wasm-enable-sjlj -verify-machineinstrs -filetype=obj %s -o /dev/null

declare i32 @setjmp(ptr) returns_twice
declare void @may_jump(ptr)
declare void @observe_bits(i64)
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg)

; A rotated loop registers the jmp_buf of each new stack object. Both the
; buffer passed to setjmp and the status field used on either return need
; the current generation. An address published in the first iteration must
; keep the tag it had when published.
; CHECK-LABEL: define i32 @rotated_frame(
; CHECK: entry.split:
; CHECK: call ptr @llvm.wasm.memtag.activate.i64(
; CHECK: [[FIRST:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: %captured = getelementptr inbounds i8, ptr [[FIRST]], i64 32
; CHECK-NEXT: store volatile ptr %captured, ptr %published
; CHECK: save:
; CHECK: [[LIVE:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: [[ENV:%[^ ]+]] = getelementptr inbounds i8, ptr [[LIVE]], i64 16
; CHECK-NEXT: call void @__wasm_setjmp(ptr [[ENV]],
; CHECK: [[STATUS:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 8
; CHECK-NEXT: store volatile i32 {{%[^ ,]+}}, ptr [[STATUS]]
; CHECK: [[READ:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 8
; CHECK-NEXT: %value = load volatile i32, ptr [[READ]]
define i32 @rotated_frame(i1 %again, ptr %published) sanitize_memtag {
entry:
  %slot = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  %env = getelementptr inbounds i8, ptr %slot, i64 16
  %status = getelementptr inbounds i8, ptr %slot, i64 8
  %captured = getelementptr inbounds i8, ptr %slot, i64 32
  store volatile ptr %captured, ptr %published
  br label %save
save:
  %rc = call i32 @setjmp(ptr %env)
  store volatile i32 %rc, ptr %status
  call void @may_jump(ptr %slot)
  %value = load volatile i32, ptr %status
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %restart, label %done
restart:
  call void @llvm.lifetime.start.p0(ptr %slot)
  br label %save
done:
  ret i32 %value
}

; A non-rotated loop with a single lifetime.start inside the loop can still
; have constant field GEPs hoisted into entry before lifetime.start. Splitting
; entry before setjmp.dispatch must not turn those dead-state GEPs into PHIs
; that freeze the reserved tag across iterations.
; CHECK-LABEL: define i32 @non_rotated_frame(
; CHECK: entry.split:
; CHECK-NOT: load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK: loop:
; CHECK: call ptr @llvm.wasm.memtag.activate.i64(
; CHECK: [[NR_LIVE:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: [[NR_ENV:%[^ ]+]] = getelementptr inbounds i8, ptr [[NR_LIVE]], i64 16
; CHECK-NEXT: call void @__wasm_setjmp(ptr [[NR_ENV]],
; CHECK: [[NR_STATUS:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 8
; CHECK-NEXT: store volatile i32 {{%[^ ,]+}}, ptr [[NR_STATUS]]
; CHECK: [[NR_ARG:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 32
; CHECK-NEXT: invoke void @may_jump(ptr [[NR_ARG]])
define i32 @non_rotated_frame(i1 %again) sanitize_memtag {
entry:
  %slot = alloca [64 x i8], align 16
  %env = getelementptr inbounds i8, ptr %slot, i64 16
  %status = getelementptr inbounds i8, ptr %slot, i64 8
  %arg = getelementptr inbounds i8, ptr %slot, i64 32
  br label %loop
loop:
  call void @llvm.lifetime.start.p0(ptr %slot)
  %rc = call i32 @setjmp(ptr %env)
  store volatile i32 %rc, ptr %status
  call void @may_jump(ptr %arg)
  %value = load volatile i32, ptr %status
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %loop, label %done
done:
  ret i32 %value
}

; Chained constant field GEPs and memset uses in a rotated loop must also
; observe the live generation on every iteration.
; CHECK-LABEL: define void @chained_and_memset_rotated(
; CHECK: save:
; CHECK: [[CM_SUB1:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 16
; CHECK-NEXT: [[CM_ENV:%[^ ]+]] = getelementptr inbounds i8, ptr [[CM_SUB1]], i64 8
; CHECK-NEXT: call void @__wasm_setjmp(ptr [[CM_ENV]],
; CHECK: [[CM_SUB2:%[^ ]+]] = getelementptr inbounds i8, ptr {{%[^ ,]+}}, i64 16
; CHECK-NEXT: call void @llvm.memset.p0.i64(ptr [[CM_SUB2]], i8 0, i64 16, i1 false)
define void @chained_and_memset_rotated(i1 %again) sanitize_memtag {
entry:
  %slot = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  %sub = getelementptr inbounds i8, ptr %slot, i64 16
  %env = getelementptr inbounds i8, ptr %sub, i64 8
  br label %save
save:
  %rc = call i32 @setjmp(ptr %env)
  call void @llvm.memset.p0.i64(ptr %sub, i8 0, i64 16, i1 false)
  call void @may_jump(ptr %slot)
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %restart, label %done
restart:
  call void @llvm.lifetime.start.p0(ptr %slot)
  br label %save
done:
  ret void
}

; Dead-state ADM tag derivations hoisted into entry must stay above
; setjmp.dispatch and rematerialize against the active generation inside the
; loop, while a pointer integer captured while live keeps its generation.
; CHECK-LABEL: define void @dead_adm_derivation_with_setjmp(
; CHECK: body:
; CHECK: call ptr @llvm.wasm.memtag.activate.i64(
; CHECK: call void @__wasm_setjmp(
; CHECK: body.split:
; CHECK: [[ADM_T1:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: [[ADM_B1:%[^ ]+]] = ptrtoint ptr [[ADM_T1]] to i64
; CHECK-NEXT: [[ADM_H1:%[^ ]+]] = and i64 [[ADM_B1]], -281474976710656
; CHECK-NEXT: [[ADM_J1:%[^ ]+]] = or disjoint i64 %low, [[ADM_H1]]
; CHECK-NEXT: [[ADM_F1:%[^ ]+]] = inttoptr i64 [[ADM_J1]] to ptr
; CHECK-NEXT: invoke void @may_jump(ptr [[ADM_F1]])
; CHECK: [[ADM_T2:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: [[ADM_B2:%[^ ]+]] = ptrtoint ptr [[ADM_T2]] to i64
; CHECK-NEXT: [[ADM_H2:%[^ ]+]] = and i64 [[ADM_B2]], -281474976710656
; CHECK-NEXT: invoke void @observe_bits(i64 [[ADM_H2]])
; CHECK: [[ADM_CAP_T:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: %captured = ptrtoint ptr [[ADM_CAP_T]] to i64
define void @dead_adm_derivation_with_setjmp(i1 %again) sanitize_memtag {
entry:
  %slot = alloca [64 x i8], align 16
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
  %rc = call i32 @setjmp(ptr %slot)
  call void @may_jump(ptr %field)
  call void @observe_bits(i64 %high)
  %captured = ptrtoint ptr %slot to i64
  call void @llvm.lifetime.end.p0(ptr %slot)
  call void @observe_bits(i64 %captured)
  br i1 %again, label %body, label %done
done:
  ret void
}

; A pointer captured as a value in the first iteration and also dereferenced
; across a rotated restart must keep its first-iteration tag so the stale
; access still traps on iteration 2.
; CHECK-LABEL: define i32 @stale_captured_pointer_preserved(
; CHECK: entry.split:
; CHECK: call ptr @llvm.wasm.memtag.activate.i64(
; CHECK: [[STALE_BASE:%[^ ]+]] = load volatile ptr, ptr addrspace(1) %memtag.current
; CHECK-NEXT: %captured = getelementptr inbounds i8, ptr [[STALE_BASE]], i64 32
; CHECK-NEXT: store volatile ptr %captured, ptr %published
; CHECK: save:
; CHECK: %captured{{[0-9]+}} = phi ptr [ %captured{{[0-9]+}}, %restart ], [ %captured, %entry.split ]
; CHECK: %stale = load volatile i32, ptr %captured{{[0-9]+}}
define i32 @stale_captured_pointer_preserved(i1 %again, ptr %published) sanitize_memtag {
entry:
  %slot = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr %slot)
  %env = getelementptr inbounds i8, ptr %slot, i64 16
  %captured = getelementptr inbounds i8, ptr %slot, i64 32
  store volatile ptr %captured, ptr %published
  br label %save
save:
  %rc = call i32 @setjmp(ptr %env)
  call void @may_jump(ptr %slot)
  %stale = load volatile i32, ptr %captured
  call void @llvm.lifetime.end.p0(ptr %slot)
  br i1 %again, label %restart, label %done
restart:
  call void @llvm.lifetime.start.p0(ptr %slot)
  br label %save
done:
  ret i32 %stale
}

!llvm.module.flags = !{!0}
!0 = !{i32 1, !"wasm.abi.adm.bits", i32 16}
