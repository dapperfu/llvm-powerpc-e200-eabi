; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z425n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z710n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z0 < %s | FileCheck %s
;
; Generated code does not change the rounding mode or the exception enable
; bits of SPEFSCR (SPR 512): no floating-point operation, conversion,
; comparison or constrained (strict) operation writes it, on cores with and
; without the embedded floating-point unit.
;
; Verifies: SRS085

target triple = "powerpc-unknown-eabi"

; CHECK-NOT: mtspefscr
; CHECK-NOT: mtspr 512,
; CHECK-NOT: mtspr8 512,
; CHECK-LABEL: ops:
; CHECK-NOT: mtspefscr
; CHECK-NOT: mtspr 512,
; CHECK-LABEL: strict:
; CHECK-NOT: mtspefscr
; CHECK-NOT: mtspr 512,

declare float @llvm.experimental.constrained.fadd.f32(float, float, metadata, metadata)
declare i32 @llvm.experimental.constrained.fptosi.i32.f32(float, metadata)
declare double @llvm.experimental.constrained.fmul.f64(double, double, metadata, metadata)

define float @ops(float %a, float %b, double %c, double %d, ptr %p) {
  %s = fadd float %a, %b
  %m = fmul float %s, %b
  %q = fdiv float %m, %a
  %cmp = fcmp olt float %q, %a
  %sel = select i1 %cmp, float %q, float %a
  %i = fptosi float %sel to i32
  store i32 %i, ptr %p
  %dd = fadd double %c, %d
  %df = fptrunc double %dd to float
  %sum = fadd float %sel, %df
  %u = uitofp i32 %i to float
  %r = fsub float %sum, %u
  ret float %r
}

define float @strict(float %a, float %b, double %c, ptr %p) strictfp {
  %s = call float @llvm.experimental.constrained.fadd.f32(float %a, float %b, metadata !"round.dynamic", metadata !"fpexcept.strict") strictfp
  %i = call i32 @llvm.experimental.constrained.fptosi.i32.f32(float %s, metadata !"fpexcept.strict") strictfp
  store i32 %i, ptr %p
  %d = call double @llvm.experimental.constrained.fmul.f64(double %c, double %c, metadata !"round.dynamic", metadata !"fpexcept.strict") strictfp
  %t = fptrunc double %d to float
  %r = fadd float %s, %t
  ret float %r
}
