; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -verify-machineinstrs < %s | FileCheck %s

; i32 and, with EFPU2, f32 are register values; narrower integers are widened
; to 32 bits; f64 operations become runtime library calls.

; CHECK-LABEL: i16_add:
; CHECK: se_add 3, 4
; CHECK-NEXT: se_extsh 3
define signext i16 @i16_add(i16 signext %a, i16 signext %b) nounwind {
  %r = add i16 %a, %b
  ret i16 %r
}

; CHECK-LABEL: i8_add:
; CHECK: se_add 3, 4
; CHECK-NEXT: se_extzb 3
define zeroext i8 @i8_add(i8 zeroext %a, i8 zeroext %b) nounwind {
  %r = add i8 %a, %b
  ret i8 %r
}

; CHECK-LABEL: f32_add:
; CHECK: efsadd 3, 3, 4
; CHECK-NEXT: se_blr
define float @f32_add(float %a, float %b) nounwind {
  %r = fadd float %a, %b
  ret float %r
}

; CHECK-LABEL: f64_add:
; CHECK-NOT: efd
; CHECK: e_bl __adddf3
define double @f64_add(double %a, double %b) nounwind {
  %r = fadd double %a, %b
  ret double %r
}

; Records the e200 behavior covered by req-legal-types.
; [Req: SRS056]
