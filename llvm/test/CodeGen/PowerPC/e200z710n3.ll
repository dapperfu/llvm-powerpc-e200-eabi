; Production MPC5777M rev 2.0 application core (MPC5777MRM Rev. 4.3 ch. 15).
; Section 15.1 names the e200z710n3. The page footer is Rev. 4,
; 04/2015. This page does not print rev 2.0 or Rev. 4.3.
; The checks stay as written.
;
; Requirements:
;   MISSING - Derived device-specific requirement requires formal
;   allocation.
;
; References:
;   NXP Semiconductors:
;     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
;     Document: MPC5777M Reference Manual
;     Revision: Rev. 4, as printed on this page
;     Date: 04/2015
;     Section: 15.1 Overview of the e200z710n3 core
;     Page: 551
;     PDF Page: 607
;     The e200z710n3 is a single-issue 32-bit Power ISA 2.06 VLE
;     compliant design with 32-bit general-purpose registers.
;
; Applicability:
;   Chip: MPC5777M
;   Silicon: unavailable
;   Core: e200z710n3
;   Restrictions: The checks stay as written.
;
; Errata:
;   UNAVAILABLE. No mask-set errata file was opened.
;
; Reference Assessment:
;   SINGLE_PARTIAL
;
; Verification:
;   The checks were not changed. This commit did not run a test.
;
; Functional Safety:
;   Objective: ASIL-D / SIL 4 tool qualification support.
;   Evidence: Device-to-core configuration traceability.
;   Review: AI-assisted reference check only. Independent human
;   review is outstanding.
; Records the e200 behavior covered by e200z710n3.
; [Req: SRS233]
; [Req: STD112]

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z710n3 < %s | FileCheck %s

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
