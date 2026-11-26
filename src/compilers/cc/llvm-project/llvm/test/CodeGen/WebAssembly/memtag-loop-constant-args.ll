; RUN: llc -mtriple=wasm32 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=PRIVATE
; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=PRIVATE
; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-machineinstrs %s -o - | FileCheck %s --check-prefix=ASM
; RUN: llc -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed '/store i32 10, ptr %base/d' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; publish address/store volatile ptr %options, ptr @saved/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; publish address/%pad = getelementptr inbounds i8, ptr %options, i32 9\n  %byte = load volatile i8, ptr %pad/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; publish source/call void @observe(ptr %dot)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/sanitize_memtag//g' %s | llc -mtriple=wasm64 -mattr=-memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP

%options = type { i64, i8, i32 }
%result = type { ptr, i32 }
@saved = external global ptr
declare void @observe(ptr) nounwind
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)

; The generic definition retains the normal ABI for other translation units.
; PRIVATE-LABEL: define linkonce_odr hidden void @parse(ptr sret(%result) %out, ptr byval(%options) %options)
define linkonce_odr hidden void @parse(ptr sret(%result) %out, ptr byval(%options) %options) nounwind sanitize_memtag {
  ; publish address
  %base = getelementptr inbounds i8, ptr %options, i32 12
  %v = load i32, ptr %base, align 4
  %ec = getelementptr inbounds %result, ptr %out, i32 0, i32 1
  store i32 %v, ptr %ec, align 4
  ret void
}

; PRIVATE-LABEL: define void @loop(
; PRIVATE-NOT: alloca
; PRIVATE: loop:
; PRIVATE-NOT: llvm.wasm.memtag
; PRIVATE: call void @parse.memtag.constants(ptr sret(%result) %out)
; PRIVATE-NOT: llvm.wasm.memtag
; PRIVATE: ret void
; PRIVATE-LABEL: define internal void @parse.memtag.constants(ptr sret(%result) %out)
; PRIVATE-NOT: load
; PRIVATE: store i32 10, ptr
; KEEP-LABEL: define void @loop(
; KEEP: call void @parse(ptr sret(%result) %out, ptr byval(%options)
; ASM-LABEL: loop:
; ASM-NOT: memtag.
; ASM: call parse.memtag.constants
define void @loop(ptr %out, i1 %again) nounwind sanitize_memtag {
entry:
  %src = alloca %options, align 8
  %dot = getelementptr inbounds i8, ptr %src, i32 8
  %base = getelementptr inbounds i8, ptr %src, i32 12
  br label %loop
loop:
  call void @llvm.lifetime.start.p0(ptr %src)
  store i64 5, ptr %src
  store i8 46, ptr %dot
  store i32 10, ptr %base
  ; publish source
  call void @parse(ptr sret(%result) %out, ptr byval(%options) %src)
  call void @llvm.lifetime.end.p0(ptr %src)
  br i1 %again, label %loop, label %done
done:
  ret void
}
