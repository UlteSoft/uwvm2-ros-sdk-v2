; RUN: llc -mtriple=wasm32 -verify-each -stop-after=WebAssembly-globals-tagging < %s | FileCheck %s
; RUN: llc -mtriple=wasm64 -verify-each -stop-after=WebAssembly-globals-tagging < %s | FileCheck %s
; RUN: llc -mtriple=wasm64 -verify-each -filetype=obj < %s -o /dev/null
;
; A pthread instance can keep its flag in a Core global while sharing a
; tagged linear heap. Only the latter can supply a pointer to memtag.load.
@instance_flag = addrspace(1) global i32 0, sanitize_memtag
@external_flag = external addrspace(1) global i32
@linear_object = internal global i32 0, sanitize_memtag

; CHECK: @instance_flag = addrspace(1) global i32 0{{$}}
; CHECK-LABEL: define i32 @exchange_flag(
; CHECK-NOT: memtag.load
; CHECK: load volatile i32, ptr addrspace(1) @external_flag
; CHECK: store volatile i32 {{.*}}, ptr addrspace(1) @instance_flag
; CHECK-NOT: memtag.load
; CHECK: ret i32
define i32 @exchange_flag() sanitize_memtag {
  %v = load volatile i32, ptr addrspace(1) @external_flag
  store volatile i32 %v, ptr addrspace(1) @instance_flag
  ret i32 %v
}

; CHECK-LABEL: define i32 @read_heap(
; CHECK: call ptr @llvm.wasm.memtag.load(i32 0, ptr @linear_object)
define i32 @read_heap() sanitize_memtag {
  %v = load volatile i32, ptr @linear_object
  ret i32 %v
}
