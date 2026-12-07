// RUN: %clang_cc1 -triple wasm64 -target-feature +adm \
// RUN:   -target-feature +multimemory -mwasm-adm-bits=16 -O1 -emit-llvm \
// RUN:   -o - %s | FileCheck %s --check-prefixes=ADM,NAMED
// RUN: %clang_cc1 -triple wasm32 -target-feature +adm \
// RUN:   -target-feature +multimemory -O1 -emit-llvm \
// RUN:   -o - %s | FileCheck %s --check-prefixes=PLAIN,NAMED

typedef __INTPTR_TYPE__ intptr_t;
typedef __UINTPTR_TYPE__ uintptr_t;

// ADM-LABEL: @one_past(
// ADM-NOT: alloca
// ADM: ret i1 false
_Bool one_past(int x) { return &x == &x + 1; }

// ADM-LABEL: @same_offset(
// ADM-NOT: ptrtoint
// ADM: [[DELTA:%.*]] = sub i64 %i, %j
// ADM-NEXT: [[OFFSET:%.*]] = and i64 [[DELTA]], 281474976710655
// ADM-NEXT: {{.*}}icmp eq i64 [[OFFSET]], 0
// PLAIN-LABEL: @same_offset(
// PLAIN: icmp eq i32 %i, %j
_Bool same_offset(char *p, intptr_t i, intptr_t j) { return p + i == p + j; }

// libc++ rewraps a contiguous iterator using this expression. The address
// comes from q, and the result must retain all of p's ignored bits.
// ADM-LABEL: @rewrap(
// ADM-DAG: [[Q:%.*]] = ptrtoint ptr %q to i64
// ADM-DAG: [[LOW:%.*]] = and i64 [[Q]], 281474976710655
// ADM-DAG: [[P:%.*]] = ptrtoint ptr %p to i64
// ADM-DAG: [[HIGH:%.*]] = and i64 [[P]], -281474976710656
// ADM: [[BITS:%.*]] = or disjoint i64 [[LOW]], [[HIGH]]
// ADM-NEXT: [[PTR:%.*]] = inttoptr i64 [[BITS]] to ptr
// ADM-NEXT: ret ptr [[PTR]]
char *rewrap(char *p, char *q) { return p + (q - p); }

#if __SIZEOF_POINTER__ == 8
// ADM-LABEL: @different_tags(
// ADM: ret i1 true
_Bool different_tags(char *p) {
  return p == (char *)((uintptr_t)p ^ 0xcafe000000000000ULL);
}

// ADM-LABEL: @wrap_forward(
// ADM: ret i1 true
_Bool wrap_forward(uintptr_t bits) {
  char *last = (char *)(bits | 0xffffffffffffULL);
  return (uintptr_t)(last + 1) == (bits & 0xffff000000000000ULL);
}

// ADM-LABEL: @wrap_backward(
// ADM: ret i1 true
_Bool wrap_backward(uintptr_t bits) {
  char *first = (char *)(bits & 0xffff000000000000ULL);
  return (uintptr_t)(first - 1) == (bits | 0xffffffffffffULL);
}
#endif

__builtin_wasm_memory_import(1, 32, 7, 0, 1, 2, "host", "small");
typedef char wasm32_adm7(1) *small_ptr;

// NAMED-LABEL: @named_offsets(
// NAMED-NOT: ptrtoint
// NAMED: [[D:%.*]] = sub i32 %i, %j
// NAMED-NEXT: [[O:%.*]] = and i32 [[D]], 33554431
// NAMED-NEXT: {{.*}}icmp ne i32 [[O]], 0
_Bool named_offsets(small_ptr p, int i, int j) { return p + i != p + j; }

// ADM-LABEL: @function_equality(
// ADM: icmp eq ptr %p, %q
_Bool function_equality(void (*p)(void), void (*q)(void)) { return p == q; }
