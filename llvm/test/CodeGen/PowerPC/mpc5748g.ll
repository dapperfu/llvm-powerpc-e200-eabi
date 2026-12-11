; e200z4204n3 generates VLE integer code and scalar single-precision
; embedded floating point. e200z210n3 generates VLE integer code and
; library calls for floating point. Double precision is a library call
; on both. An empty module still names the processor and emits nothing.
; [Req: SRS220]
; [Req: SRS221]
; [Req: STD098]
; [Req: STD099]

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t420.o %S/Inputs/mpc5748g-empty.ll
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t210.o %S/Inputs/mpc5748g-empty.ll
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4204n3 %s -o - | FileCheck %s --check-prefixes=Z420,BOTH
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210n3 %s -o - | FileCheck %s --check-prefixes=Z210,BOTH

target triple = "powerpc-unknown-eabi"

define i32 @add(i32 %a, i32 %b) {
; BOTH-LABEL: add:
; BOTH: se_blr
  %r = add i32 %a, %b
  ret i32 %r
}

define float @fadd(float %a, float %b) {
; Z420-LABEL: fadd:
; Z420: efsadd 3, 3, 4
; Z210-LABEL: fadd:
; Z210: bl __addsf3
  %r = fadd float %a, %b
  ret float %r
}

define double @dadd(double %a, double %b) {
; BOTH-LABEL: dadd:
; BOTH: bl __adddf3
  %r = fadd double %a, %b
  ret double %r
}
