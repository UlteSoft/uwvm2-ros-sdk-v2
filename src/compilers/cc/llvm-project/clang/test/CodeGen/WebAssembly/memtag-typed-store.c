// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +adm \
// RUN:   -target-feature +memtag -O1 -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +adm \
// RUN:   -target-feature +memtag -O1 -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +adm \
// RUN:   -target-feature +memtag -DNEGATIVE -verify -fsyntax-only %s

// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +adm -target-feature +memtag -O1 -S -o - %s | FileCheck %s --check-prefix=ASM
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +adm -target-feature +memtag -O1 -S -o - %s | FileCheck %s --check-prefix=ASM

// ASM-NOT: .wasm_memory_type 1, 32
// ASM: .wasm_memory_type 1, 64, 255, 1
// ASM: .wasm_memory_type 2, 32, 255, 1
// ASM-NOT: .wasm_memory_type 2, 64
// ASM: memtag.store 1
// ASM: memtag.storez 1
// ASM: memtag.store 2
// ASM: memtag.storez 2

__builtin_wasm_memory_define(1, 64, 16, 1, 1, 1, "");
__builtin_wasm_memory_define(2, 32, 8, 1, 1, 1, "");
typedef volatile unsigned char wasm64_adm16(1) *wide;
typedef volatile unsigned char wasm32_adm8(2) *narrow;

// CHECK-LABEL: @store_wide(
// CHECK: call void @llvm.wasm.memtag.store.typed.i64(i32 1, i64 {{.*}}, i64 %n)
// CHECK: call void @llvm.wasm.memtag.storez.typed.i64(i32 1, i64 {{.*}}, i64 4294967312)
void store_wide(wide p, unsigned long long n) {
  __builtin_wasm_memtag_store(1, p, n);
  __builtin_wasm_memtag_storez(1, p, 0x100000010ULL);
}

// CHECK-LABEL: @store_narrow(
// CHECK: call void @llvm.wasm.memtag.store.typed.i32(i32 2, i32 {{.*}}, i32 %n)
// CHECK: call void @llvm.wasm.memtag.storez.typed.i32(i32 2, i32 {{.*}}, i32 16)
void store_narrow(narrow p, unsigned n) {
  __builtin_wasm_memtag_store(2, p, n);
  __builtin_wasm_memtag_storez(2, p, 16);
}

#ifdef NEGATIVE
void bad(wide p, narrow q, int index) {
  __builtin_wasm_memtag_store(2, p, 16); // expected-error {{index does not match the pointer's memory}}
  __builtin_wasm_memtag_storez(0, q, 16); // expected-error {{index does not match the pointer's memory}}
  __builtin_wasm_memtag_store(2, q, 0x100000010ULL); // expected-error {{byte count out of range}}
  __builtin_wasm_memtag_storez(1, p, -16); // expected-error {{byte count out of range}}
  __builtin_wasm_memtag_store(1, p, p); // expected-error {{expected an integer byte count}}
  __builtin_wasm_memtag_store(index, p, 16); // expected-error {{must be a constant integer}}
}
#endif
