; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4256n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=spc58nh92 < %s | FileCheck %s

define float @addf(float %a, float %b) {
; CHECK-LABEL: addf:
; CHECK: efsadd
  %r = fadd float %a, %b
  ret float %r
}

define i32 @addi(i32 %a, i32 %b) {
; CHECK-LABEL: addi:
; CHECK: se_add
  %r = add i32 %a, %b
  ret i32 %r
}
