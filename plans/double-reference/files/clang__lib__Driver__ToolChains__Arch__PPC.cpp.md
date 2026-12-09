# Double Reference note: clang/lib/Driver/ToolChains/Arch/PPC.cpp

Inventory: 5 units (`unit-inventory.tsv` lines 8723-8727, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`): `getPPCAsmModeForCPU`, `getPPCTargetFeatures`, `getPPCReadGOTPtrMode`, `getPPCFloatABI`, `hasPPCAbiArg`. The file is hand-written, not generated.

`reqs/trace/file_register.tsv` row 42: `required`, IRS004, SRS083, SRS221, IRS056, IRS058, IRS059, SRS217. The existing `// Implements:` lines in the file stay as they are.

## Progress cursor

Last committed unit: none (note created before the first header commit).

## References opened

| Unit | Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|---|
| getPPCAsmModeForCPU | NXP/Freescale | EREF 2.0 (`instructions/EREF 2.0 ... [EREFRM].pdf`) | Rev. 0, 09/2011 | 36 | 1-1 | 1.1/1.1.1: Book III-S (server, from PowerPC 2.02) vs Book III-E (embedded) |
| getPPCAsmModeForCPU | ST | RM0004 | DocID13694 Rev 2, May 2015 | 135 | 135 | 4.2 Instruction set summary: functional categories; some implementations lack Book E floating point |
| getPPCTargetFeatures | NXP/Freescale | AN4802 (`cores/MPC57xx e200zx Core Differences [AN4802].pdf`) | Rev 0, 10/2013 | 4 | 4 | Table 3 (cont.): e200z710n3, e200z720n3, e200z7260n3, e200z759n3 differ in Book E, issue, GPR width, SPE (none/SPE2/SPE1.1), floating point |
| getPPCTargetFeatures | ST | PM0045 | Doc ID 13881 Rev 3, September 2013 | 15 | 15 | 2.1/2.2: high-level language interface to the SPE APU |
| getPPCReadGOTPtrMode | NXP/Freescale | Power Architecture 32-bit ABI Supplement 1.0 Embedded | 1.3, April 19, 2011 | 8 | viii | Preface: secure-PLT is an optional ABI software feature that may or may not be present |
| getPPCReadGOTPtrMode | ST | RM0004 | DocID13694 Rev 2, May 2015 | 206 | 206 | 4.6.6.1.2: mfspr / se_mflr move from LR (instructions a PIC GOT-pointer sequence uses) |
| getPPCFloatABI | NXP/Freescale | AN4802 | Rev 0, 10/2013 | 3 | 3 | Table 3: e200z210n3 (MPC5748G Core 2) Floating Point = No |
| getPPCFloatABI | ST | RM0004 | DocID13694 Rev 2, May 2015 | 135 | 135 | 4.2: some implementations do not support Book E floating-point instructions or registers |
| hasPPCAbiArg | NXP/Freescale | PPCEABI (Freescale; IBM contact) | Version 1.0, 01/10/95 | 4 | iii | Foreword: the EABI defines conventions for interoperability of conforming software |
| hasPPCAbiArg | ST | RM0004 | DocID13694 Rev 2, May 2015 | 46 | 46 | 3.1 Register model overview: GPR and FPR register files |

## Discrepancies

None found.

## Verification gaps

- No test run in this session (no ninja build by decision). No llvm-lit run.
- Errata manuals not applied to any unit.
- llvm-tblgen does not apply (C++ source).

## Open questions

- The comment in `getPPCFloatABI` names e200z1 as a core with no floating-point unit. The e200z1 RM extracted text (line 868 of a pdftotext dump) says Book E floating-point instructions are not supported; that page is not cited in a header and was not compared in full.

## Checker results

(filled in at the checkpoint)
