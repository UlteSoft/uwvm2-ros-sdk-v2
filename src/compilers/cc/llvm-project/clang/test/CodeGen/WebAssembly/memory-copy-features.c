// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature +bulk-memory -target-feature -bulk-memory-opt -DOFF -verify -emit-obj -o %t %s
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature +bulk-memory -target-feature -bulk-memory-opt -DOFF -verify -emit-obj -o %t %s
// RUN: %clang_cc1 -triple wasm32 -target-feature +multimemory -target-feature -bulk-memory-opt -target-feature +bulk-memory -emit-obj -o %t %s
// RUN: %clang_cc1 -triple wasm64 -target-feature +multimemory -target-feature -bulk-memory-opt -target-feature +bulk-memory -emit-obj -o %t %s

#ifdef OFF
#if defined(__wasm_bulk_memory__) || defined(__wasm_bulk_memory_opt__)
#error inconsistent bulk memory feature macros
#endif
#else
#if !defined(__wasm_bulk_memory__) || !defined(__wasm_bulk_memory_opt__)
#error full bulk memory must imply its subset
#endif
#endif

void transfer(void *dst, const void *src, unsigned n) {
#ifdef OFF
  // expected-error@+2 {{needs target feature multimemory,bulk-memory}}
#endif
  __builtin_wasm_memory_copy(dst, src, n);
}
