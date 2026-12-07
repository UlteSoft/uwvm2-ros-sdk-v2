; RUN: llc -mtriple=wasm32 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=FIELDS
; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=FIELDS
; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-machineinstrs %s -o - | FileCheck %s --check-prefix=ASM
; RUN: llc -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; use address/call void @unknown(ptr %r)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; use address/store volatile ptr %r, ptr @saved/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; use address/call void @save_result(ptr sret(%record) %r)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; modify record/store i64 0, ptr %r/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  %last = getelementptr inbounds i8, ptr %r, i32 16/  %last = getelementptr inbounds i8, ptr %r, i32 12/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; publish source/call void @unknown(ptr %record)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; publish source/call void @llvm.lifetime.end.p0(ptr %record)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed '/^  store i64 %b, ptr %last/d' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/sanitize_memtag//g' %s | llc -mtriple=wasm64 -mattr=-memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP

%record = type { i64, [8 x i8], i64 }
%result = type { i64 }
@saved = external global ptr
declare void @unknown(ptr) nounwind
declare void @save_result(ptr sret(%record)) nounwind
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)

define internal void @read(ptr sret(%result) %dst, ptr %r) nounwind sanitize_memtag {
  ; use address
  %last = getelementptr inbounds i8, ptr %r, i32 16
  %v = load i64, ptr %last, align 8
  store i64 %v, ptr %dst, align 8
  ret void
}

define internal void @forward(ptr sret(%result) %dst, ptr %r) nounwind sanitize_memtag {
  ; modify record
  %v = load i64, ptr %r, align 8
  store i64 %v, ptr %dst, align 8
  call void @read(ptr sret(%result) %dst, ptr %r)
  ret void
}

; FIELDS-LABEL: define void @produce(
; FIELDS-NOT: alloca
; FIELDS-NOT: llvm.wasm.memtag.
; FIELDS: call void @forward.memtag.fields(ptr sret(%result) %out, i64 %a, i64 %b)
; FIELDS-NOT: llvm.wasm.memtag.
; FIELDS: ret void
; FIELDS-LABEL: define internal void @read.memtag.fields(
; FIELDS-NOT: load
; FIELDS: store i64
; FIELDS-LABEL: define internal void @forward.memtag.fields(
; FIELDS-NOT: load
; FIELDS: store i64
; FIELDS: call void @read.memtag.fields(ptr sret(%result) %dst, i64
; KEEP-LABEL: define void @produce(
; KEEP: alloca
; KEEP: call void @forward(ptr sret(%result) %out, ptr
; ASM-LABEL: produce:
; ASM-NOT: memtag.
; ASM: call forward.memtag.fields
define void @produce(ptr %out, i64 %a, i64 %b, i1 %work) nounwind sanitize_memtag {
entry:
  %record = alloca %record, align 8
  call void @llvm.lifetime.start.p0(ptr %record)
  br i1 %work, label %construct, label %done
construct:
  store i64 %a, ptr %record, align 8
  %last = getelementptr inbounds i8, ptr %record, i32 16
  store i64 %b, ptr %last, align 8
  ; publish source
  call void @forward(ptr sret(%result) %out, ptr %record)
  br label %done
done:
  call void @llvm.lifetime.end.p0(ptr %record)
  ret void
}
