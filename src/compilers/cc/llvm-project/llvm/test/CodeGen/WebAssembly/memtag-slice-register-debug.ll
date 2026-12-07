; RUN: llc -O2 -mtriple=wasm64 -mattr=+memtag -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s

source_filename = "slice.rs"

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)

; Read the spill only on the dominated path. Its two debug fragments can
; describe the SSA values even though the spill has no address any more.
; CHECK-LABEL: define i64 @slice_after_branch(
; CHECK-NOT: alloca
; CHECK-NOT: wasm.memtag
; CHECK: #dbg_value(ptr %data
; CHECK: #dbg_value(i64 %size
; CHECK: call ptr asm sideeffect "", "=r,0,~{memory}"(ptr %data)
; CHECK: call i64 asm sideeffect "", "=r,0,~{memory}"(i64 %size)
; CHECK: load volatile i8
; CHECK-NOT: wasm.memtag
; CHECK: ret i64

define i64 @slice_after_branch(ptr %data, i64 %size, i1 %take) sanitize_memtag nounwind !dbg !4 {
entry:
  %spill = alloca [16 x i8], align 8, !DIAssignID !8
    #dbg_assign(i1 poison, !6, !DIExpression(), !8, ptr %spill, !DIExpression(), !7)
  call void @llvm.lifetime.start.p0(ptr %spill)
  %length = getelementptr inbounds i8, ptr %spill, i64 8
  store ptr %data, ptr %spill, align 8, !DIAssignID !9
    #dbg_assign(ptr %data, !6, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !9, ptr %spill, !DIExpression(), !7)
  store i64 %size, ptr %length, align 8, !DIAssignID !10
    #dbg_assign(i64 %size, !6, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !10, ptr %length, !DIExpression(), !7)
  call void asm sideeffect "", "r,~{memory}"(ptr %spill) nounwind
  br i1 %take, label %read, label %done

read:
  %pointer = load ptr, ptr %spill, align 8
  %extent = load i64, ptr %length, align 8
  %value = load volatile i8, ptr %pointer, align 1
  %wide = zext i8 %value to i64
  %sum = add i64 %wide, %extent
  br label %done

done:
  %result = phi i64 [ 0, %entry ], [ %sum, %read ]
  call void @llvm.lifetime.end.p0(ptr %spill)
  ret i64 %result, !dbg !7
}

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!11, !12}
!0 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !1, producer: "WasmMTE regression", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "slice.rs", directory: ".")
!2 = !DISubroutineType(types: !3)
!3 = !{null}
!4 = distinct !DISubprogram(name: "slice_after_branch", scope: !1, file: !1, line: 1, type: !2, scopeLine: 1, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!5 = !DIBasicType(name: "slice_bits", size: 128, encoding: DW_ATE_unsigned)
!6 = !DILocalVariable(name: "slice", scope: !4, file: !1, line: 2, type: !5)
!7 = !DILocation(line: 3, column: 1, scope: !4)
!8 = distinct !DIAssignID()
!9 = distinct !DIAssignID()
!10 = distinct !DIAssignID()
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
