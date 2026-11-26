; RUN: split-file %s %t
; RUN: llc %t/case.ll -mtriple=wasm32 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=32
; RUN: llc %t/case.ll -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=64
; RUN: llc %t/case.ll -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: cat %t/case.ll %t/shared | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/sanitize_memtag//g' %t/case.ll | llc -mtriple=wasm64 -mattr=-memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PLAIN
;
; RUN: sed 's/nounwind sanitize_memtag {/nounwind sanitize_memtag "wasm-export-name"="explicit" {/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; source observation/call void @observe(ptr %buf)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; copy observation/store volatile ptr %arg, ptr @saved/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; copy observation/%bits = ptrtoint ptr %arg to i64/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; outside setup/%observed = call ptr @llvm.wasm.memtag.load(i32 0, ptr %dst)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; in setup/call void @side_effect()/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/ptr %buf, i32 8/ptr %buf, i32 4/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed '/store i32 %y, ptr %field/d' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; in setup/store i64 0, ptr %buf/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; copy observation/%pad = getelementptr inbounds i8, ptr %arg, i32 12/; s/; read padding/%byte = load i8, ptr %pad/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/{ noinline nounwind }/{ noinline }/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
;
; RUN: sed 's/; forwarded observation/%bits = ptrtoint ptr %copy to i64/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; forwarded observation/call void @unknown(ptr byval(%record) align 8 %copy)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; result observation/%pad = getelementptr inbounds i8, ptr %result, i32 12/;s/%v = load i64, ptr %result/%v = load i64, ptr %result\n  %b = load i8, ptr %pad/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/ptr %dst, ptr %copy, i64 16/ptr %dst, ptr @other, i64 16/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
;
; RUN: sed 's/; outside setup/%jmp = call i32 @llvm.eh.sjlj.setjmp(ptr %dst)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/label %use, label %done$/label %use, label %done, !prof !10/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
;
; PRIVATE-LABEL: define void @conditional(
; PRIVATE-NOT: %buf = alloca
; PRIVATE-NOT: call ptr @llvm.wasm.memtag.
; PRIVATE: br i1 %take, label %use, label %done
; PRIVATE: use:
; PRIVATE-NEXT: [[OUT:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i[[W]](i32 0, ptr %result, i[[W]] 16)
; PRIVATE: call void @conditional.memtag.byval(
; PRIVATE: load i64, ptr [[OUT]]
; PRIVATE: call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[OUT]], i[[W]] 16)
; PRIVATE: done:
; PRIVATE-NEXT: ret void
; PRIVATE-LABEL: define internal void @conditional.memtag.byval(
; PRIVATE: %buf = alloca %record, align 16
; PRIVATE-NEXT: [[ARG:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i[[W]](i32 0, ptr %buf, i[[W]] 16)
; PRIVATE: store i64 {{.*}}, ptr [[ARG]]
; PRIVATE: getelementptr inbounds i8, ptr [[ARG]], i32 8
; PRIVATE: store i32
; PRIVATE: call void @consume(ptr sret(%record) align 8 {{%[^,]+}}, ptr byval(%record) align 8 [[ARG]])
; PRIVATE: call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[ARG]], i[[W]] 16)
; PRIVATE: ret void
; PRIVATE: !"wasm-feature-shared-mem", i32 45
;
; RETAIN-LABEL: define void @conditional(
; RETAIN: %buf = alloca %record, align 16
; RETAIN-NEXT: [[SOURCE:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i64(i32 0, ptr %buf, i64 16)
; RETAIN: use:
; RETAIN: call void @consume({{.*}}ptr byval(%record) align 8 [[SOURCE]])
; RETAIN: call ptr @llvm.wasm.memtag.release.i64(i32 0, ptr [[SOURCE]], i64 16)
; RETAIN-NOT: define internal void @conditional.memtag.byval(
;
; PLAIN-LABEL: define void @conditional(
; PLAIN: %buf = alloca %record, align 8
; PLAIN: call void @consume({{.*}}ptr byval(%record) align 8 %buf)
; PLAIN-NOT: define internal void @conditional.memtag.byval(

;--- case.ll
%record = type <{ i64, i32, [4 x i8] }>
@saved = external global ptr
@other = external global %record
declare void @observe(ptr)
declare void @side_effect()
declare i32 @llvm.eh.sjlj.setjmp(ptr)
declare ptr @llvm.wasm.memtag.load(i32 immarg, ptr)
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias, ptr noalias, i64, i1 immarg)
declare void @unknown(ptr byval(%record) align 8) nounwind
define internal void @forward(ptr sret(%record) %dst, ptr byval(%record) %copy) nounwind {
  ; forwarded observation
  call void @llvm.memcpy.p0.p0.i64(ptr %dst, ptr %copy, i64 16, i1 false)
  ret void
}

define internal void @consume(ptr sret(%record) align 8 %out, ptr byval(%record) align 8 %arg) #0 {
  ; copy observation
  ; read padding
  %f = getelementptr inbounds i8, ptr %arg, i32 8
  %p = load i32, ptr %f
  %next = add i32 %p, 1
  store i32 %next, ptr %f
  call void @forward(ptr sret(%record) %out, ptr byval(%record) %arg)
  %x = load i64, ptr %arg
  store i64 %x, ptr %out
  ret void
}

define void @conditional(i1 %take, i64 %x, i32 %y, ptr %dst) nounwind sanitize_memtag {
entry:
  %buf = alloca %record, align 8
  %result = alloca %record, align 8
  ; source observation
  ; outside setup
  br i1 %take, label %use, label %done
use:
  call void @llvm.lifetime.start.p0(ptr %result)
  store i64 %x, ptr %buf, align 8
  %field = getelementptr inbounds i8, ptr %buf, i32 8
  ; in setup
  store i32 %y, ptr %field, align 8
  call void @consume(ptr sret(%record) align 8 %result, ptr byval(%record) align 8 %buf)
  ; result observation
  %v = load i64, ptr %result
  store i64 %v, ptr %dst
  call void @llvm.lifetime.end.p0(ptr %result)
  br label %done
done:
  ret void
}

attributes #0 = { noinline nounwind }
!10 = !{!"branch_weights", i32 99, i32 1}

;--- shared
!llvm.module.flags = !{!0}
!0 = !{i32 1, !"wasm-feature-shared-mem", i32 43}
