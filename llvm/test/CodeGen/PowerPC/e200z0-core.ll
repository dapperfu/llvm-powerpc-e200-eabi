; Purpose: Check the e200z0 and e200z0h code the core manual requires.
; Rationale: isel, msync, and a soft-float call are the instructions those capability cells name.
; Assumptions: Both processors share PPCE200Z0Model and the same feature set.
; Constraints: The checks look for the mnemonic. They do not pin a register allocation.
; Reference: e200_references/cores/E200Z0.pdf, section 3.4 and section 3.7.1
; Reference: Req: SRS263, plans/2026-12-10_e200z0-core.md
; Reference: Req: SRS264, plans/2026-12-10_e200z0-core.md
; RUN: llc -verify-machineinstrs -mtriple=powerpc-unknown-unknown-eabi -mcpu=e200z0 < %s | FileCheck %s
; RUN: llc -verify-machineinstrs -mtriple=powerpc-unknown-unknown-eabi -mcpu=e200z0h < %s | FileCheck %s

define i32 @pick(i32 %a, i32 %b) {
; CHECK-LABEL: pick:
; CHECK: isel
  %c = icmp eq i32 %a, 0
  %r = select i1 %c, i32 %b, i32 %a
  ret i32 %r
}

define void @barrier() {
; CHECK-LABEL: barrier:
; CHECK: msync
; CHECK-NOT: lwsync
  fence seq_cst
  ret void
}

define float @addf(float %a, float %b) {
; CHECK-LABEL: addf:
; CHECK: __addsf3
; CHECK-NOT: fadds
  %r = fadd float %a, %b
  ret float %r
}
