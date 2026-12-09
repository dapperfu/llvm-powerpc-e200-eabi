# Double Reference note: llvm/lib/Target/PowerPC/PPCInstrFormats.td

Inventory: 192 units (`unit-inventory.tsv`, phase 1, kind `tablegen-class`, discovery `PROVISIONAL_TEXT_SCAN`). The unit at inventory line 216 is listed as `<anonymous>`; it is `class BForm_4`, whose name is on the line after `class`.

`reqs/trace/file_register.tsv` row 111: `required`, SRS023, SRS024, "Defines the VLE instruction formats and the EREF encoding of wait." Against merge-base `a008915c99be`, this branch adds three things to the file: the `VLE` TSFlags bit 11 in `I`, `XFXForm_DUI` (`Implements: SRS023`, dnh) and `XForm_wait_WCWH` (`Implements: SRS024`, wait). The VLE instruction formats themselves are in `PPCInstrVLE.td`, not in this file. The rest of the file is upstream LLVM.

## Progress cursor

Last committed unit: `IXFormMemOp` (47970159bc84). Next: the following inventory unit.

## Method

- One header per class, written above any existing comment lines, so the existing comments stay next to the class. No executable token changes.
- Book E encoding forms: the NXP/Freescale side cites the EREF 2.0 description of a representative instruction (encoding diagram). The ST side cites the RM0004 description of the same instruction. EREF and RM0004 share Book E lineage, so the pair is common lineage, not independent verification.
- VLE users: VLEPEM (Freescale) and UM0438 (ST) where a VLE instruction uses the class.
- POWER-only forms (VSX, AltiVec, HTM, DFP, Power ISA 3.0/3.1) and LLVM-only classes: `N/A`, with links to the closest page opened (EREF Table 5-2, RM0004 Table 196), and a statement that the page does not define the unit.
- Links are pinned to e200_references `7855265b0cd862649fb0209365733d0e4d4dcba9`. `git diff --stat 4e22b1b1 7855265b -- instructions cores` is empty, so the PDFs there are byte-identical to the gitlink.

## References opened

(Filled in as units are committed.)

## Discrepancies

(None recorded yet.)

## Verification gaps

- No ninja build and no `llvm-lit` run, by run decision.
- Errata manuals not applied (`NOT_ASSESSED`).
- `double_reference_check.py` `PDF_RE` also matches the mandated GitHub link (`.../e200_references/blob/<sha>/...pdf`) and reports it as "reference path is not in the manifest or the tree". The checker is shared and was not changed. Each block is validated with that one message filtered out; the filtered message is recorded here, not hidden.

## Open questions

(None yet.)

## Checker and llvm-tblgen results

(Filled in at the file checkpoint.)
