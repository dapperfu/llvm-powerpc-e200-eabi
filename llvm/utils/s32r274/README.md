# S32R274 and S32R372 execution domains

Each programmable core is a separate translation. The lockstep checker is not
one of them.

```
S32R274 Core_0   -mcpu=e200z4201n3
```

The Core_0 line names e200z4201n3. The S32R274 Reference Manual,
Rev. 4, is the file on disk and does not open. The line was not
changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: e200z4201n3, as written on the line above
  Restrictions: The core name and -mcpu token stay as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The line was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

```
S32R274 Core_1   -mcpu=e200z7260n3
```

The Core_1 line names e200z7260n3. The S32R274 Reference Manual,
Rev. 4, is the file on disk and does not open. The line was not
changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: e200z7260n3, as written on the line above
  Restrictions: The core name and mapping token stay as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The line was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

```
S32R274 Core_2   -mcpu=e200z7260n3
```

The Core_2 line names e200z7260n3. The S32R274 Reference Manual,
Rev. 4, is the file on disk and does not open. The line was not
changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: e200z7260n3, as written on the line above
  Restrictions: The core name and mapping token stay as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The line was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

```
S32R372 Core_0   -mcpu=e200z7260n3
```

The Core_0 line names e200z7260n3 for S32R372. No S32R372
manual is in e200_references/chips, and the S32R274 file is
not used for this part. The line was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  SOURCE_MISSING:
    No S32R372 manual is in e200_references/chips.
    Document: unavailable
    Revision: unavailable
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    The S32R274 PDF was not used as a substitute.

Applicability:
  Chip: S32R372
  Silicon: unavailable
  Core: e200z7260n3, as written on the line above
  Restrictions: The core name and mapping token stay as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The line was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

```
S32R372 Core_1   -mcpu=e200z7260n3
```

The Core_1 line names e200z7260n3 for S32R372. No S32R372
manual is in e200_references/chips, and the S32R274 file is
not used for this part. The line was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  SOURCE_MISSING:
    No S32R372 manual is in e200_references/chips.
    Document: unavailable
    Revision: unavailable
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    The S32R274 PDF was not used as a substitute.

Applicability:
  Chip: S32R372
  Silicon: unavailable
  Core: e200z7260n3, as written on the line above
  Restrictions: The core name and mapping token stay as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The line was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

`-mcpu=s32r274` is a compile error. `-mcpu=s32r372` is the e200z7260n3 alias.
`-mcpu=e200z419` is a compile error: S32R274 Reference Manual, Rev. 4,
chapter 13, Checker Core_0s runs the Core_0 instruction stream and has no
separate image.

The sentence above names Checker Core_0s and chapter 13. The
S32R274 Reference Manual, Rev. 4, does not open, so chapter 13
was not read. The sentence was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. The README prints chapter
    13. That section was not read from the file.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: Checker Core_0s, as written in the sentence above
  Restrictions: The sentence stays as written.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The sentence was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

## What this directory does not contain

A per-core flash linker script. Chapter 7, Table 7-2, gives the BAM serial
download window only:

| Entity | Printed address |
| --- | --- |
| BAM entry | 0xFFFF_C000 |

The BAM entry line prints 0xFFFF_C000. The README already names
Chapter 7, Table 7-2, and the PDF does not open, so that table
was not read. The address was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: The unopened file does not identify a core for this address.
  Restrictions: The address stays 0xFFFF_C000.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The address was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

| Entity | Printed address |
| --- | --- |
| RAM reserved by the BAM | 0x4000_0000-0x4000_00FF |

The reserved-RAM line prints 0x4000_0000-0x4000_00FF. The README
already names Chapter 7, Table 7-2, and the PDF does not open,
so that table was not read. The address was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: The unopened file does not identify a core for this address.
  Restrictions: The address stays 0x4000_0000-0x4000_00FF.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The address was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

| Entity | Printed address |
| --- | --- |
| Download base | 0x4000_0100 |

The download-base line prints 0x4000_0100. The README already
names Chapter 7, Table 7-2, and the PDF does not open, so that
table was not read. The address was not changed.

Requirements:
  MISSING - Derived device-specific requirement requires formal
  allocation.

References:
  Publisher not read from the file:
    chips/S32R274 Series Reference Manual Rev 4 (truncated download) [S32R274RM].pdf
    Document: S32R274 Series Reference Manual
    Revision: Rev. 4
    Date: unavailable
    Section: unavailable
    Page: unavailable
    PDF Page: unavailable
    pdfinfo reports a missing trailer. No page was read.

Applicability:
  Chip: S32R274
  Silicon: unavailable
  Core: The unopened file does not identify a core for this address.
  Restrictions: The address stays 0x4000_0100.

Errata:
  UNAVAILABLE. No mask-set errata file was opened.

Reference Assessment:
  SOURCE_MISSING

Verification:
  The address was not changed. This commit did not run a test.

Functional Safety:
  Objective: ASIL-D / SIL 4 tool qualification support.
  Evidence: Device-to-core configuration traceability.
  Review: AI-assisted reference check only. Independent human
  review is outstanding.

The BAM exit field in the recovered text is `0xFFFF_COCE`. That glyph is not
a trustworthy hex digit, so it is not used as a linker symbol. The flash
block assignment was an attachment and is not in the recovered streams.
S32R372RM is not in the tree, so the S32R274 window is not reused for that
device. Image combination stays outside LLVM.
