; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -O2 \
; RUN:   -filetype=obj < %s | llvm-objdump -d --mattr=+vle - | FileCheck %s

; The same two functions as clang/test/CodeGen/PowerPC/ppc-vle-stwu.c, through
; llc, so the backend test fails if the conversion pass is not scheduled.
; e_stwu 1, -16(1) is 18 21 06 f0. Book E stwu r1 is the halfword 94 21.

declare void @other()
declare void @use(ptr)

define i32 @call_frame() {
; CHECK-LABEL: <call_frame>:
; CHECK: 18 21 06 f0
; CHECK-NOT: 94 21
  call void @other()
  ret i32 1
}

define void @wide_frame() {
; CHECK-LABEL: <wide_frame>:
; CHECK: stwux
; CHECK-NOT: 94 21
  %buf = alloca [256 x i8], align 1
  call void @use(ptr %buf)
  ret void
}

; Records the e200 behavior covered by prologue-stwu.
; [Req: SRS093]
