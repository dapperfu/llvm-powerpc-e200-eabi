; Purpose: Check that e200z760 lowers float, a fence, and a byte atomic from its core manual.
; Rationale: Classic floating-point registers are prohibited, section 3.5 implements msync and lbarx/stbcx., and double-precision embedded floating point is unimplemented.
; Assumptions: FeatureEFPU2 selects the single-precision GPR operations, and FeaturePartwordAtomic selects the byte reservation instructions.
; Constraints: The checks look for the mnemonic. They do not pin a register allocation.
; Reference: e200_references/cores/e200z760n3.pdf, section 1.1, section 3.5, and Table 5-15
; Reference: Req: SRS277, plans/2026-12-10_e200z760n3-core.md
; RUN: llc -verify-machineinstrs -mtriple=powerpc-unknown-unknown-eabi -mcpu=e200z760 < %s | FileCheck %s

define float @addf(float %a, float %b) {
; CHECK-LABEL: addf:
; CHECK: efsadd
; CHECK-NOT: fadds
; CHECK-NOT: fadd
  %r = fadd float %a, %b
  ret float %r
}

define void @barrier() {
; CHECK-LABEL: barrier:
; CHECK: msync
; CHECK-NOT: lwsync
  fence seq_cst
  ret void
}

define i8 @byte_atomic(ptr %p, i8 %v) {
; CHECK-LABEL: byte_atomic:
; CHECK: lbarx
; CHECK: stbcx.
  %r = atomicrmw add ptr %p, i8 %v monotonic
  ret i8 %r
}

define double @addd(double %a, double %b) {
; CHECK-LABEL: addd:
; CHECK-NOT: efdadd
; CHECK-NOT: fadd
  %r = fadd double %a, %b
  ret double %r
}
