# Double Reference note: llvm/lib/Target/PowerPC/PPCVLEBaseSelect.cpp

Inventory: 30 units (`unit-inventory.tsv` lines 4334-4363, phase 3, discovery `PROVISIONAL_TEXT_SCAN`), from `INITIALIZE_PASS_BEGIN` (line 202) to `runOnMachineFunction` (line 833). One unit, one commit, top to bottom.

## Progress cursor

Last committed unit: none (note created before the first header commit). Next: unit 1, `INITIALIZE_PASS_BEGIN`.

## References opened

All pages were extracted with `pdftotext -layout -f N -l N` and read before they were cited. Links are pinned to e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9.

| Side | Document | PDF page | Printed page | Content |
|---|---|---|---|---|
| NXP/Freescale | VLEPEM Rev. 0, 07/2007 | 21 | 2-1 | 2.1.1 Table 2-1: D-form and SD4-form EA |
| NXP/Freescale | VLEPEM | 23 | 2-3 | 2.2.1: 16-bit forms address GPR0-7, GPR24-31 |
| NXP/Freescale | VLEPEM | 37 | 3-5 | 3.2 Table 3-2: SD4 scaling, LI20 |
| NXP/Freescale | VLEPEM | 39 | 3-7 | e_add16i (no rA = 0 case) |
| NXP/Freescale | VLEPEM | 51 | 3-19 | se_bseti |
| NXP/Freescale | VLEPEM | 73 | 3-41 | se_lhz EA |
| NXP/Freescale | VLEPEM | 74 | 3-42 | e_li, e_lis, se_li |
| NXP/Freescale | VLEPEM | 76 | 3-44 | e_lwz, se_lwz EA |
| NXP/Freescale | VLEPEM | 89 | 3-57 | e_or2i |
| NXP/Freescale | VLEPEM | 110 | A-2 | Table A-1: RX/RY/RZ = GPR0-7, GPR24-31 |
| NXP/Freescale | VLEPEM | 134 | B-20 | Table B-2: SD4 forms se_lbz, se_lhz, se_lwz; no se_lha |
| NXP/Freescale | EREF 2.0 Rev. 0, 09/2011 | 329, 331, 533 | 5-15, 5-17, 5-219 | addi, addis, ori |
| NXP/Freescale | E500ABIUG/D Rev. 1.0, 3/2003 | 29 | not in extracted text | 2.2.1 Table 2-4: r14-r31 nonvolatile (e500 ABI, not e200) |
| STMicroelectronics | RM0004 DocID13694 Rev 2, May 2015 | 355 | 355 | addi/addis, e_add16i |
| STMicroelectronics | RM0004 | 371-372 | 371-372 | se_bseti |
| STMicroelectronics | RM0004 | 599 | 599 | e_lbz, se_lbz |
| STMicroelectronics | RM0004 | 605 | 605 | e_li, e_lis, se_lhz |
| STMicroelectronics | RM0004 | 610 | 610 | e_lwz, se_lwz |
| STMicroelectronics | RM0004 | 628-629 | 628-629 | ori/oris, e_or2i |
| STMicroelectronics | RM0004 | 699 | 699 | 11.1 Table 218: D-mode and SD4-mode EA |
| STMicroelectronics | RM0004 | 701 | 701 | 12.1: 16-bit forms address GPR0-7, GPR24-31 |

Also opened, not cited in headers: UM0434 (ST e200z3) PDF 109 (5.5 VLE overview), 151-156 (Table 112), 222 (Table 158); UM0438 contents pages 3-5 (no SD4 or se_ load definitions); PPCEABI (no register volatility table, text search).

RM0004 printed page numbers equal PDF page numbers for the pages above (footer `NNN/1025`).

## Discrepancies

### DRD-PPCVLEBASESELECT-CPP-001

