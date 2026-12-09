# Double Reference note: clang/lib/AST/FormatString.cpp

Inventory: 30 units (`unit-inventory.tsv` lines 8294-8323, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`). The file is upstream Clang, hand-written, not generated. It holds the printf/scanf format-string parsing and argument-type matching shared by `PrintfFormatString.cpp` and `ScanfFormatString.cpp` (those two files are not this session's).

Branch delta against merge-base `a008915c99be` (baseline): `ArgType::makeIntNType` and `FormatSpecifier::hasValidLengthModifier` were changed so that the C23 `%wfN` length modifier uses the target's `int_fastN_t` type (`getFastIntTypeForBitwidth` / `getFastIntTypeByWidth`) instead of the least-width type. `makeIntNType` already carries `// Implements: SRS103`.

## Progress cursor

Last committed unit: 0 of 30 (none yet). Next unit: 1 `~FormatStringHandler` (line 31).

## Requirements found

- `reqs/trace/file_register.tsv` row 34 and `reqs/trace/admission_plan.tsv` row 18 admit the file under SRS103 ("The front end SHALL use the type sizes, alignments, signedness and floating-point formats of the IRS binary interface, and the predefined limit macros and the freestanding headers SHALL agree with them.").
- SRS103 has no successor in the SRS series. Children: IRS028 (scalar sizes and alignments), STD036 (type layout test).
- Only `makeIntNType` (existing `// Implements: SRS103`) and the `%wfN` branch of `hasValidLengthModifier` touch SRS103 behavior. The documentation commits do not implement or verify SRS103, so each commit lists `Requirements: - None`.

## References opened

All read with `pdftotext -layout -f N -l N` into the session scratchpad.

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | SPE2PIM, `instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf` | Rev. 1.0-2 (page footer); manifest 1.0, 08/2013; Freescale Semiconductor | 1074-1075 | 4-10, 4-11 | 4.3.2 printf Example; Table 4-2 new tokens %hr %r %lr %hR %R %lR (signed/unsigned 16/32/64-bit fixed point); default precision 6, field width and precision as %f |
| STMicroelectronics | PM0045, `instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf` | Doc ID 13881 Rev 3 (page footer); manifest Rev 3, September 2013 | 303 | 303 | 4.3.2 printf example; Table 248, same six tokens and text |
| NXP/Freescale | PPCEABI, `abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` | PowerPC EABI Version 1.0 (page footer); Freescale Semiconductor | 12 | 5 | Data Representation: long double 8-byte aligned, 16 bytes |

The SPE2PIM and PM0045 passages are word-for-word the same apart from table numbering: common lineage, not independent verification. Neither manufacturer defines Clang's format-string parser, the ISO C length modifiers, or `int_fastN_t`. Units are cited to the closest sections above with an explicit "does not define this unit" statement.

Link forms (pinned commit 7855265b0cd862649fb0209365733d0e4d4dcba9):

- https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Enhanced%20SPE%20and%20Embedded%20Floating-Point%20Version%202%20APU%20Programming%20Interface%20Manual%20%5BSPE2PIM%5D.pdf#page=1075
- https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Signal%20Processing%20Engine%20APU%20Programming%20Interface%20Manual%20%5BPM0045%5D.pdf#page=303
- https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/abi/PowerPC%20Embedded%20Application%20Binary%20Interface%2032-Bit%20Implementation%20%5BPPCEABI%5D.pdf#page=12

## Discrepancies

### DRD-FORMATSTRING-CPP-001 (OPEN)

- Source file: `clang/lib/AST/FormatString.cpp` (with `PrintfFormatString.cpp`, `clang/include/clang/AST/FormatString.h`).
- Units: `parseLengthModifier`, `hasValidLengthModifier`, `hasStandardConversionSpecifier`, `ConversionSpecifier::toString`, `ArgType::matchesType`.
- Affected behavior: printf conversion tokens %hr %r %lr %hR %R %lR for SPE fixed-point data.
- Applicability: e200 cores that implement the SPE APU, with a C library that implements the SPE programming model tokens. No core is selected by this file.
- Current implementation: Clang treats %r/%R as ISO/IEC TR 18037 fract conversions (`rArg`/`RArg`), valid only with `-ffixed-point`, and expects `_Fract` argument types (`h`/`l` select short/long fract). Without `-ffixed-point`, `%r` is the FreeBSD kernel `%r` only on FreeBSD-kernel format kinds, otherwise invalid, so `-Wformat` warns.
- Expected (per both manuals): the tokens take integer bit patterns of 16/32/64-bit signed or unsigned fixed point (manual examples pass `0x40000000` to `%r`), formatted like %f with default precision 6.
- NXP/Freescale reference: SPE2PIM Rev. 1.0-2, 4.3.2, Table 4-2, PDF p. 1075, printed p. 4-11.
- ST reference: PM0045 Doc ID 13881 Rev 3, 4.3.2, Table 248, PDF p. 303.
- Errata: NOT_ASSESSED.
- Potential failure mode: false `-Wformat` diagnostics or wrong suggested fix-its on SPE fixed-point printf calls; no code generation effect (format checking is diagnostic only).
- Downstream impact: diagnostics only; `-Werror=format` builds can fail on valid SPE programs.
- Existing verification: `clang/test/Sema/format-fixed-point.c` covers TR 18037 behavior only. No SPE-token test.
- Proposed action: decide whether e200 SPE targets should accept SPE PIM tokens; any change is a separate functional commit with tests. Not fixed here.
- Resolution: OPEN.

### DRD-FORMATSTRING-CPP-002 (OPEN, manual vs manual-internal)

- Source file/unit: none in code; recorded against `parseLengthModifier` (h/l before r).
- Behavior: both manuals' tables say %hr is 16-bit and %lr is 64-bit, but the examples print 0.5 from `printf("%lr", 0x4000)` (a 16-bit Q15 value) and `printf("%hr", 0x4000000000000000ull)` (a 64-bit Q63 value). The examples have h and l swapped relative to the table.
- NXP/Freescale: SPE2PIM Rev. 1.0-2, PDF p. 1075. ST: PM0045 Rev 3, PDF p. 303. Same text in both (common lineage).
- Current implementation: not affected (Clang does not implement the SPE tokens; see 001).
- Failure mode: a library or checker built from the examples would swap 16- and 64-bit widths.
- Proposed action: treat the table as normative pending an errata check; ask the reference owner. Resolution: OPEN.

## Verification gaps

- No ninja build and no llvm-lit run in this session (shared build dirs, by decision).
- `%wfN` on a powerpc EABI triple: `clang/test/Sema/format-strings-c23.c` runs only on x86_64-unknown-linux-gnu. No test checks that `%wf16d` maps to the e200 EABI `int_fast16_t`. SRS103 / STD036 acceptance for this path is unverified.
- No test exercises the SPE PIM fixed-point tokens (DRD-FORMATSTRING-CPP-001).
- Errata manuals not applied.
- llvm-tblgen: not applicable (C++ source).

## Open questions

- Should powerpc-*-eabi* targets with SPE accept the SPE PIM %r tokens without `-ffixed-point`?
- Which side of DRD-FORMATSTRING-CPP-002 (table or examples) is normative?

## Checker results

Recorded per unit below as commits land.

## Assessment counts

Recorded at the file checkpoint.
