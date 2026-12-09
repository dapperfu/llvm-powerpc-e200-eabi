# SPC58NH92 lockstep reference application

One ELF for the independent application core `e200z4256n3`.

The sentence names e200z4256n3. Section 2.1.2 prints that
name, Table 2 prints Main Core_0 as e200z4256, and the page
does not print SPC58NH92.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  STMicroelectronics:
    chips/SPC58 H Line Reference Manual [RM0452].pdf
    Document: RM0452
    Revision: Rev 4
    Date: June 2021
    Section: 2.1.2 Core features
    Page: 58/3897
    PDF Page: 58
    The processing shell consists of dual e200z4256n3 CPUs.
    Table 2 prints Main Core_0 as e200z4256. The cover prints
    www.st.com.

Applicability:
  Chip: The opened page names SPC58xHx, not SPC58NH92.
  Silicon: unavailable
  Core: Section 2.1.2 names e200z4256n3.
  Restrictions: The sentence stays as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SINGLE_PARTIAL

Verification:
  The sentence was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

The checker `e200z4246` shares that image (lockstep).

The sentence names the e200z4246 checker and lockstep. Table 2
names Checker Core_2s as an e200z4246, and section 2.1.2 says
one core is in delayed lock-step.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  STMicroelectronics:
    chips/SPC58 H Line Reference Manual [RM0452].pdf
    Document: RM0452
    Revision: Rev 4
    Date: June 2021
    Section: 2.1 SPC58xHx microcontroller
    Page: 58/3897
    PDF Page: 58
    Table 2 names Checker Core_2s as e200z4246. Section 2.1.2
    says one core is paired with a safety checker in delayed
    lock-step.

Applicability:
  Chip: The opened page names SPC58xHx, not SPC58NH92.
  Silicon: unavailable
  Core: Table 2 names Checker Core_2s as an e200z4246.
  Restrictions: The sentence stays as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SINGLE_PARTIAL

Verification:
  The sentence was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

Addresses and the RCHW layout come
from `reference/chips/SPC58NH92/RM0452_SPC58NH92.pdf` (flash map Table 6,
RCHW in the SSCM boot chapter).

The sentence names that path, Table 6, and the SSCM boot
chapter. That path is not on disk, and the collection copy of
RM0452 prints both Table 6 and the SSCM boot record.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  STMicroelectronics:
    chips/SPC58 H Line Reference Manual [RM0452].pdf
    Document: RM0452
    Revision: Rev 4
    Date: June 2021
    Section: Table 6 Flash memory map
    Page: 76/3897
    PDF Page: 76
    Table 6 details the flash memory map for the SPC58xHx.
    Section: Table 126 Boot record structure searched by the SSCM
    Page: 312/3897
    PDF Page: 312
    The SSCM searches for a boot record whose tag is 0x5A.
    Table 127 labels the locations RCHW_LOC. The named README
    path is not on disk.

Applicability:
  Chip: The opened pages name SPC58xHx, not SPC58NH92.
  Silicon: unavailable
  Core: These pages do not name the application core.
  Restrictions: The path stays as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SINGLE_PARTIAL

Verification:
  The path was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

```
make app flash CLANG=clang LLD=ld.lld OBJCOPY=llvm-objcopy
```

`flash.srec` is a single-image `llvm-objcopy` S-record. Multi-ELF composition
with `srec_cat` (as in `llvm/utils/mpc5748g/multicore`) is not required here.
`srec_cat` is not on `PATH` in the build environment used for this effort; any
future multi-image merge remains blocked until that tool is installed.
