; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -verify-machineinstrs < %s | FileCheck %s

; A 64-bit value occupies two 32-bit general-purpose registers, high word
; first (SRS012).
; CHECK-LABEL: pair:
; CHECK: addc 4, 4, 6
; CHECK-NEXT: adde 3, 3, 5
define i64 @pair(i64 %a, i64 %b) nounwind {
  %r = add i64 %a, %b
  ret i64 %r
}

; Clobbering nonvolatile condition register fields saves the condition
; register through a general-purpose register and restores only those fields;
; a call saves the link register (SRS013).
; CHECK-LABEL: cr_fields:
; CHECK: se_mflr 0
; CHECK: mfcr 12
; CHECK: mtcrf 40, 12
; CHECK: se_mtlr 0
declare void @ext()
define void @cr_fields() nounwind {
  call void asm sideeffect "", "~{cr2},~{cr4}"()
  call void @ext()
  ret void
}

; Under register pressure with floating-point values, no floating-point,
; vector or 64-bit general-purpose register is allocated, saved or restored
; (SRS015).
; CHECK-LABEL: pressure:
; CHECK-NOT: {{stfd|lfd|stvx|lvx|evstdd|evldd|evmergehi}}
; CHECK: se_blr
define float @pressure(float %a, float %b, double %c) nounwind {
  %d = fptrunc double %c to float
  call void asm sideeffect "", "~{r14},~{r15},~{r16},~{r17},~{r18},~{r19},~{r20},~{r21},~{r22},~{r23},~{r24},~{r25},~{r26},~{r27},~{r28},~{r29},~{r30},~{r31}"()
  %x = fadd float %a, %d
  %y = fmul float %x, %b
  ret float %y
}

; Records the e200 behavior covered by req-register-classes.
; [Req: SRS012]
; [Req: SRS013]
; [Req: SRS015]
