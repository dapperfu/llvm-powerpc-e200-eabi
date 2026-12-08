; The two spellings of the e200z760 produce the same code. The e200z759n3
; is a different processor (e200z760RM, Rev. 2, cover, PDF page 1).
; Verifies: SRS213
; Verifies: SRS218
; Verifies: STD091

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z760 %s -o %t760.s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z760n3 %s -o %t760n3.s
; RUN: diff %t760.s %t760n3.s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z446n3 %s -o %t4.s
; RUN: not diff %t760.s %t4.s
; RUN: FileCheck %s < %t760.s

; VLE return. The e200z4 family model still uses the Book E return.
; CHECK: se_blr

define i32 @add(i32 %a, i32 %b) {
  %r = add i32 %a, %b
  ret i32 %r
}
