# Double Reference note: clang/lib/Driver/ToolChains/BareMetal.h

Inventory: 1 unit (`unit-inventory.tsv` line 8758, phase 4, kind `file`, symbol `BareMetal.h`, discovery `NO_UNIT_PATTERN`).

## Progress cursor

Last committed unit: 1/1 `BareMetal.h` (file unit), commit a553c4439712. File complete.

## Requirements found

- SRS106 (Bare-metal driver configuration), already tagged `// Implements: SRS106` on `getDefaultLinker`. Unchanged; the commit lists `Requirements: - None`.
- STD041 has SRS106 as parent; `clang/test/Driver/ppc-e200-baremetal.c` carries `Verifies: SRS106`.

## References opened

Read with `pdftotext -layout -f N -l N` into the session scratchpad. Links pin e200_references 7855265b; `git diff 4e22b1b1 7855265b` for both files is empty.

| Key | Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|---|
| N4 | NXP/Freescale | PPCEABI | Version 1.0, Initial Release 01/10/95 (PDF p. 2-3; (c) 1995 Motorola; Freescale-distributed) | 11 | 4 | Ch. 3 SVR4 ABI Execution Support: base conformance has no requirements on dynamic linking, GOT, PLT, shared objects |
| S11 | STMicroelectronics | UM0438 | Rev 1, July 2007 | 11 | 11 | 1.1 ABI: VLE extends the PowerPC ABIs; VLE only big-endian; follow the e500 ABI otherwise |

Neither page defines a compiler driver, default linker, or static-library tool. The header says so.

## Assessment counts

- IMPLEMENTATION_DERIVED: 1

## Discrepancies

None in this file. Related: DRD-BAREMETAL-CPP-002 (adjacent-GCC sysroot probe vs SRS106) is in the BareMetal.cpp note.

## Verification gaps

- No `llvm-lit` run (no ninja build by coordinator decision).
- llvm-tblgen: not applicable (C++ header).
- Errata: N/A, no errata manual applied.
- Technical and independent review: not performed.

## Open questions

- Manifest lists PPCEABI revision/date as UNKNOWN; title pages read Version 1.0, 01/10/95.

## Checker results

- Unit 1: `python3 plans/tools/double_reference_check.py --comment-only clang/lib/Driver/ToolChains/BareMetal.h` -> "comment tokens unchanged; added and removed lines are // comments", rc 0.
