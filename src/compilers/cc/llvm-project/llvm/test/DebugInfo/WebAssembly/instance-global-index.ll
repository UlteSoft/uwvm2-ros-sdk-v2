; RUN: llc -mtriple=wasm32 -filetype=obj %s -o %t.32.o
; RUN: llc -mtriple=wasm64 -filetype=obj %s -o %t.64.o
; RUN: llvm-readobj -r %t.32.o | FileCheck %s --check-prefix=RELOC
; RUN: llvm-readobj -r %t.64.o | FileCheck %s --check-prefix=RELOC
; RUN: llvm-dwarfdump --debug-info %t.64.o | FileCheck %s --check-prefix=DWARF

; RELOC: R_WASM_GLOBAL_INDEX_I32 flag
; DWARF: DW_AT_name ("flag")
; DWARF: DW_AT_location (DW_OP_WASM_location 0x3 0x{{[0-9a-f]+}}, DW_OP_stack_value)

@flag = addrspace(1) global i32 0, !dbg !0

define i32 @read_flag() {
  %value = load volatile i32, ptr addrspace(1) @flag
  ret i32 %value
}

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!6, !7}
!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "flag", scope: !2, file: !3, line: 1, type: !5, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4)
!3 = !DIFile(filename: "instance.c", directory: "")
!4 = !{!0}
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
