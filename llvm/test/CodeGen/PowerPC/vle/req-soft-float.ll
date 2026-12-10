; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -mattr=-hard-float < %s | FileCheck %s

; With hard float off (clang -msoft-float) no embedded floating-point
; instruction is emitted and every floating-point operation is a call.

; CHECK-LABEL: mul:
; CHECK-NOT: {{efs|efd|evf}}
; CHECK: e_bl __mulsf3
define float @mul(float %a, float %b) nounwind {
  %r = fmul float %a, %b
  ret float %r
}

; CHECK-LABEL: conv:
; CHECK-NOT: {{efs|efd|evf}}
; CHECK: e_bl __fixsfsi
define i32 @conv(float %a) nounwind {
  %r = fptosi float %a to i32
  ret i32 %r
}

; Records the e200 behavior covered by req-soft-float.
; [Req: SRS083]
