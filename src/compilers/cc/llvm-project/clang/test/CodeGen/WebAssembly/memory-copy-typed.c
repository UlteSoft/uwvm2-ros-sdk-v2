// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -O1 -emit-llvm -o - %s | FileCheck %s --check-prefixes=CHECK,W32
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -O1 -emit-llvm -o - %s | FileCheck %s --check-prefixes=CHECK,W64
// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -O1 -S -o - %s | FileCheck %s --check-prefix=ASM
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -O1 -S -o - %s | FileCheck %s --check-prefix=ASM
// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -DNEGATIVE -verify -fsyntax-only %s
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +bulk-memory -target-feature +adm -DNEGATIVE -verify -fsyntax-only %s

__builtin_wasm_memory_define(1, 32, 0, 0, 1, 1, "");
__builtin_wasm_memory_define(2, 64, 16, 0, 1, 1, "");
typedef unsigned char wasm32(1) *narrow;
typedef unsigned char wasm64_adm16(2) *wide;
typedef unsigned long long u64;

// CHECK-LABEL: @copy_buffers(
// CHECK: call void @llvm.wasm.memory.copy.typed.i32.i64.i32(i32 1, i32 2, i32 {{.*}}, i64 {{.*}}, i32 %n)
// CHECK: call void @llvm.wasm.memory.copy.typed.i64.i32.i32(i32 2, i32 1, i64 {{.*}}, i32 {{.*}}, i32 %n)
// CHECK: call void @llvm.wasm.memory.copy.typed.i64.i64.i64(i32 2, i32 2, i64 {{.*}}, i64 {{.*}}, i64 %m)
// CHECK: call void @llvm.wasm.memory.copy.typed.i32.i32.i32(i32 1, i32 1, i32 {{.*}}, i32 {{.*}}, i32 %n)
// W32: call void @llvm.wasm.memory.copy.typed.i32.i64.i32(i32 0, i32 2,
// W32: call void @llvm.wasm.memory.copy.typed.i64.i32.i32(i32 2, i32 0,
// W64: call void @llvm.wasm.memory.copy.typed.i64.i64.i64(i32 0, i32 2,
// W64: call void @llvm.wasm.memory.copy.typed.i64.i64.i64(i32 2, i32 0,
// ASM: .wasm_memory_type 1, 32, 0, 0
// ASM: .wasm_memory_type 2, 64, 16, 0
// ASM-LABEL: copy_buffers:
// ASM: memory.copy 1, 2
// ASM: memory.copy 2, 1
// ASM: memory.copy 2, 2
// ASM: memory.copy 1, 1
// ASM: memory.copy 0, 2
// ASM: memory.copy 2, 0
void copy_buffers(narrow p, wide q, unsigned n, u64 m, void *dst, const void *src) {
  __builtin_wasm_memory_copy(p, q, n);
  __builtin_wasm_memory_copy(q, p, n);
  __builtin_wasm_memory_copy(q + 1, q, m);
  __builtin_wasm_memory_copy(p + 1, p, n);
  __builtin_wasm_memory_copy(dst, q, n);
  __builtin_wasm_memory_copy(q, src, n);
}

#ifdef NEGATIVE
void bad(narrow p, wide q, const void *r, u64 m) {
  __builtin_wasm_memory_copy(1, p, 16); // expected-error {{expected a linear memory object pointer}}
  __builtin_wasm_memory_copy(p, bad, 1); // expected-error {{expected a linear memory object pointer}}
  __builtin_wasm_memory_copy(r, p, 16); // expected-error {{memory.copy destination must be writable}}
  __builtin_wasm_memory_copy(p, q, -1); // expected-error {{byte count out of range}}
  __builtin_wasm_memory_copy(q, p, 0x100000000ULL); // expected-error {{byte count out of range}}
  __builtin_wasm_memory_copy(p, q, m); // expected-error {{byte count exceeds the common address width}}
  __builtin_wasm_memory_copy(q, q, q); // expected-error {{expected an integer byte count}}
}
#endif
