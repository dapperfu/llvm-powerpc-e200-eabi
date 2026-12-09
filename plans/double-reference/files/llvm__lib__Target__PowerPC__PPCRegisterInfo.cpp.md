# Double Reference note: llvm/lib/Target/PowerPC/PPCRegisterInfo.cpp

This note belongs to one Double Reference session. It covers one file:
[llvm/lib/Target/PowerPC/PPCRegisterInfo.cpp](../../../llvm/lib/Target/PowerPC/PPCRegisterInfo.cpp).
It does not declare compliance with ISO 26262 or IEC 61508. Independent review
was not performed. The coordinator merges this note into the shared registers.

## Progress cursor

Last committed unit: none yet (note created before the first unit).

Inventory: 55 rows in [unit-inventory.tsv](../unit-inventory.tsv), all
`PROVISIONAL_TEXT_SCAN`. Four rows are not separate units (see Gaps).

## References used

All links are pinned to e200_references commit
`7855265b0cd862649fb0209365733d0e4d4dcba9`. For every PDF below,
`git ls-tree` gives the same blob at that commit and at the gitlink
`4e22b1b1b05bcc580857a28fbb6d7ac8271b08a7`.

| Side | Document | Revision | Pages read (PDF) |
| --- | --- | --- | --- |
| NXP/Freescale | EREF 2.0 [EREFRM] | Rev. 0, 09/2011 | 70, 84, 89, 90, 329, 488, 497, 501, 516, 551, 552, 614 |
| NXP/Freescale | PPCEABI (PowerPC EABI, Version 1.0 in the page footer) | manifest: UNKNOWN | 12, 13, 35 |
| NXP/Freescale | VLEPEM | Rev. 0, 07/2007 | 23, 40, 53, 59, 74, 76, 110 |
| NXP/Freescale | SPEPEM | Rev. 0, 01/2008 | 32, 33, 174 |
| ST | RM0004 | DocID13694 Rev 2, May 2015 | 56, 62, 68, 123, 234, 355, 356, 377, 447, 606, 609, 610, 614, 618, 619, 634, 636, 651 |
| ST | UM0438 | Rev 1, July 2007 | 20 |
| ST | PM0045 | Doc ID 13881 Rev 3, September 2013 | 14, 21, 22, 88, 303, 304 |

No ST document in e200_references defines the register usage or stack frame
of the EABI. PM0045 section 1.2 (PDF p. 14) says the SPE model extends the
PowerPC ABIs; section 4.3 (PDF p. 303-304) covers library routines only.

## Discrepancies

### DRD-PPCREGISTERINFO-CPP-001

- Kind: code vs requirement (scope).
- Location: `getRegAllocationHints` and `addVLEHints`.
- Requirement: SRS098, "When optimising for size, the register allocator
  SHALL prefer the registers that the 16-bit forms can encode."
- Code: the VLE hints are added in every function of a VLE subtarget while
  `-ppc-vle-regalloc-hints` is true (default true). The code does not test
  `optsize`/`minsize`.
- Effect: the code does what SRS098 asks under size optimisation and also
  does it at other optimisation levels. SRS098 does not forbid that, but it
  does not state it either.
- Severity: low. Status: open. No code change in this project.

### DRD-PPCREGISTERINFO-CPP-002

- Kind: manual vs manual (ST, internal).
- RM0004 Table 146, PDF p. 234, lists `se_cmpli rX,UI5`.
- RM0004 instruction page, PDF p. 377, gives `se_cmpli rX,OIMM` with
  OIMM = OIM5 + 1. VLEPEM section 3, PDF p. 59, printed 3-27, gives the same
  OIMM form.
- Code: `getVLEShortForm` accepts `CMPLWI`/`E_CMPL16I` immediates 1 to 32,
  which matches the OIMM form.
- Severity: documentation. Status: open (manual errata candidate).

## Verification gaps

- No `llvm-lit` run for any unit. Tests named in headers were not run.
- No build: the session rule forbids ninja in the shared build directories.
- The checker's C++ text scan looks only at the line above the line that
  holds `(`. Units whose return type is on its own line
  (`getCalleeSavedRegs`, `getCallPreservedMask`, `getNoPreservedMask`,
  `getCrossCopyRegClass`, `getLargestLegalSuperClass`, `eliminateFrameIndex`,
  `needsFrameBaseReg`) carry the header above the return type, as C++
  style requires, and the scan may still count them as undocumented.
- The checker's `PDF_RE` also matches the GitHub link line
  (`.../e200_references/blob/<sha>/...pdf`), which is not a manifest path.
  A full checker run reports those link lines as unknown paths.

## Gaps (inventory rows without their own header)

- Line 73 `PPCGenRegisterInfo`, line 74 `isPPC64`, line 75 `isPPC64`,
  line 76 `TM`: text-scan artefacts. They are the base-class initializer and
  member initializers of the `PPCRegisterInfo` constructor (line 72). The
  constructor header covers them. A comment cannot be placed above an
  initializer-list line without splitting the constructor.

## Open questions

- SRS015 says the code generator SHALL NOT save the upper halves of 64-bit
  GPRs for the target processor. `getCalleeSavedRegs` returns
  `CSR_SVR432_SPE_SaveList` (S14-S31, 64-bit) when `hasSPE()` is true. The
  MPC5744P core model uses EFPU2. Whether `hasSPE()` is true there was not
  checked in this session.

## Checker and tblgen results

Recorded per commit in the commit messages. File checkpoint below when the
file is finished.
