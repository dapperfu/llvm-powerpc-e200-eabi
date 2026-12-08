; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z0 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z0h < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=mpc5607b < %s | FileCheck %s

define float @addf(float %a, float %b) {
; CHECK-LABEL: addf:
; CHECK: bl __addsf3
  %r = fadd float %a, %b
  ret float %r
}

define i32 @addi(i32 %a, i32 %b) {
; CHECK-LABEL: addi:
; CHECK: se_add
  %r = add i32 %a, %b
  ret i32 %r
}
