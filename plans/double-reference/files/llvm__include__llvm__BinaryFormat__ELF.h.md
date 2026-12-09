# Double Reference note: llvm/include/llvm/BinaryFormat/ELF.h

Inventory: 1 unit (`unit-inventory.tsv` line 8988, phase 4, kind `file`, symbol `ELF.h`, discovery `NO_UNIT_PATTERN`). The file is hand-written, not generated. The PowerPC relocation enumerators come from `ELFRelocs/PowerPC.def` through `#include`; that file is a separate unit and is not documented here.

`reqs/trace/file_register.tsv` row 75: `required`, IRS021 ("Defines the SHF_PPC_VLE section flag and the PF_PPC_VLE segment flag."). Both enumerators already carry `// Implements: IRS021` (restored in commit 3598220d2a00).

## Progress cursor

Last committed unit: none yet (note created before the header commit).

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | Power Architecture 32-bit Application Binary Interface Supplement 1.0 - Embedded, `abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` (manifest DR-ab1b2707627b). Power.org document; Freescale Semiconductor co-authors and copyright holder, also IBM, Green Hills, CodeSourcery and others. Not Freescale-only. | Supplement 1.0, published April 19, 2011 | 78 | 70 | 4.11 VLE Identification: `SHF_PPC_VLE 0x10000000`, `PF_PPC_VLE 0x10000000`, interpretation and link-editor rules |
| STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` (manifest DR-975d7d9a1667) | Rev 1, July 2007 | 14 (heading), 15 (definitions) | 14/50, 15/50 | 2.2.2 VLE identification: same two definitions and the same rules |

PPCEABI (`abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf`) and VLEPEM were searched for `SHF_PPC_VLE`, `PF_PPC_VLE` and `0x10000000`; neither defines the flags.

The rest of ELF.h (generic ELF types, other processors, other OS ABIs) is defined by the TIS ELF 1.2 and ELF-64 documents named in the license-adjacent file comment, not by either manufacturer.

## Discrepancies

### DRD-LLVM-INCLUDE-LLVM-BINARYFORMAT-ELF-H-001 (in-code citation vs manuals)

- Source file: llvm/include/llvm/BinaryFormat/ELF.h
- Unit: file (comments above `SHF_PPC_VLE` and `PF_PPC_VLE`)
- Affected architectural behavior: none (comment text only); values agree with both manuals
- Exact processor applicability: all PowerPC cores with the VLE extension (e200z0..z7 families, MPC5744P e200z4251n3)
- Current implementation: comments cite "VLE Programming Interface Manual, Rev. 1, section 2.2.2" with no document number, page or NXP/Freescale source.
- Expected implementation: cite UM0438 Rev 1 2.2.2 PDF p. 15 and Power Architecture 32-bit ABI Supplement 1.0 Embedded 4.11 PDF p. 78. The new file header carries both; the per-enumerator comments are not changed in this project.
- NXP/Freescale reference: ABI Supplement 1.0 Embedded, 4.11, PDF p. 78, printed p. 70
- STMicroelectronics reference: UM0438 Rev 1, 2.2.2, PDF p. 15, printed 15/50
- Relevant errata: N/A
- Potential failure mode: reviewer cannot locate the source from the enumerator comment alone.
- Potential downstream impact: traceability only; no code-generation effect.
- Existing verification coverage: none needed.
- Proposed corrective action: optionally expand the enumerator comments in a separate commit; the file header already gives both pages.
- Resolution status: OPEN

### DRD-LLVM-INCLUDE-LLVM-BINARYFORMAT-ELF-H-002 (reference manifest vs PDF title page)

- Source file: plans/double-reference/reference-manifest.tsv (row DR-ab1b2707627b); not this source file
- Unit: file (reference metadata used by its header)
- Affected architectural behavior: none
- Exact processor applicability: N/A
- Current implementation: manifest `title_page_revision` is `1.3`.
- Expected implementation: the title says "Supplement 1.0"; PDF p. 2 says "Published April 19, 2011". "1.3" appears on p. 2 only as "GNU Free Documentation License, Version 1.3", so the manifest value appears to be the FDL version, not the document revision.
- NXP/Freescale reference: ABI Supplement 1.0 Embedded, PDF pp. 1-2 (title and copyright pages)
- STMicroelectronics reference: N/A (manifest error on the NXP-side document)
- Relevant errata: N/A
- Potential failure mode: a commit or header cites the wrong document revision.
- Potential downstream impact: incorrect revision in reference registers.
- Existing verification coverage: none.
- Proposed corrective action: coordinator corrects the manifest row (shared TSV is off-limits to this session).
- Resolution status: OPEN

### Observation (not a discrepancy)

Both manuals contain the same wording (UM0438 says "program sections" where the ABI Supplement says "program segments"). They come from the same underlying specification, so per charter §7 they are dual-publication corroboration, not independent verification. Both say it is an error for a `PF_PPC_VLE` program header to contain a section without `SHF_PPC_VLE`, and that the link editor keeps VLE sections in separate output sections. ELF.h only defines the constants; those rules are enforced (or not) in lld and MC, outside this file.

## Verification gaps

- No test run in this session (no ninja build by decision). IRS021 qualification ("Flags of test files equal these values") is by tests in MC/readobj, not run here.
- Errata manuals not applied (file-format constants, no silicon behavior).
- llvm-tblgen does not apply (C++ header).
- `ELFRelocs/PowerPC.def` (included at the PPC32 relocation enum) is its own unit; not covered by this header.

## Open questions

- Whether `SHF_PPC_VLE` and `PF_PPC_VLE` should be separate inventory units; the inventory has one file unit only.

## Checker results

(filled in after the header commit)
