# Double Reference note: llvm/lib/Target/PowerPC/PPCRegisterClasses.td

Inventory: 9 units (`unit-inventory.tsv` lines 214-222, phase 1, discovery
`PROVISIONAL_TEXT_SCAN`). Units in source order:

| # | Line at baseline | Kind | Symbol |
|---|---|---|---|
| 1 | 19 | tablegen-class | PPCRegisterClass |
| 2 | 27 | tablegen-class | PPCNonAllocatableRegisterClass |
| 3 | 34 | tablegen-class | PPCRegisterClassWithSize |
| 4 | 41 | tablegen-class | PPCRegisterClassWithPriority |
| 5 | 54 | tablegen-class | PPCGPRRegisterClass (`Implements: SRS098`) |
| 6 | 72 | tablegen-class | PPCRegOperandOnly |
| 7 | 89 | tablegen-multiclass | PPCRegOperand |
| 8 | 91 | tablegen-def | `"PPCReg"#NAME#"AsmOperand"` (inside PPCRegOperand) |
| 9 | 98 | tablegen-def | `!if(...)` RegisterOperand (inside PPCRegOperand) |

## Progress cursor

Last committed unit: 9 of 9, RegisterOperand def inside PPCRegOperand,
commit c70d7ca2f4d0. File complete.

| # | Symbol | Commit | Assessment |
|---|---|---|---|
| 1 | PPCRegisterClass | fa0d894b9354 | IMPLEMENTATION_DERIVED |
| 2 | PPCNonAllocatableRegisterClass | 2c49f7ef3a74 | IMPLEMENTATION_DERIVED |
| 3 | PPCRegisterClassWithSize | e26667884a99 | IMPLEMENTATION_DERIVED |
| 4 | PPCRegisterClassWithPriority | 3904c2c7b180 | N/A (MMA only, no e200 user) |
| 5 | PPCGPRRegisterClass | 89537a2db313 | DUAL_PARTIAL |
| 6 | PPCRegOperandOnly | 162452c8a504 | IMPLEMENTATION_DERIVED |
| 7 | PPCRegOperand | 60af96b2a961 | IMPLEMENTATION_DERIVED |
| 8 | PPCReg#NAME#AsmOperand | ea6ceeac4e9d | IMPLEMENTATION_DERIVED |
| 9 | PPCRegOperand RegisterOperand | c70d7ca2f4d0 | IMPLEMENTATION_DERIVED |

## References opened

Pages read with `pdftotext -layout -f N -l N`. Link base:
`https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/<path inside the submodule>#page=N`.
`git ls-tree` shows the four files below have the same blob IDs at 7855265b
and at the gitlink 4e22b1b1, so the bytes are identical.

| Side | Document | Section | Printed page | PDF page |
|---|---|---|---|---|
| NXP/Freescale | EREF 2.0 Rev. 0, 09/2011, Freescale (`instructions/EREF 2.0 ... [EREFRM].pdf`) | 3.3.1 General-Purpose Registers (GPRs); 3.3.2 XER | 3-14 | 70 |
| NXP/Freescale | EREF 2.0 | 5.2 Instruction Fields, Table 5-2 | 5-4 | 318 |
| NXP/Freescale | VLEPEM Rev. 0, 07/2007, Freescale | 2.2.1 Overview | 2-3 | 23 |
| ST | RM0004 DocID13694 Rev 2, May 2015 (`instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf`) | 3.3.1 General purpose registers (GPRs) | 56/1025 | 56 |
| ST | RM0004 | 7.2 Instruction fields, Table 196 | 336/1025 | 336 |
| ST | UM0438 Rev 1, July 2007 | 3 Instruction set | 20/50 | 20 |

`sha256sum` shows `rm0004-programmers-reference-manual-for-book-e-processors-stmicroelectronics.pdf`
has the same bytes as `Programmer's Reference Manual for Book E Processors [RM0004].pdf`
(8801739d...0462). One document.

## Discrepancies

### DRD-PPCREGISTERCLASSES-TD-001 (open)

