# Double Reference note: llvm/lib/Target/PowerPC/PPCVLESizeReduction.cpp

Inventory: 25 units (`unit-inventory.tsv` lines 4385-4409, phase 3, discovery
`PROVISIONAL_TEXT_SCAN`). Hand-written source; no generated region.

## Progress cursor

Last committed unit: none (note created before the first header commit).
Next unit: `INITIALIZE_PASS` (source line 118 at the baseline).

## References opened

Link base (pinned e200_references commit 7855265b0cd8, blobs byte-identical to
gitlink 4e22b1b1; checked with `git rev-parse <commit>:<path>` against
`git hash-object` for VLEPEM and RM0004):
`https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/`

| Side | Document | Revision (title page) | PDF pages read |
|---|---|---|---|
| NXP/Freescale | VLEPEM, `instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf` | Rev. 0, 07/2007, Freescale Semiconductor | 1, 19, 20, 23, 24, 25, 26, 33, 36, 37, 38, 39, 40, 42, 43, 44, 46, 48, 50, 51, 52, 53, 54, 59, 60, 67, 68, 74, 75, 76, 78-84, 86-89, 94, 96-98, 101, 103, 104, 106, 109-111 |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 | 339, 353, 635, 649, 701, 739, 740, 741, 748, 749, 752, 756, 760-764, 769, 774-776 |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 | 1, 12, 20-24, 28, 36, 37, 40 |
| STMicroelectronics | UM0434, `cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` | Rev 2 (manifest) | 109, 110, 141, 151, 154-156 |

RM0004 chapter 14 (PDF 739-777) reprints the VLE instruction pages with the
same RTL as VLEPEM chapter 3. That is common lineage, not independent
verification; every DUAL_MATCH in this file says so.

## Discrepancies

(none recorded yet)

## Verification gaps

- No test was run in this session (no ninja build by decision). Existing
  tests that name this pass: `llvm/test/CodeGen/PowerPC/vle/vle-size-reduction.mir`
  (Verifies: SRS099), `llvm/test/CodeGen/PowerPC/vle/size-reduction.ll`
  (Verifies: SRS097, SRS099, SRS101), `llvm/test/CodeGen/PowerPC/vle/req-16bit-forms-off.ll`
  (Verifies: SRS100).

## Inventory discovery gaps

The text scan did not list these definitions; they are not inventory units
and get no header in this pass:

- file-level comment (lines 8-30); it cites "VLEPEM ... 1.2 and 2.2.1" for the
  16/32-bit mix; the mix is in 1.1 (PDF 19) and 2.2.1 (PDF 23).
- `STATISTIC` counters (lines 51-54), `EnableVLESizeReduction` cl::opt (line 57,
  already `Implements: SRS100`), class `PPCVLESizeReduction` (line 64),
  `PPCVLESizeReduction::ID` (line 116), `llvm::isPPCVLESizeReductionEnabled`
  (line 125), the `isRX(Register)` overload (line 129). The inventory's `isRX`
  unit is the `isRX(const MachineOperand &)` overload at line 136.

## Open questions

- The full (non `--comment-only`) checker mode matches `PDF_RE` inside the
  GitHub link (`e200_references/blob/...pdf`) and may report it as a missing
  path. Coordinator decision; this file follows the link form other sessions
  committed.

## Checker / tool results

(filled in at the checkpoint)
