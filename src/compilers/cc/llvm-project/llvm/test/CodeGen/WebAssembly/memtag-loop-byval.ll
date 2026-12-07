; RUN: split-file %s %t
; RUN: llc %t/case.ll -mtriple=wasm32 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=32
; RUN: llc %t/case.ll -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=64
; RUN: llc %t/case.ll -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: cat %t/case.ll %t/shared-flag | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/sanitize_memtag//g' %t/case.ll | llc -mtriple=wasm64 -mattr=-memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PLAIN
;
; Exercise each rejection independently against the same eligible loop.
; RUN: sed 's/; source observation/call void @observe(ptr %dot)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; source observation/%bits = ptrtoint ptr %src to i64/;s/; use address bits/call void @observe_bits(i64 %bits)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; callee observation/store volatile ptr %arg, ptr @saved/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; callee address/%other = load volatile ptr, ptr @saved/;s/; callee observation/%same = icmp eq ptr %arg, %other/;s/; use comparison/call void @observe_bit(i1 %same)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/getelementptr inbounds i8, ptr %arg, i32 8/getelementptr inbounds i8, ptr %arg, i32 9/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed '/store i32 10, ptr %base/d' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/store i32 10, ptr %base/store i32 %i, ptr %base/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/; source observation/call void @llvm.lifetime.start.p0(ptr %src)/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN
; RUN: sed 's/%value = call i64 @read_options(ptr byval/call void @write_result(ptr sret/;s/ret i64 %value/ret i64 0/' %t/case.ll | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=RETAIN

; PRIVATE-LABEL: define i64 @loop_source(
; PRIVATE: %memtag.byval.source = alloca %options, align 16
; PRIVATE-NEXT: [[OWNER:%[^ ]+]] = call ptr @llvm.wasm.memtag.claim.i[[W]](i32 0, ptr %memtag.byval.source, i[[W]] 16)
; PRIVATE-NEXT: store i128 792281625991193603326078877701, ptr [[OWNER]], align 8
; PRIVATE-NOT: llvm.wasm.memtag.
; PRIVATE: loop:
; PRIVATE-NOT: llvm.wasm.memtag.
; PRIVATE: call i64 @read_options(ptr byval(%options) align 8 [[OWNER]])
; PRIVATE-NOT: llvm.wasm.memtag.
; PRIVATE: done:
; PRIVATE: call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[OWNER]], i[[W]] 16)
; PRIVATE-NEXT: ret i64
; PRIVATE: !"wasm-feature-shared-mem", i32 45
;
; RETAIN-LABEL: define i64 @loop_source(
; RETAIN-NOT: %memtag.byval.source
; RETAIN: call ptr @llvm.wasm.memtag.reserve.
; RETAIN: loop:
; RETAIN: call ptr @llvm.wasm.memtag.activate.
; RETAIN: call {{.*}}@{{read_options|write_result}}(
; RETAIN: call ptr @llvm.wasm.memtag.release.
; RETAIN: call ptr @llvm.wasm.memtag.reserve.
; RETAIN: done:
; RETAIN: call ptr @llvm.wasm.memtag.release.
; RETAIN: ret i64
;
; PLAIN-LABEL: define i64 @loop_source(
; PLAIN: %src = alloca %options, align 8
; PLAIN: loop:
; PLAIN-NOT: llvm.wasm.memtag.
; PLAIN: call i64 @read_options(ptr byval(%options) align 8 %src)
; PLAIN-NOT: llvm.wasm.memtag.
; PLAIN: ret i64

;--- case.ll
%options = type { i64, i8, i32 }
@saved = external global ptr
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr)
declare void @observe_bits(i64)
declare void @observe_bit(i1)
declare void @reenter() nounwind
define internal void @write_result(ptr sret(%options) %arg) nounwind {
  store i64 17, ptr %arg, align 8
  ret void
}

define linkonce_odr hidden i64 @read_options(ptr byval(%options) align 8 %arg) noinline nounwind !dbg !4 {
entry:
    #dbg_declare(ptr %arg, !6, !DIExpression(), !7)
  ; callee address
  ; callee observation
  ; use comparison
  %format = load i64, ptr %arg, align 8
  %field = getelementptr inbounds i8, ptr %arg, i32 8
  %dot = load i8, ptr %field, align 8
  %wide = zext i8 %dot to i64
  %result = add i64 %format, %wide
  ret i64 %result
}

; The preheader GEPs are address preparation. Every actual field store is
; after the start in the loop. An unrelated call may recurse into loop_source.
define i64 @loop_source(i32 %n) nounwind sanitize_memtag !dbg !8 {
entry:
  %src = alloca %options, align 8
    #dbg_declare(ptr %src, !9, !DIExpression(), !10)
  %dot = getelementptr inbounds i8, ptr %src, i32 8
  %base = getelementptr inbounds i8, ptr %src, i32 12
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  call void @llvm.lifetime.start.p0(ptr %src)
  store i64 5, ptr %src, align 8
  store i8 46, ptr %dot, align 8
  store i32 10, ptr %base, align 4
  ; source observation
  ; use address bits
  call void @reenter()
  %value = call i64 @read_options(ptr byval(%options) align 8 %src), !dbg !10
  call void @llvm.lifetime.end.p0(ptr %src)
  %next = add i32 %i, 1
  %again = icmp ult i32 %next, %n
  br i1 %again, label %loop, label %done
done:
  ret i64 %value
}

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!1}
!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !2, producer: "test", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !{i32 2, !"Debug Info Version", i32 3}
!2 = !DIFile(filename: "byval.c", directory: "/")
!3 = !DISubroutineType(types: !5)
!4 = distinct !DISubprogram(name: "read_options", scope: !2, file: !2, line: 1, type: !3, scopeLine: 1, spFlags: DISPFlagDefinition, unit: !0)
!5 = !{}
!6 = !DILocalVariable(name: "arg", arg: 1, scope: !4, file: !2, line: 1, type: !11)
!7 = !DILocation(line: 1, column: 1, scope: !4)
!8 = distinct !DISubprogram(name: "loop_source", scope: !2, file: !2, line: 2, type: !3, scopeLine: 2, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocalVariable(name: "src", scope: !8, file: !2, line: 3, type: !11)
!10 = !DILocation(line: 3, column: 1, scope: !8)
!11 = !DICompositeType(tag: DW_TAG_structure_type, name: "options", file: !2, line: 1, size: 128, elements: !5)

;--- shared-flag
!llvm.module.flags = !{!20}
!20 = !{i32 1, !"wasm-feature-shared-mem", i32 43}
