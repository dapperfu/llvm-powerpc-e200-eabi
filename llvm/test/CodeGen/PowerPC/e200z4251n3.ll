; The e200z4251n3 of the MPC5744P (MPC5744P RM, Rev. 6, ch. 14 and 15): VLE
; only, so VLE code without -mattr=+vle; scalar single-precision EFPU2 in the
; 32-bit GPRs; no SPE vector registers.
; Section 14.2 says the fixed-length set is not directly supported, and
; both sections name EFPU2 single-precision in the GPRs. Section 15.1
; also names an LSP APU. The checks stay as written.
;
; Requirements:
;   MISSING - Derived device-specific requirement requires formal
;   allocation.
;
; References:
;   NXP Semiconductors:
;     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
;     Document: MPC5744P Reference Manual
;     Revision: Rev. 6
;     Date: 06/2016
;     Section: 14.2 and 15.1
;     Page: 355 and 365
;     PDF Page: 717 and 727
;     The base PowerISA 2.06 fixed-length 32-bit instruction set is
;     not directly supported. An EFPU2 APU supports single-precision
;     operations using the general-purpose registers.
;
; Applicability:
;   Chip: MPC5744P
;   Silicon: unavailable
;   Core: e200z4251n3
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
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 < %s | FileCheck %s
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj \
; RUN:   < %s | llvm-readelf -S - | FileCheck %s --check-prefix=ELF

; ELF: .text PROGBITS {{.*}} AXV

define i32 @add(i32 %a, i32 %b) {
; CHECK-LABEL: add:
; CHECK:       se_add 3, 4
; CHECK-NEXT:  se_blr
  %r = add i32 %a, %b
  ret i32 %r
}

define float @fadd(float %a, float %b) {
; CHECK-LABEL: fadd:
; CHECK:       efsadd 3, 3, 4
  %r = fadd float %a, %b
  ret float %r
}

; EFPU2 multiply-add (Table 15-6).
define float @fmuladd(float %a, float %b, float %c) {
; CHECK-LABEL: fmuladd:
; CHECK:       efsmadd 5, 3, 4
; CHECK-NEXT:  mr 3, 5
  %r = call float @llvm.fmuladd.f32(float %a, float %b, float %c)
  ret float %r
}

; No efd*: double precision is soft-float.
define double @dadd(double %a, double %b) {
; CHECK-LABEL: dadd:
; CHECK:       e_bl __adddf3
  %r = fadd double %a, %b
  ret double %r
}

; The 64-bit SPE vector types are not legal: a <2 x i32> is two words in two
; GPRs, with no ev* instructions (-mcpu=e200z4 uses evmergehi/evmergelo).
define <2 x i32> @vadd(<2 x i32> %a, <2 x i32> %b) {
; CHECK-LABEL: vadd:
; CHECK-NOT:   ev
; CHECK:       se_add 3, 5
; CHECK-NEXT:  se_add 4, 6
; CHECK-NEXT:  se_blr
  %r = add <2 x i32> %a, %b
  ret <2 x i32> %r
}

; Word loads and stores, not evldd/evstdd.
define void @vcopy(ptr %d, ptr %s) {
; CHECK-LABEL: vcopy:
; CHECK-NOT:   ev
; CHECK-COUNT-2: e_lwz
; CHECK-COUNT-2: e_stw
; CHECK-NOT:   ev
; CHECK:       se_blr
  %v = load <2 x float>, ptr %s
  store <2 x float> %v, ptr %d
  ret void
}

; The enhanced reservations (Table 15-5).
define i8 @cmpxchg8(ptr %p, i8 %old, i8 %new) {
; CHECK-LABEL: cmpxchg8:
; CHECK:       lbarx
; CHECK:       stbcx.
  %pair = cmpxchg ptr %p, i8 %old, i8 %new seq_cst seq_cst
  %r = extractvalue { i8, i1 } %pair, 0
  ret i8 %r
}

declare float @llvm.fmuladd.f32(float, float, float)
; Records the e200 behavior covered by e200z4251n3.
; [Req: SRS004]
; [Req: SRS006]
; [Req: SRS005]
; [Req: SRS001]