- Source file: llvm/lib/Target/PowerPC/PPCVLEBaseSelect.cpp (no code discrepancy; manual vs manual)
- Unit: none; affects which ST manual can be cited for VLE instruction lengths
- Affected behavior: VLE instruction length labels
- Exact processor applicability: e200z3 (UM0434)
- Current implementation: N/A
- Expected implementation: N/A
- NXP/Freescale reference: VLEPEM Table B-2 (PDF 134, B-20) lists se_lbz/se_lhz/se_lwz as SD4 (16-bit) forms.
- STMicroelectronics reference: UM0434 Rev 2, Table 112 "Full instruction listing", PDF 151 (printed 152) labels e_add16i, e_addi and other e_ instructions "VLE (16-bit opcodes)"; PDF 156 (printed 157) labels se_lbz, se_lhz, se_lwz and other se_ instructions "VLE (32-bit opcodes)". The labels are swapped relative to VLEPEM and to RM0004 12.1 (PDF 701), and to UM0434's own 5.5 (PDF 109), which says VLE encodings are 16 or 32 bits.
- Relevant errata: not assessed
- Potential failure mode: a reader taking UM0434 Table 112 as the length source would mark se_ forms as 32-bit.
- Potential downstream impact: documentation only; this file cites RM0004, not UM0434, for VLE forms.
- Existing verification coverage: N/A
- Proposed corrective action: cite RM0004 or VLEPEM for VLE lengths; record against UM0434.
- Resolution status: OPEN (recorded only).

### DRD-PPCVLEBASESELECT-CPP-002

- Source file: llvm/lib/Target/PowerPC/PPCVLEBaseSelect.cpp (manual vs manual, no code impact)
- Unit: accessScale, fitsSD4 (SD4 definition)
- Affected behavior: width SD4 is zero-extended to before scaling
- Exact processor applicability: all VLE cores
- Current implementation: fitsSD4 works in 32-bit address arithmetic; unaffected.
- Expected implementation: N/A
- NXP/Freescale reference: VLEPEM Table 3-2 (PDF 37, 3-5) says SD4 is zero-extended to 32 bits; VLEPEM Table A-1 (PDF 110, A-2) says zero-extended to 64 bits.
- STMicroelectronics reference: RM0004 Table 218 (PDF 699) says zero-extended, without a width.
- Relevant errata: not assessed
- Potential failure mode: none for 32-bit EAs; the EA is truncated to bits 32-63 in every page.
- Potential downstream impact: none
- Existing verification coverage: N/A
- Proposed corrective action: none in code.
- Resolution status: OPEN (informational).

## Verification gaps

- No llvm-lit run (no ninja build by decision). Tests that cover the pass: `llvm/test/CodeGen/PowerPC/vle/vle-base-select.mir` and `llvm/test/CodeGen/PowerPC/vle/base-select.ll` (both `Verifies: SRS097`), and `llvm/test/CodeGen/PowerPC/O3-pipeline.ll` (pass position).
- Store pages se_stb, se_sth, se_stw were not opened; the store scale is taken from the generic SD4 definitions (VLEPEM Table 3-2, RM0004 Table 218).
- No ST document in e200_references defines a calling convention; the callee-saved cost (`CallCost`, `mayCrossCall`) traces only to the Freescale e500 ABI.
- Errata not assessed for any unit.

## Open questions

- The inventory has 30 function units. It does not list the file-scope declarations `EnableVLEBaseSelect`, `MaxGroupSize`, `AccessSaving`, `InstrCost`, `CallCost`, the structs `BaseValue`, `Base`, `Access`, `BasePlan`, the class `PPCVLEBaseSelect` (which carries `Implements: SRS097`), `PPCVLEBaseSelect::ID`, or the one-line function `distance` (line 243). They were not given headers here. The full checker's C++ scan may count some of them.
- `hoistConstantBase` carries `Implements: SRS059` (Constant materialisation: shortest sequence for a 32-bit constant). The function moves an existing constant computation; it does not choose the sequence. Whether SRS059 is the right link, or SRS097, is for the requirements owner. Not changed.

## Checker results

(filled in at the checkpoint)
