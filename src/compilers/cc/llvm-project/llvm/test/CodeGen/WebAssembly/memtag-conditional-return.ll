; RUN: llc < %s -mtriple=wasm32 -mattr=+memtag,+atomics,+bulk-memory -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=32
; RUN: llc < %s -mtriple=wasm64 -mattr=+memtag,+atomics,+bulk-memory -wasm-memtag-private-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=PRIVATE -DW=64
; RUN: llc < %s -mtriple=wasm64 -mattr=+memtag,+atomics,+bulk-memory -stop-after=wasm-stack-tagging -o - | FileCheck %s --check-prefix=SHARED

declare void @llvm.lifetime.start.p0(ptr)
declare void @llvm.lifetime.end.p0(ptr)
declare void @observe(ptr)

; One edge publishes the pending pointer, the other publishes its activated
; pointer. Each edge must release the generation it holds.
; PRIVATE-LABEL: define void @optional_object(
; PRIVATE: [[PENDING:%[^ ]+]] = call ptr @llvm.wasm.memtag.reserve.i[[W]](i32 0, ptr %slot, i[[W]] 80)
; PRIVATE: bypass:
; PRIVATE-NEXT: call void @observe(ptr [[PENDING]])
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[PENDING]], i[[W]] 80)
; PRIVATE-NEXT: br label %exit
; PRIVATE: live:
; PRIVATE-NEXT: [[ACTIVE:%[^ ]+]] = call ptr @llvm.wasm.memtag.activate.i[[W]](i32 0, ptr [[PENDING]], i[[W]] 80)
; PRIVATE-NEXT: call void @observe(ptr [[ACTIVE]])
; PRIVATE: finish:
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[ACTIVE]], i[[W]] 80)
; PRIVATE-NEXT: br label %exit
; PRIVATE: exit:
; PRIVATE-NEXT: ret void
; SHARED-LABEL: define void @optional_object(
; SHARED: finish:
; SHARED: [[BASE:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i64
; SHARED-NEXT: {{.*}}call ptr @llvm.wasm.memtag.reserve.i64(i32 0, ptr [[BASE]], i64 80)
; SHARED: exit:
; SHARED: call ptr @llvm.wasm.memtag.release.i64
; SHARED-NEXT: ret void
define void @optional_object(i1 %use) nounwind sanitize_memtag {
entry:
  %slot = alloca [80 x i8], align 16
  br i1 %use, label %live, label %bypass
bypass:
  call void @observe(ptr %slot)
  br label %exit
live:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  br label %exit
exit:
  ret void
}

; The join can observe the new pending generation after the lifetime ends.
; PRIVATE-LABEL: define void @observable_join(
; PRIVATE: finish:
; PRIVATE: [[BASE:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i[[W]]
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.reserve.i[[W]](i32 0, ptr [[BASE]], i[[W]] 80)
; PRIVATE: exit:
; PRIVATE-NEXT: [[CURRENT:%[^ ]+]] = phi ptr
; PRIVATE-NEXT: call void @observe(ptr [[CURRENT]])
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr [[CURRENT]], i[[W]] 80)
define void @observable_join(i1 %use) nounwind sanitize_memtag {
entry:
  %slot = alloca [80 x i8], align 16
  br i1 %use, label %live, label %bypass
bypass:
  br label %exit
live:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  br label %exit
exit:
  call void @observe(ptr %slot)
  ret void
}

; Moving the bypass release ahead of a conditional branch could retire the
; slot on a path which still needs to activate it.
; PRIVATE-LABEL: define void @conditional_bypass(
; PRIVATE: finish:
; PRIVATE: [[BASE:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i[[W]]
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.reserve.i[[W]](i32 0, ptr [[BASE]], i[[W]] 80)
; PRIVATE: exit:
; PRIVATE: call ptr @llvm.wasm.memtag.release.i[[W]]
define void @conditional_bypass(i1 %use) nounwind sanitize_memtag {
entry:
  %slot = alloca [80 x i8], align 16
  br i1 %use, label %live, label %exit
live:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  br label %exit
exit:
  ret void
}

; Another physical slot will have its own release at the common return.
; PRIVATE-LABEL: define void @neighbor(
; PRIVATE: finish:
; PRIVATE: [[BASE:%[^ ]+]] = call ptr @llvm.wasm.memtag.release.i[[W]](i32 0, ptr {{.*}}, i[[W]] 80)
; PRIVATE-NEXT: {{.*}}call ptr @llvm.wasm.memtag.reserve.i[[W]](i32 0, ptr [[BASE]], i[[W]] 80)
define void @neighbor(i1 %use) nounwind sanitize_memtag {
entry:
  %slot = alloca [80 x i8], align 16
  %other = alloca i32, align 16
  call void @observe(ptr %other)
  br i1 %use, label %live, label %bypass
bypass:
  br label %exit
live:
  call void @llvm.lifetime.start.p0(ptr %slot)
  call void @observe(ptr %slot)
  br label %finish
finish:
  call void @llvm.lifetime.end.p0(ptr %slot)
  br label %exit
exit:
  ret void
}

; PRIVATE: !"wasm-feature-shared-mem", i32 45
