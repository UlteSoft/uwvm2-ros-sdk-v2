// RUN: %clang_cc1 -std=c++11 -triple wasm32-unknown-wasi -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -std=c++11 -triple wasm64-unknown-wasi -emit-llvm -o - %s | FileCheck %s

struct State {
  State();
  ~State();
};

const State &instance() {
  static const State &ref = State();
  return ref;
}

// The callback registered for the temporary must take one pointer and return
// void. Its body may discard the WebAssembly complete destructor's this return.
// CHECK: call {{.*}}@__cxa_atexit(ptr @[[CLEANUP:[^,]+]], ptr null,
// CHECK: define internal void @[[CLEANUP]](ptr
// CHECK: call {{.*}}ptr @_ZN5StateD1Ev(
// CHECK: ret void
