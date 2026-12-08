; MPC5566RM Rev. 2 Table 1-1 is the e200z6 with VLE. e200z6vle is that
; compiler spelling, and mpc5566 selects it. EB689 Table 1 puts the eight
; multiply-adds on e200z6 parts that implement VLE. The Rev. 0 e200z6 model
; does not have them. Book E is the default, so the copy stays mr.

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6vle < %s | FileCheck %s --check-prefix=MADD
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=mpc5566 < %s | FileCheck %s --check-prefix=MADD
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6 < %s | FileCheck %s --check-prefix=NOMADD

define float @madd(float %a, float %b, float %c) {
; MADD-LABEL: madd:
; MADD:       # %bb.0:
; MADD-NEXT:    efsmadd 5, 3, 4
; MADD-NEXT:    mr 3, 5
; MADD-NEXT:    blr
;
; NOMADD-LABEL: madd:
; NOMADD:       # %bb.0:
; NOMADD-NEXT:    efsmul 3, 3, 4
; NOMADD-NEXT:    efsadd 3, 3, 5
; NOMADD-NEXT:    blr
  %m = fmul contract float %a, %b
  %r = fadd contract float %m, %c
  ret float %r
}
