# Double Reference note: llvm/lib/Target/PowerPC/PPCTargetParserDef.td

Inventory: 26 units (`unit-inventory.tsv` lines 2576-2601, phase 2, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written TableGen. It is the `LLVM_TARGET_DEFINITIONS` input for `PPCGenTargetFeatures.inc` (`-gen-target-features`, `llvm/include/llvm/TargetParser/CMakeLists.txt` line 10). It includes `PPCFeatures.td` and `PPCProcessors.td` and defines empty `ProcessorItineraries` and `SchedMachineModel` records so that every model name `PPCProcessors.td` references resolves. The comment at lines 13-15 says the TargetParser tables do not use them.

## Progress cursor

Last committed unit: 10 of 26, `PPCA2Model`, commit a114a0f83571. Next unit: `PPCE200Z0Model`.

## References opened

Pages read with `pdftotext -layout` (whole document, page split on form feed) in the session scratchpad. Links pin e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9; `git diff --stat 4e22b1b1 7855265b -- '*.pdf'` in the submodule printed nothing (no PDF differs from the gitlink).

| Side | Document | PDF page | Printed page | Content used |
|---|---|---|---|---|
| NXP/Freescale | EREF 2.0, EREF_RM Rev. 0, 09/2011 | 212 | 4-4 | 4.2: instruction groupings do not indicate the execution unit; scheduling information is in the core RM instruction timing chapter |
| NXP/Freescale | EREF 2.0 | 29 | xxix | About This Book: core RMs hold micro-architectural detail such as instruction timing |
| STMicroelectronics | RM0004, DocID13694 Rev 2, May 2015 | 135 | 135 | 4.2 Note: same statement; scheduling information is in the execution chapter for the implementation |
| STMicroelectronics | RM0004 | 25 | 25 | 1.1 About this book: Book E, EIS and implementation layers |
| NXP/Freescale | e200z0CORERM Rev. 0 | 63 | 4-1 | Chapter 4: single instruction issued each cycle |
| NXP/Freescale | MPC5744PRM (manifest Rev. 6.1, 10/2017; page footer Rev. 6, 06/2016) | 733 | 371 | 15.3 Dual-issue operation, Table 15-2 |
| NXP/Freescale | AN4802 Rev. 0, 10/2013 | 3, 4 | 3, 4 | Table 3: e200z210n3 Single; e200z4201n3, e200z4204n3 Dual; e200z710n3 Single; e200z7260n3 Dual, 32x64, SPE2; no e200z4256 row |
| NXP/Freescale | MPC5644ARM Rev. 6 | 131 | 131 | Chapter 7: e200z448n3, dual issue, 64-bit GPRs |
| NXP/Freescale | e200z6RM Rev. 0 | 229 | 7-1 | Chapter 7 Instruction Pipeline and Execution Timing |
| NXP/Freescale | MPC5777MRM (manifest Rev. 4.3, 01/2017; page footer Rev. 4, 04/2015) | 607 | 551 | 15.1: e200z710n3 single-issue, VLE, EFPU2 |
| NXP/Freescale | e200z760RM Rev. 2, 06/2012 | 134 | 4-1 | Chapter 4 Instruction Pipeline and Execution Timing |
| STMicroelectronics | RM0017 DocID14629 Rev 9, July 2015 | 260 | 260 | 15.1-15.2: e200z0h single-issue, VLE only, 4-stage pipeline |
| STMicroelectronics | RM0391 Rev 5, July 2020 | 456 | 456 | Chapter 14: e200z420n3, e200z419, e200z425n3 (not e200z4251n3) |
| STMicroelectronics | RM0400 Rev 5, February 2019 | 209 | 209 | 12.1: e200z215An3 single-issue (not e200z210n3) |
| STMicroelectronics | RM0407 Rev 7, April 2021 | 332 | 332 | 14.1: e200z420n3 dual-issue (not e200z4201n3 or e200z4204n3) |
| STMicroelectronics | RM0452 Rev 4, June 2021 | 425 | 425 | 14.1: e200z4256n3 dual-issue |
| STMicroelectronics | RM0029 Doc ID 15177 Rev 8, September 2013 | 173 | 173 | Chapter 7: e200z448n3, dual issue, 64-bit GPRs |
| STMicroelectronics | UM0434 Rev 2 | 205 | 206 | Chapter 8: e200z3 instruction pipeline and execution timing (closest ST core timing chapter for e200z6 and e200z7 placeholders) |

No page defines an LLVM placeholder record. Every unit is assessed `N/A`: an empty placeholder carries no processor behavior to compare.

## Discrepancies

### DRD-PPCTARGETPARSERDEF-TD-001

- Source file: llvm/lib/Target/PowerPC/PPCTargetParserDef.td
- Unit: `PPCE200Z0Model` (line 27); the comment `// Implements: SRS011` on line 26
- Affected behavior: requirement traceability of the e200z4251n3 cost model
- Exact processor applicability: e200z4251n3 (SRS011); e200z0 and e200z0h (the record the tag now sits above)
- Current implementation: `// Implements: SRS011` directly precedes `def PPCE200Z0Model`. Commit 30b6127906a4 placed it above `def PPCE200Z4Model`; commit 6be2c30c052c inserted `PPCE200Z0Model` between the tag and that record.
- Expected implementation: SRS011 is the e200z4251n3 cost model taken from e200z4RM. A tag, if kept, belongs above `PPCE200Z4Model`, or in `PPCScheduleE200z4.td` where the cost model is.
- NXP/Freescale reference: N/A (traceability defect). Closest page: MPC5744PRM 15.3, PDF p. 733.
- STMicroelectronics reference: N/A. Closest page: RM0391 chapter 14, PDF p. 456.
- Relevant errata: N/A
- Potential failure mode: `git grep "Implements: SRS011"` attributes the e200z4251n3 cost model to the e200z0 placeholder; trace review reaches the wrong record.
- Potential downstream impact: traceability evidence only; generated tables are unaffected.
- Existing verification coverage: none checks tag placement.
- Proposed corrective action: move the tag in a separate commit (requirements owner).
- Resolution status: OPEN (recorded only; no change in this project).

### DRD-PPCTARGETPARSERDEF-TD-002

- Source file: llvm/lib/Target/PowerPC/PPCTargetParserDef.td
- Unit: file; `PPCE200Z0Model` (SRS011 tag) and `PPCE200Z710Model` (SRS233 tag)
- Affected behavior: requirement traceability of processor cost models
- Exact processor applicability: e200z4251n3 (SRS011), e200z710n3 (SRS233)
- Current implementation: `reqs/trace/file_register.tsv` lists this file as `required` for SRS011 and SRS233 with the justification "Attaches the pipeline model to the processor definition." The records here are empty `SchedMachineModel` placeholders (IssueWidth stays at the TargetSchedule.td default -1); lines 13-15 say the TargetParser tables do not use them. The models SRS011 and SRS233 describe are in `PPCScheduleE200z4.td` and `PPCScheduleE200z710.td` (`IssueWidth = 1` on line 259), and `PPCProcessors.td` attaches them.
- Expected implementation: the `Implements:` tags and the file_register row name the file that holds the model. SRS233 acceptance ("The attached SchedMachineModel has IssueWidth 1") is not met by the placeholder record in this file.
- NXP/Freescale reference: N/A (traceability). Closest: MPC5777MRM 15.1, PDF p. 607 (e200z710n3 single issue).
- STMicroelectronics reference: N/A. Closest: UM0434 chapter 8, PDF p. 205.
- Relevant errata: N/A
- Potential failure mode: a reviewer accepts the placeholder as the SRS011/SRS233 implementation evidence.
- Potential downstream impact: traceability evidence only; the code generator uses the real models.
- Existing verification coverage: none checks it.
- Proposed corrective action: requirements owner updates the file_register row and the tags in a separate change.
- Resolution status: OPEN (recorded only).

## Verification gaps

- No llvm-lit run (no ninja build by decision).
- The placeholders are not compared with any page; they carry no behavior.

## Open questions

- MPC5744PRM and MPC5777MRM page footers print an earlier revision than the manifest title-page revision (Rev. 6, 06/2016 vs 6.1, 10/2017; Rev. 4, 04/2015 vs 4.3, 01/2017). Recorded for the manifest owner; headers cite both.

## Checker and tblgen results

Filled in at the file checkpoint.
