; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
;
; Copying, moving and setting of memory blocks is inline code for a small
; constant size, and otherwise a call to memcpy, memmove or memset of the
; runtime interface.
;
; Verifies: SRS066

target triple = "powerpc-unknown-eabi"

declare void @llvm.memcpy.p0.p0.i32(ptr, ptr, i32, i1)
declare void @llvm.memmove.p0.p0.i32(ptr, ptr, i32, i1)
declare void @llvm.memset.p0.i32(ptr, i8, i32, i1)

; CHECK-LABEL: cpy_small:
; CHECK-DAG:   se_lwz [[A:[0-9]+]], 4(4)
; CHECK-DAG:   se_stw [[A]], 4(3)
; CHECK-DAG:   se_lwz [[B:[0-9]+]], 0(4)
; CHECK-DAG:   se_stw [[B]], 0(3)
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define void @cpy_small(ptr %d, ptr %s) {
  call void @llvm.memcpy.p0.p0.i32(ptr align 4 %d, ptr align 4 %s, i32 8, i1 false)
  ret void
}

; CHECK-LABEL: set_small:
; CHECK-NOT:   {{e_bl|se_bl}}
; CHECK:       se_blr
define void @set_small(ptr %d) {
  call void @llvm.memset.p0.i32(ptr align 4 %d, i8 0, i32 8, i1 false)
  ret void
}

; CHECK-LABEL: cpy_var:
; CHECK:       e_bl memcpy
define void @cpy_var(ptr %d, ptr %s, i32 %n) {
  call void @llvm.memcpy.p0.p0.i32(ptr %d, ptr %s, i32 %n, i1 false)
  ret void
}

; CHECK-LABEL: mv_var:
; CHECK:       e_bl memmove
define void @mv_var(ptr %d, ptr %s, i32 %n) {
  call void @llvm.memmove.p0.p0.i32(ptr %d, ptr %s, i32 %n, i1 false)
  ret void
}

; CHECK-LABEL: set_var:
; CHECK:       e_bl memset
define void @set_var(ptr %d, i32 %n) {
  call void @llvm.memset.p0.i32(ptr %d, i8 0, i32 %n, i1 false)
  ret void
}
