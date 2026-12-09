# MPC5744P lockstep reference application

One ELF for the independent application core `e200z4251n3`.

The sentence names e200z4251n3. The addendum prints that core
with the e200z424, while chapter 7 prints Main Core_0 as an
e200z425n3. The sentence was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  NXP:
    chips/MPC5744P Reference Manual [MPC5744PRM].pdf
    Document: MPC5744P Reference Manual Addendum
    Revision: Rev. 2
    Date: 10/2017
    Section: Overview of e200z4251n3 and e200z424 cores
    Page: 118
    PDF Page: 119
    The e200z4251n3 and e200z424 are dual-issue, 32-bit Power
    VLE designs.
    chips/MPC5744P Reference Manual [MPC5744PRM].pdf
    Document: MPC5744P Reference Manual
    Revision: Rev. 6
    Date: 06/2016
    Section: 7.2 Core modules
    Page: 173
    PDF Page: 535
    Main Core_0 uses an e200z425n3 core.

Applicability:
  Chip: MPC5744P
  Silicon: unavailable
  Core: The addendum names e200z4251n3. Chapter 7 names e200z425n3.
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

The checker `e200z424` shares that image (lockstep).

The sentence names the e200z424 checker and lockstep. Chapter 7
says Checker Core_0s uses an e200z424 and executes the same
instructions as Main Core_0. The sentence was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  NXP:
    chips/MPC5744P Reference Manual [MPC5744PRM].pdf
    Document: MPC5744P Reference Manual
    Revision: Rev. 6
    Date: 06/2016
    Section: 7.2 Core modules
    Page: 173
    PDF Page: 535
    Checker Core_0s uses an e200z424 core and, when enabled,
    executes the same instructions as Main Core_0.

Applicability:
  Chip: MPC5744P
  Silicon: unavailable
  Core: Chapter 7 names Checker Core_0s as an e200z424.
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
from `reference/chips/MPC5744P/MPC5744PRM-6.1.pdf`.

The sentence names that manual for the RCHW layout and does
not print a numeric address. Section 56.4.5.2 says each boot
sector contains the RCHW at offset 00h. The path was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  NXP:
    reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
    Document: MPC5744P Reference Manual
    Revision: Rev. 6
    Date: 06/2016
    Section: 56.4.5.2 Reset Configuration Half-Word
    Page: 2233
    PDF Page: 2595
    Each boot sector contains the RCHW at offset 00h. BOOT_ID
    5Ah marks a sector. The sentence prints no address.

Applicability:
  Chip: MPC5744P
  Silicon: unavailable
  Core: The opened section does not name a core.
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
