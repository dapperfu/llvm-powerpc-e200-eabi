; MPC5566RM Rev. 2 Table 1-1 is the e200z6 with VLE. e200z6vle is that
; compiler spelling, and mpc5566 selects it.
; Table 1-1 prints e200z6 and VLE Y for the MPC5566 column.
; It does not print the spelling e200z6vle. The checks stay
; as written.
;
; Requirements:
;   MISSING - Derived device-specific requirement requires formal
;   allocation.
;
; References:
;   Freescale Semiconductor:
;     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
;     Document: MPC5566 Microcontroller Reference Manual
;     Revision: Rev. 2
;     Date: not printed on this page
;     Section: 1.4 Table 1-1, MPC5554 and MPC5566 Comparison
;     Page: 1-11
;     PDF Page: 68
;     The MPC5566 column is PowerPC core e200z6 and Variable
;     Length Encoding (VLE) Y.
;
; Applicability:
;   Chip: MPC5566
;   Silicon: unavailable
;   Core: e200z6 with VLE. The check expects e200z6vle.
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
; EB689 Table 1 puts the eight
; multiply-adds on e200z6 parts that implement VLE.
; Table 1 marks additional SPE instructions for the VLE
; e200z6 parts. Table 2 on the same page lists eight opcodes.
; The sentence stays as written.
;
; Requirements:
;   MISSING - Derived device-specific requirement requires formal
;   allocation.
;
; References:
;   Freescale Semiconductor:
;     instructions/Additional SPE Instructions for Devices that
;     Support VLE [EB689].pdf
;     Document: EB689, Additional SPE Instructions for Devices
;     that Support VLE
;     Revision: Rev. 0
;     Date: 2/2008
;     Section: 2 Devices Affected by New Instructions, Table 1
;     and Table 2
;     Page: 2
;     PDF Page: 2
;     Table 1 lists MPC5566 as e200z6, VLE Yes, additional SPE
;     instructions Yes. Table 2 lists eight opcodes.
;
; Applicability:
;   Chip: MPC5566 and the other e200z6 rows in Table 1
;   Silicon: unavailable
;   Core: e200z6 with VLE
;   Restrictions: The sentence stays as written.
;
; Errata:
;   UNAVAILABLE. No mask-set errata file was opened.
;
; Reference Assessment:
;   SINGLE_PARTIAL
;
; Verification:
;   The sentence was not changed. This commit did not run a test.
;
; Functional Safety:
;   Objective: ASIL-D / SIL 4 tool qualification support.
;   Evidence: Device-to-core configuration traceability.
;   Review: AI-assisted reference check only. Independent human
;   review is outstanding.
; The Rev. 0 e200z6 model
; does not have them. Book E is the default, so the copy stays mr.

; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6vle < %s | FileCheck %s --check-prefix=MADD
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=mpc5566 < %s | FileCheck %s --check-prefix=MADD
; RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z6 < %s | FileCheck %s --check-prefix=NOMADD

define float @madd(float %a, float %b, float %c) {
; MADD-LABEL: madd:
; MADD:       # %bb.0:
; MADD-NEXT:    efsmadd 5, 3, 4
; MADD-NEXT:    mr 3, 5
; MADD-NEXT:    blr
;
; NOMADD-LABEL: madd:
; NOMADD:       # %bb.0:
; NOMADD-NEXT:    efsmul 3, 3, 4
; NOMADD-NEXT:    efsadd 3, 3, 5
; NOMADD-NEXT:    blr
  %m = fmul contract float %a, %b
  %r = fadd contract float %m, %c
  ret float %r
}
