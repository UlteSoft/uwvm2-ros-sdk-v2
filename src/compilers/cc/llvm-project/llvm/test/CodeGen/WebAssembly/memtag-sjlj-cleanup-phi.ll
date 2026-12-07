; RUN: split-file %s %t
; RUN: llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -wasm-enable-sjlj -verify-each -stop-after=wasm-stack-tagging %t/good.ll -o - | FileCheck %s
; RUN: llc -mtriple=wasm32 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -wasm-enable-sjlj -verify-machineinstrs -filetype=obj %t/good.ll -o %t/good.o
; RUN: not llc -mtriple=wasm64 -mattr=+memtag,+reference-types,+exception-handling -wasm-enable-eh -wasm-use-legacy-eh=false -exception-model=wasm -wasm-enable-sjlj -stop-after=wasm-stack-tagging %t/ambiguous.ll -o /dev/null 2>&1 | FileCheck %s --check-prefix=ERROR

;--- good.ll
declare i32 @__gxx_wasm_personality_v0(...)
declare void @work(ptr, ptr)
declare void @destroy(ptr) nounwind
declare void @observe(i32, i32) nounwind
declare i32 @setjmp(ptr) returns_twice
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)

; An outer destructor needs an existing SSA value and a field read after the
; inner destructor. It also needs the inner object's lifetime to have ended.
; CHECK-LABEL: define void @without_setjmp(
; CHECK: do.destroy:
; CHECK: invoke void @destroy(
; CHECK-NEXT: to label %{{[^ ]+}} unwind label %sjlj.cleanup
; CHECK: tail:
; CHECK-NEXT: cleanupret from %inner.pad unwind label %sjlj.cleanup
; CHECK: sjlj.cleanup:
; CHECK-NEXT: [[FORWARD:%[^ ]+]] = cleanuppad within none
; CHECK: %loaded = load i32, ptr %field, align 4{{$}}
; CHECK: call ptr @llvm.wasm.memtag.release.i64(
; CHECK: cleanupret from [[FORWARD]] unwind label %outer
; CHECK: outer:
; CHECK-NEXT: %value = phi i32 [ 7, %entry ], [ %loaded, %sjlj.cleanup ]
; CHECK-NEXT: %prior = phi i32 [ 9, %entry ], [ %available, %sjlj.cleanup ]
; CHECK: invoke void @observe(i32 %value, i32 %prior)
define void @without_setjmp(i1 %destroy.it, i32 %available) sanitize_memtag personality ptr @__gxx_wasm_personality_v0 {
entry:
  %state = alloca [2 x i32], align 4
  %local = alloca i8, align 1
  call void @llvm.lifetime.start.p0(ptr %local)
  invoke void @work(ptr %state, ptr %local) to label %body unwind label %outer
body:
  invoke void @work(ptr %state, ptr %local) to label %done unwind label %inner
done:
  call void @llvm.lifetime.end.p0(ptr %local)
  ret void
inner:
  %inner.pad = cleanuppad within none []
  br i1 %destroy.it, label %do.destroy, label %tail
do.destroy:
  call void @destroy(ptr %state) [ "funclet"(token %inner.pad) ]
  br label %tail
tail:
  %field = getelementptr inbounds [2 x i32], ptr %state, i32 0, i32 1
  %loaded = load i32, ptr %field, align 4, !range !0
  call void @llvm.lifetime.end.p0(ptr %local) [ "funclet"(token %inner.pad) ]
  cleanupret from %inner.pad unwind label %outer
outer:
  %value = phi i32 [ 7, %entry ], [ %loaded, %tail ]
  %prior = phi i32 [ 9, %entry ], [ %available, %tail ]
  %outer.pad = cleanuppad within none []
  call void @observe(i32 %value, i32 %prior) [ "funclet"(token %outer.pad) ]
  cleanupret from %outer.pad unwind to caller
}

; The same forwarding must precede the native setjmp dispatcher's invoke
; conversion. The escaping exception reaches that dispatcher after the cleanup.
; CHECK-LABEL: define i32 @with_setjmp(
; CHECK: inner:
; CHECK: invoke void @destroy(
; CHECK-NEXT: to label %{{[^ ]+}} unwind label %sjlj.cleanup
; CHECK: sjlj.cleanup:
; CHECK: %loaded = load i32, ptr
; CHECK-NEXT: %owns = trunc i32 %loaded to i1
; CHECK: cleanupret from {{%[^ ]+}} unwind label %outer
; CHECK: outer:
; CHECK-NEXT: %value = phi i1 {{.*}}[ %owns, %sjlj.cleanup ]
; CHECK: cleanupret from %outer.pad unwind label %catch.dispatch.longjmp
define i32 @with_setjmp(ptr %env) sanitize_memtag personality ptr @__gxx_wasm_personality_v0 {
entry:
  %state = alloca i32, align 4
  %rc = call i32 @setjmp(ptr %env)
  invoke void @work(ptr %state, ptr %env) to label %body unwind label %outer
body:
  invoke void @work(ptr %state, ptr %env) to label %done unwind label %inner
done:
  ret i32 %rc
inner:
  %inner.pad = cleanuppad within none []
  call void @destroy(ptr %state) [ "funclet"(token %inner.pad) ]
  %loaded = load i32, ptr %state, align 4
  %owns = trunc nuw i32 %loaded to i1
  cleanupret from %inner.pad unwind label %outer
outer:
  %value = phi i1 [ false, %entry ], [ %owns, %inner ]
  %outer.pad = cleanuppad within none []
  %flag = zext i1 %value to i32
  call void @observe(i32 %flag, i32 0) [ "funclet"(token %outer.pad) ]
  cleanupret from %outer.pad unwind to caller
}

!0 = !{i32 0, i32 64}

;--- ambiguous.ll
declare i32 @__gxx_wasm_personality_v0(...)
declare void @work(ptr, ptr)
declare i1 @destroy(ptr) nounwind
declare void @observe(i32) nounwind

; The call's result selects which cleanupret feeds the PHI. A longjmp has no
; result from which to choose an incoming value.
; ERROR: WasmMTE SjLj cannot establish the PHI values for this cleanup unwind
define void @ambiguous() sanitize_memtag personality ptr @__gxx_wasm_personality_v0 {
entry:
  %state = alloca i32, align 4
  invoke void @work(ptr %state, ptr %state) to label %body unwind label %outer
body:
  invoke void @work(ptr %state, ptr %state) to label %done unwind label %inner
done:
  ret void
inner:
  %inner.pad = cleanuppad within none []
  %choice = call i1 @destroy(ptr %state) [ "funclet"(token %inner.pad) ]
  br i1 %choice, label %left, label %right
left:
  cleanupret from %inner.pad unwind label %outer
right:
  cleanupret from %inner.pad unwind label %outer
outer:
  %value = phi i32 [ 0, %entry ], [ 1, %left ], [ 2, %right ]
  %outer.pad = cleanuppad within none []
  call void @observe(i32 %value) [ "funclet"(token %outer.pad) ]
  cleanupret from %outer.pad unwind to caller
}
