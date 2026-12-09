# Double Reference note: llvm/lib/Target/PowerPC/PPCVLEConversion.cpp

Inventory: 11 units (`unit-inventory.tsv` lines 4364-4374, phase 3, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written, not generated.

| # | Line at baseline | Unit |
|---|---|---|
| 1 | 91 | `INITIALIZE_PASS` |
| 2 | 94 | `createPPCVLEConversionPass` |
| 3 | 100 | `getVLEOpcodeSameOperands` |
| 4 | 177 | `isVLECRField` |
| 5 | 182 | `isVLECRBit` |
| 6 | 186 | `isSCI8` |
| 7 | 195 | `PPCVLEConversion::convertUpdateForm` |
| 8 | 257 | `PPCVLEConversion::convertLogicalImm` |
| 9 | 309 | `PPCVLEConversion::convertCompareImm` |
| 10 | 338 | `PPCVLEConversion::convert` (`Implements: SRS057`, `SRS073`) |
| 11 | 719 | `PPCVLEConversion::runOnMachineFunction` |

## Progress cursor

Last committed unit: none (note created before the first header commit).

## References opened

Links are pinned to e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9 (bytes identical to gitlink 4e22b1b1).

| Side | Document | Revision | PDF pages read | Content |
|---|---|---|---|---|
| NXP/Freescale | VLEPEM, `instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf` | Rev. 0, 07/2007 | 23-30, 33-37, 39, 45, 53, 59, 71, 74-76, 89, 92, 94, 114 | 2.2.1 compatibility; 2.3.1.1 CR0 setting; 2.3.2 BI32/BO32 (Table 2-5); 2.4-2.5.1; Table 3-1 non-VLE instructions; Table 3-2 D, D8, SCI8, LI20; e_add16i/e_add2is, e_bc, e_cmpi/e_cmp16i, e_cmpli/e_cmpl16i, e_lbz[u], e_li/e_lis, e_lmw, e_lwz[u], e_ori/e_or2i/e_or2is, e_rlw, e_rlwinm; A.16 SCI8 form |
| NXP/Freescale | VLEPIM, `instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf` | Rev. 1, date not on title page | 22-24, 32, 45, 48 | Table 2-4/2-5 VLE relocations and R_PPC_VLE_SDA21; A.4.2 Table A-5 BO32/BO16 (printed p. A-6, PDF 32); A.9.1 e_nop; Table A-23 |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 | 16, 18-21, 25-27, 40, 43 | Table 6 relocation fields; Table 8/9 VLE relocations and R_PPC_VLE_SDA21; Section 3 instruction set overview (CR0-CR3 for 32-bit forms, opcode 31 shared, e_/se_ naming); A.4 Table 13/14 branch and BO32/BO16; A.9.1 and Table 32 e_nop |

Lineage: VLEPIM Rev. 1 and UM0438 Rev 1 are the same text (same tables, same footnotes). They count as dual publication, not as independent verification. UM0438 Section 3 defers every instruction definition to "the VLE section of the EREF"; no STMicroelectronics PDF in the submodule defines SCI8, D8, e_add16i, e_or2i or the other per-instruction pages, so most units are at best DUAL_PARTIAL or SINGLE_NXP.

## Discrepancies

### DRD-PPCVLECONVERSION-CPP-001

- Source file: llvm/lib/Target/PowerPC/PPCVLEConversion.cpp
- Unit: `PPCVLEConversion::convert` (BC, BCn, BDNZ, BDZ cases)
- Affected behavior: BO32 value for branch-if-true and branch-if-false
- Exact processor applicability: every VLE processor (e200z0..z7 VLE models)
- Current implementation: BC emits BO32 = 1 (branch if true), BCn emits BO32 = 0 (branch if false), BDNZ 2, BDZ 3.
- Expected implementation: same as current. VLEPEM Rev. 0 Table 2-5 (PDF 27) and the body of UM0438 Table 14 (PDF 27) and VLEPIM Rev. 1 Table A-5 (PDF 32) give 00 = false, 01 = true, 10 = decrement and branch if not zero, 11 = decrement and branch if zero.
- Reference conflict: footnote 1 of UM0438 Table 14 (PDF 27) and the same footnote of VLEPIM Rev. 1 Table A-5 (printed p. A-6, PDF 32) say "BO32 or BO16 are 0 (branch if condition true) or 1 (branch if condition false)", which reverses its own table body and VLEPEM Table 2-5. Manual-vs-manual (footnote vs table), common lineage.
- NXP/Freescale reference: VLEPEM Rev. 0, 2.3.2 Table 2-5, printed p. 2-7, PDF p. 27; e_bc pseudocode, printed p. 3-13, PDF p. 45 (cond_ok uses CR bit equal to BO32[1]).
- STMicroelectronics reference: UM0438 Rev 1, A.4.2 Table 14 and footnote 1, PDF p. 27.
- Relevant errata: NOT_ASSESSED.
- Potential failure mode: a reader who follows the footnote would invert every conditional branch.
- Potential downstream impact: none in the code; the code follows the table bodies and the VLEPEM pseudocode.
- Existing verification coverage: not re-checked in this session.
- Proposed corrective action: none in code. Record as a reference erratum in the shared register.
- Resolution status: OPEN (reference only; no code change).

## Other reference observations (no code impact)

- VLEPEM Rev. 0 e_add2is pseudocode (printed p. 3-7, PDF p. 39) reads `GPR(RD)` while the text and encoding use rA.
- VLEPEM Rev. 0 e_cmpli page (printed p. 3-27, PDF p. 59) writes `if 'e_cmp16i'` where e_cmpl16i is meant.

## Verification gaps

- No test was run in this session (no ninja build by decision). Existing tests exercising this pass were not re-run.
- The source comment on `getVLEOpcodeSameOperands` cites Power ISA 2.07B Book III-E Table 134 for MFTB; that page was not opened in this session.

## Open questions

- None yet.

## Checker results

(filled in at the checkpoint)
