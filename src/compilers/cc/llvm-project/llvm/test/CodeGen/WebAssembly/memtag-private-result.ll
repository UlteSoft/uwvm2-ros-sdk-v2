; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=REG -DW=64
; RUN: sed 's/ptrtoint ptr %p to i64/ptrtoint ptr %p to i32/;s/and i64 %bits, 281474976710655/and i32 %bits, 65535/;s/icmp eq i64 %offset, 3/icmp eq i32 %offset, 3/' %s | llc -mtriple=wasm32 -mattr=+memtag -wasm-memtag-private-memory -verify-each -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=REG -DW=32
; RUN: llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -verify-machineinstrs %s -o - | FileCheck %s --check-prefix=ASM
; RUN: llc -mtriple=wasm64 -mattr=+memtag -stop-after=wasm-stack-tagging %s -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/sanitize_memtag//g' %s | llc -mtriple=wasm64 -mattr=-memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; caller inspection/call void @observe(ptr %r)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; raw bits/call void @observe_bits(i64 %bits)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; leaf inspection/store volatile ptr %out, ptr @saved/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; leaf inspection/call void @foreign(ptr sret(%record) %out)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed '/^  store ptr %value, ptr %out/d' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  store i64 0, ptr %err/  store volatile i64 0, ptr %err/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  ; early end/call void @llvm.lifetime.end.p0(ptr %r)/;s/^  call void @llvm.lifetime.end.p0(ptr %r) ; finish/  ; moved/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP
; RUN: sed 's/^  call void @write(ptr sret(%record) %r, ptr %value)/  call void @write(ptr sret(%record) %r, ptr %r)/' %s | llc -mtriple=wasm64 -mattr=+memtag -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=KEEP

%record = type { ptr, i32, [4 x i8] }
@saved = external global ptr
declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr) nounwind
declare void @observe_bits(i64) nounwind
declare void @foreign(ptr sret(%record)) nounwind

define linkonce_odr hidden void @leaf(ptr sret(%record) %out, ptr %value) nounwind sanitize_memtag {
  ; leaf inspection
  %err = getelementptr inbounds %record, ptr %out, i32 0, i32 1
  store i64 0, ptr %err, align 4
  store ptr %value, ptr %out, align 4
  ret void
}

define internal void @write(ptr sret(%record) %out, ptr %value) nounwind sanitize_memtag {
  call void @leaf(ptr sret(%record) %out, ptr %value)
  ret void
}

; REG-LABEL: define i1 @run(
; REG-NOT: alloca
; REG-NOT: llvm.wasm.memtag.
; REG: call i[[W]] @write.memtag.result(ptr %value)
; REG-NOT: llvm.wasm.memtag.
; REG: ret i1
; REG-LABEL: define internal {{i32|i64}} @leaf.memtag.result(ptr %value)
; REG: ptrtoint ptr %value
; REG: ret i[[W]]
; REG-LABEL: define internal {{i32|i64}} @write.memtag.result(ptr %value)
; REG: call i[[W]] @leaf.memtag.result(ptr %value)
; KEEP-LABEL: define i1 @run(
; KEEP: alloca
; KEEP: call void @write(ptr sret(%record)
; ASM-LABEL: run:
; ASM-NOT: memtag.
; ASM: call write.memtag.result
define i1 @run(ptr %value, i1 %again) nounwind sanitize_memtag {
entry:
  %r = alloca %record, align 8
  %ec = getelementptr inbounds %record, ptr %r, i32 0, i32 1
  br label %loop
loop:
  call void @llvm.lifetime.start.p0(ptr %r)
  ; caller inspection
  call void @write(ptr sret(%record) %r, ptr %value)
  ; early end
  %n = load i32, ptr %ec, align 4
  %good = icmp eq i32 %n, 0
  %p = load ptr, ptr %r, align 4
  %bits = ptrtoint ptr %p to i64
  ; raw bits
  %offset = and i64 %bits, 281474976710655
  %same = icmp eq i64 %offset, 3
  %ok = and i1 %same, %good
  call void @llvm.lifetime.end.p0(ptr %r) ; finish
  br i1 %again, label %loop, label %done
done:
  ret i1 %ok
}
