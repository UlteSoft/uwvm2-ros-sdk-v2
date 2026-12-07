; RUN: llc -O2 -mtriple=wasm64 -mattr=+memtag -verify-each %s -o - | FileCheck %s
; RUN: llc -O2 -mtriple=wasm64 -wasm-expand-unsigned-high-product -mattr=+memtag -verify-each %s -o - | FileCheck %s --check-prefix=EXPAND

; CHECK-LABEL: high_product:
; CHECK-NOT: __multi3
; CHECK: i64.mul
; CHECK: i64.mul
; CHECK: i64.mul
; CHECK: i64.mul
; CHECK-NOT: __multi3
; CHECK: end_function
define i64 @high_product(i64 %a, i64 %b) sanitize_memtag {
  %a128 = zext i64 %a to i128
  %b128 = zext i64 %b to i128
  %p = mul i128 %a128, %b128
  %hi = lshr i128 %p, 64
  %answer = trunc i128 %hi to i64
  ret i64 %answer
}

; CHECK-LABEL: plain_high_product:
; CHECK: call __multi3
; CHECK: end_function
; EXPAND-LABEL: plain_high_product:
; EXPAND-NOT: __multi3
; EXPAND: i64.mul
; EXPAND: i64.mul
; EXPAND: i64.mul
; EXPAND: i64.mul
; EXPAND-NOT: __multi3
; EXPAND: end_function
define i64 @plain_high_product(i64 %a, i64 %b) {
  %a128 = zext i64 %a to i128
  %b128 = zext i64 %b to i128
  %p = mul i128 %a128, %b128
  %hi = lshr i128 %p, 64
  %answer = trunc i128 %hi to i64
  ret i64 %answer
}