- Kind: code vs requirement scope.
- Unit: PPCGPRRegisterClass (unit 5), with `PPCSubtarget::getGPRAllocationOrderIdx()`
  (`llvm/lib/Target/PowerPC/PPCSubtarget.h`).
- Requirement: SRS098 "When optimising for size, the register allocator SHALL
  prefer the registers that the 16-bit forms can encode."
- Code: `getGPRAllocationOrderIdx()` returns 3 (the VLE order, `altOrder3`)
  whenever `hasVLE()` and the target is neither 64-bit ELF nor AIX. It does not
  test optsize/minsize. The VLE order applies at every optimization level.
- Manuals: VLEPEM 2.2.1 (PDF p. 23) and UM0438 3 (PDF p. 20) both state the
  16-bit GPR0-GPR7/GPR24-GPR31 limit. Neither ties it to optimization level.
- Effect: the requirement is met when optimizing for size; the order also
  applies when it is not required. No incorrect code results; allocation order
  is a performance/size choice.
- Proposed disposition: a new requirement or a code change, decided by the
  owner. Not fixed in the documentation commit.
- Status: open.

## Verification gaps

- No llvm-lit or ninja run (shared build dirs, user decision).
- Units 1-4, 6-9: no test names these classes. Every PowerPC llc/llvm-mc test
  uses them indirectly through PPCRegisterInfo.td.
- Unit 5: `llvm/test/CodeGen/PowerPC/vle/regalloc-hints.ll` has a NOHINT run
  (`-ppc-vle-regalloc-hints=false`) that observes the VLE allocation order. It
  carries no `Verifies: SRS098` comment. Not run in this session.

## Open questions

- Sibling commits (for example dceb8c6b53cb) put `e200_references/` after the
  commit SHA in the GitHub link. In commit 7855265b the PDFs sit at
  `instructions/...` at the repository root (`git ls-tree`), so that form is
  likely a 404. This file uses the path inside the submodule, as the user
  decision states. The coordinator should reconcile.
- The checker's full mode reads `e200_references/blob/...pdf` inside the
  GitHub link as a path and reports it missing. Checker limitation.
- Line 88 of the baseline comment reads "The NAME in the defm statement  match
  the RegisterClass name." (missing verb). Comment-text defect only; left as
  is.

## Checker and tblgen results

- Before each of the 9 header commits:
  `python3 plans/tools/double_reference_check.py --comment-only llvm/lib/Target/PowerPC/PPCRegisterClasses.td`
  returned `comment tokens unchanged; added and removed lines are // comments`.
  The checker's `validate_block()` on each new block returned only
  `reference path is not in the manifest or the tree` findings for the
  `e200_references/blob/7855265.../...pdf` text inside the GitHub links
  (2 per block, 4 for unit 5). No other schema finding.
- Full mode after the last commit (`python3 plans/tools/double_reference_check.py`):
  20 lines name this file, all the same link finding (9 blocks). No
  missing-header finding for this file.
- llvm-tblgen (`build-e200/bin/llvm-tblgen`, built 2026-12-08 20:22): the
  PowerPC `.td` files of the working tree were copied twice to the
  scratchpad, one copy with this file as of d0e9979c38a5 (before the
  headers) and one as of c70d7ca2f4d0. `PPC.td` was run with
  `-gen-register-info`, `-gen-asm-matcher` and `-print-records`
  (`-I <copy> -I llvm/lib/Target/PowerPC -I llvm/include`). All rc 0. The
  four register-info `.inc` files (Enums 14839, MCDesc 215219, Header
  10999, TargetDesc 547854 bytes), the asm matcher (1127421 bytes) and the
  record dump (35498216 bytes) are byte-identical between the two copies.
  Other sessions' uncommitted `.td` edits were in both copies, so the
  comparison isolates this file.
- llvm-lit: not run (no build by decision).

## File checkpoint

- Units: 9; headers with both NXP/Freescale and ST links: 9; gaps: 0.
- Assessments: IMPLEMENTATION_DERIVED 7, DUAL_PARTIAL 1, N/A 1.
- Discrepancies: DRD-PPCREGISTERCLASSES-TD-001 (open).
- Independent review: not performed.
