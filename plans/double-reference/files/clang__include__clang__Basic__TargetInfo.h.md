# Double Reference note: clang/include/clang/Basic/TargetInfo.h

Inventory: 1 unit (`unit-inventory.tsv` line 4412, phase 4, kind `file`, symbol `TargetInfo.h`, discovery `NO_UNIT_PATTERN`). The file is hand-written, not generated.

`reqs/trace/file_register.tsv` row 31: `required`, SRS103. The e200 branch change in this file (against merge-base 24b1941da3f6) is the new virtual hook `TargetInfo::getFastIntTypeByWidth`, already marked `// Implements: SRS103` (commit 3120dd7c033c). The other diff hunk against that merge-base (`getVScaleRange` `const` map pointer) is upstream commit 36f1fd30c75d and is out of scope.

## Progress cursor

Last committed unit: TargetInfo.h file unit (inventory line 4412), commit a881e35f8dd1. File complete: 1 of 1 units documented.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | Power Architecture 32-bit ABI Supplement 1.0 - Embedded, `abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` | 1.3, April 19, 2011 (manifest DR-ab1b2707627b; authors Freescale, IBM, Green Hills, CodeSourcery, Eager Consulting, title page read) | 104 (section starts PDF 102) | 96 (section 6.1.3 starts 94) | 6.1.3 Types Defined In Standard Header: int_fast8/16/32_t are int, int_fast64_t is long long, uint_fast8/16/32_t unsigned int, uint_fast64_t unsigned long long; int_least32_t and int32_t are long |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 | 134 | 134 | 4.1.1 Data organization in memory: operands are bytes, half words, words, double words; 4.1.2 alignment equals operand length |

RM0004 does not define C types or `int_fastN_t`; it is the closest ST section opened (operand sizes and alignment). The ABI supplement defines the behaviour the PPC32 EABI override (`clang/lib/Basic/Targets/PPC.h`) implements through this hook. Assessment: IMPLEMENTATION_DERIVED (the base-class default is an LLVM design choice; the ABI value is supplied by the target override).

## Discrepancies

None found. Comparison: the base default (least-width type) gives int_fast8_t = signed char, which differs from the ABI table, but the PPC32 EABI target overrides the hook for widths <= 32 to int/unsigned int and falls back to the least-width type (long long) for 64, matching PDF p. 104. Not a defect in this file.

## Verification gaps

- No test run in this session (no ninja build by decision). `clang/test/Preprocessor/ppc-eabi-types.c` carries `Verifies: SRS103`; not run here.
- Errata manuals not applied (ABI document, no silicon errata).
- llvm-tblgen does not apply (C++ header).

## Open questions

- Whether the upstream remainder of `TargetInfo.h` (all other targets) needs units; the inventory has one file unit only.

## Checker results

- `python3 plans/tools/double_reference_check.py --comment-only clang/include/clang/Basic/TargetInfo.h` before commit a881e35f8dd1: `comment tokens unchanged; added and removed lines are // comments`, rc 0 (plus the standing line "A reference path that exists is not technical validation of the cited page.").
- Link blobs: `git ls-tree` at 7855265b and gitlink 4e22b1b1 give the same blob IDs for both cited PDFs (4f841880..., a5046456...).
- llvm-tblgen: not applicable.

## Assessment counts

IMPLEMENTATION_DERIVED: 1. Discrepancies: 0. Gaps: none of the inventory units left undocumented.
