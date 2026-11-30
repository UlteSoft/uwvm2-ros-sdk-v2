; RUN: llc -mtriple=wasm32 -filetype=obj %s -o - | obj2yaml | FileCheck %s
; RUN: llc -mtriple=wasm64 -filetype=obj %s -o - | obj2yaml | FileCheck %s
; RUN: llc -mtriple=wasm64 %s -o - | llvm-mc -triple=wasm64 -filetype=obj | obj2yaml | FileCheck %s

; Core globals initialize per instance. Floating initializers preserve their
; exact bits, including negative zero and the payload of a quiet NaN.
@counter = addrspace(1) global i32 2
@bias = addrspace(1) global i64 -131
@negzero = addrspace(1) global float -0.0
@payload = addrspace(1) constant double 0x7FF800000000000B

; The text assembler must see the type before a function reads this global.
define i32 @read_counter() {
  %value = load volatile i32, ptr addrspace(1) @counter
  ret i32 %value
}

; CHECK: Type: GLOBAL
; CHECK: Opcode: I32_CONST
; CHECK-NEXT: Value: 2
; CHECK: Opcode: I64_CONST
; CHECK-NEXT: Value: -131
; CHECK: Opcode: F32_CONST
; CHECK-NEXT: Value: 2147483648
; CHECK: Opcode: F64_CONST
; CHECK-NEXT: Value: 9221120237041090571
