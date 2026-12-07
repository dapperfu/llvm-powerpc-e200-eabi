; The name is accepted. A function is not emitted: reference/MPC5748G.md
; has not recorded an instruction list, so the compiler emits none.
; Verifies: SRS205
; Verifies: SRS206
; Verifies: STD081
; Verifies: STD083

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t420.o %S/mpc5748g-empty.ll
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t210.o %S/mpc5748g-empty.ll
; RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4204n3 -o %t.s %s 2>&1 | FileCheck %s
; RUN: not test -f %t.s
; RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.bad.o %s
; RUN: not test -f %t.bad.o
; CHECK: no instruction is recorded for this processor

target triple = "powerpc-unknown-eabi"

define void @f() {
  ret void
}
