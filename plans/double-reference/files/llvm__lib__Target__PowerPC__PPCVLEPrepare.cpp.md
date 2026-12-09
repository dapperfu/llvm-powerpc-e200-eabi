# Double Reference note: llvm/lib/Target/PowerPC/PPCVLEPrepare.cpp

Inventory: 10 units (`unit-inventory.tsv` lines 4375-4384, phase 3, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written, not generated.

## Progress cursor

Last committed unit: rewriteCompare (unit 5 of 10, commit 2befc29788d1). Next: rewriteWithRegister.

Commits so far: a88036df2367 INITIALIZE_PASS (N/A), 1bda38bf4c9a isSCI8 (SINGLE_NXP), b3db0e33a6e0 needsWideImm (SINGLE_NXP), e8c0f2816701 loadImm (IMPLEMENTATION_DERIVED), 2befc29788d1 rewriteCompare (DUAL_PARTIAL).

Order: INITIALIZE_PASS, isSCI8, needsWideImm, loadImm, rewriteCompare, rewriteWithRegister, rewriteTied, rewriteLoadImm20, rewrite, runOnMachineFunction.

## Requirements found in `reqs/`

- `reqs/trace/file_register.tsv` line 142 allocates SRS059 (Constant materialisation) to this file. `rewriteLoadImm20` already carries `Implements: SRS059`.
- No other UID is allocated to this file. SRS057 (integer arithmetic and logic), SRS062 (comparison and selection) and SRS073 (only available instructions are emitted) are the closest existing requirements for the other rewrites. They are not linked here, because the file register does not allocate them to this file. Recorded as `MISSING` in the headers.

## References opened

Pinned link base: `https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/`. The three PDFs below have the same blob hashes at that commit and at the gitlink HEAD of the submodule (checked with `git -C e200_references rev-parse`).

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | VLEPEM, `instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf` | Rev. 0, 07/2007 (title page read) | 28-29 | 2-8, 2-9 | 2.4.4 integer arithmetic (addc, subfc kept in VLE; e_addic, e_subfic set CA), 2.4.5 trap (only tw kept) |
| NXP/Freescale | VLEPEM | same | 33-36 | 3-1 to 3-4 | 3.1, Table 3-1 Non-VLE instructions VLE keeps; no twi, addic, subfic, cmpi, mulli, ori, oris, addis, andi., andis. |
| NXP/Freescale | VLEPEM | same | 36-37 | 3-4, 3-5 | 3.2, Table 3-2: SCI8 (F, SCL, UI8), LI20, SI, UI |
| NXP/Freescale | VLEPEM | same | 39 | 3-7 | e_add2is rA,SI: GPR(rA) + (SI ‖ 16 zeros) |
| NXP/Freescale | VLEPEM | same | 41 | 3-9 | e_addic[.] SCI8 only |
| NXP/Freescale | VLEPEM | same | 42 | 3-10 | e_and2i. / e_and2is. rD,UI (zero-extended / shifted) |
| NXP/Freescale | VLEPEM | same | 53 | 3-21 | e_cmp16i rA,SI sets CR0 only; e_cmpi crD32,rA,SCI8 sets CR0-CR3 |
| NXP/Freescale | VLEPEM | same | 59 | 3-27 | e_cmpl16i rA,UI sets CR0 only; e_cmpli crD32,rA,SCI8 |
| NXP/Freescale | VLEPEM | same | 74 | 3-42 | e_li rD,LI20 (EXTS(LI20)); e_lis; se_li UI7 |
| NXP/Freescale | VLEPEM | same | 85 | 3-53 | e_mulli SCI8; e_mull2i rA,SI |
| NXP/Freescale | VLEPEM | same | 89 | 3-57 | e_ori SCI8; e_or2i / e_or2is rD,UI |
| NXP/Freescale | VLEPEM | same | 105 | 3-73 | e_subfic[.] SCI8 only |
| STMicroelectronics | UM0434, `cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` | Rev 2, Nov 2013 (title page read) | 93 | 94 | Table 78 MAS2[VLE]: page decoded as VLE or as PowerPC |
| STMicroelectronics | UM0434 | same | 141 | 142 | Table 112 introduction: lists all supported instructions, including VLE |
| STMicroelectronics | UM0434 | same | 151-153 | 152-154 | Table 112 rows: e_add2is, e_addic[.], e_and2i., e_and2is., e_cmp16i, e_cmpi, e_cmpl16i, e_cmpli, e_li, e_lis, e_mull2i, e_mulli, e_or2i, e_or2is, e_subfic[.] |
| STMicroelectronics | UM0434 | same | 222 | 223 | 8.7 Table 158: e_li, e_lis, se_li; "The UISA defines li as a simplified mnemonic for addi" |
| STMicroelectronics | UM0434 | same | 225 | 226 | 8.7 Table 158: subfic, e_subfic[.]; tw and twi with no VLE mnemonic |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 (title page read) | 16 | 16 | Table 6: split20, the 20-bit field of e_li |
| STMicroelectronics | UM0438 | same | 36-37 | 36-37 | A.6, Table 27: e_cmpwi cr0 = e_cmp16i, e_cmpwi crD = e_cmpi; e_cmplwi likewise |
| STMicroelectronics | UM0438 | same | 38 | 38 | A.7, Table 29: trap simplified mnemonics exist only for tw (register form) |

UM0434 printed page numbers are one higher than the PDF page from about PDF 60 on (PDF 1 is printed 1/391; PDF 93 is printed 94/391). Each printed page above is taken from the page footer.

No ST document in `e200_references/` defines the SCI8 immediate format or the 16-bit immediate range of e_cmp16i/e_add2is etc. (`grep SCI8` over UM0434 and UM0438 text: no hits). The ST side therefore confirms that the instructions exist and how compares map to CR0, but not the immediate ranges.

Lineage: UM0438 Rev 1 is the ST edition of the Freescale VLE PIM (`[VLEPIM].pdf` is in the manifest). VLEPEM and UM0438 are not independent sources.

## Discrepancies

### DRD-PPCVLEPREPARE-CPP-001

- Source file: llvm/lib/Target/PowerPC/PPCVLEPrepare.cpp
- Unit: rewriteTied, rewriteWithRegister, rewriteCompare (references only)
- Affected behavior: none in code. Manual vs manual: instruction length labels.
- Exact processor applicability: e200z3 (UM0434)
- Current implementation: treats e_cmp16i, e_add2is, e_mull2i, e_or2i, e_or2is, e_and2i., e_and2is., e_addic, e_subfic, e_li as 32-bit instructions.
- Expected implementation: VLEPEM Rev. 0 instruction pages (PDF 39, 41, 42, 53, 59, 74, 85, 89, 105) show these as 32-bit words (bits 0-31). UM0434 Rev 2 Table 112 (PDF 151-153, printed 152-154) labels them "VLE (16-bit opcodes)", and labels se_ instructions "VLE (32-bit opcodes)" (PDF 156, printed 157). The ST labels appear swapped.
- NXP/Freescale reference: VLEPEM Rev. 0, PDF 53, p. 3-21 (e_cmp16i encoding, bits 0-31)
- STMicroelectronics reference: UM0434 Rev 2, Table 112, PDF 152, p. 153
- Relevant errata: none found in the authorized set; not assessed.
- Potential failure mode: a reader taking the UM0434 label at face value would assume a 16-bit encoding.
- Potential downstream impact: documentation only; the code follows VLEPEM.
- Existing verification coverage: `llvm/test/MC/PowerPC/vle*` encoding tests (not run here).
- Proposed corrective action: none in code. Report to the reference owner.
- Resolution status: OPEN (recorded only).

### DRD-PPCVLEPREPARE-CPP-002

- Source file: llvm/lib/Target/PowerPC/PPCVLEPrepare.cpp
- Unit: rewriteTied (e_add2is), rewriteCompare (e_cmpl16i)
- Affected behavior: none in code. Manual-internal pseudocode typos.
- Exact processor applicability: all VLE cores
- Current implementation: e_add2is reads and writes rA (tied operand); e_cmpl16i writes CR0.
- Expected implementation: matches VLEPEM text. VLEPEM PDF 39 (3-7) e_add2is pseudocode reads `GPR(RD)` while the syntax and the sentence below it name rA. VLEPEM PDF 59 (3-27) e_cmpl16i pseudocode says `if 'e_cmp16i' then CR32:35` inside the e_cmpl16i description. The prose on both pages agrees with the code.
- NXP/Freescale reference: VLEPEM Rev. 0, PDF 39 p. 3-7; PDF 59 p. 3-27
- STMicroelectronics reference: N/A (no ST pseudocode for these instructions in the authorized set)
- Relevant errata: not assessed
- Potential failure mode: a reader following the pseudocode literally would think e_add2is has a separate rD.
- Potential downstream impact: documentation only
- Existing verification coverage: `llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir` (not run here)
- Proposed corrective action: none in code.
- Resolution status: OPEN (recorded only).

No code-vs-manual discrepancy was found in this file.

## Units not in the inventory

- `class PPCVLEPrepare` (lines 57-87) and `createPPCVLEPreparePass` (line 96) are not inventory rows. They were not given headers; a later inventory pass should decide whether they are units.

## Verification gaps

- No build (no ninja by decision). `llvm/test/CodeGen/PowerPC/vle/vle-prepare.mir` covers compares, register forms, tied forms and load_imm20 (`Verifies: SRS059`); whether it was run is recorded under Checker results.
- No test checks the `ppc-vle-li20` option off.
- Errata: NOT_ASSESSED for every unit (errata pass outstanding).

## Open questions

- Should SRS057/SRS062/SRS073 be allocated to this file in `reqs/trace/file_register.tsv`, or should a new SRS cover "rewrite Book E instructions that VLE lacks before register allocation"?

## Checker results

(filled in at the checkpoint)
