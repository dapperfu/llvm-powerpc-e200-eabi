; S32R274 cores. Both are VLE. Single precision is scalar EFPU2 in the GPRs.
; Double precision is a library call. The computation core is e200z7260n3.
; The safety core is e200z4201n3. S32R372 selects the computation core.
;
; Reference:
;   reference/chips/S32R274/S32R274-Series-Reference-Manual-4.pdf
;   Document: S32R274 Reference Manual, Rev. 4, 05/2018
;   Table: Table 13-1 and Table 14-8

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z7260n3 %s -o - | FileCheck %s --check-prefix=BOTH
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4201n3 %s -o - | FileCheck %s --check-prefix=BOTH
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=s32r372 %s -o - | FileCheck %s --check-prefix=BOTH

target triple = "powerpc-unknown-eabi"

define i32 @add(i32 %a, i32 %b) {
; BOTH-LABEL: add:
; BOTH: se_blr
  %r = add i32 %a, %b
  ret i32 %r
}

define float @fadd(float %a, float %b) {
; BOTH-LABEL: fadd:
; BOTH: efsadd 3, 3, 4
  %r = fadd float %a, %b
  ret float %r
}

define double @dadd(double %a, double %b) {
; BOTH-LABEL: dadd:
; BOTH: bl __adddf3
  %r = fadd double %a, %b
  ret double %r
}
