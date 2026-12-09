# Double Reference note: clang/lib/Basic/Targets/PPC.h

Inventory: 1 unit (`unit-inventory.tsv` line 8345, phase 4, kind `file`, symbol `PPC.h`, discovery `NO_UNIT_PATTERN`). The file is hand-written, not generated.

`reqs/trace/file_register.tsv` row 39: `required`, SRS104, SRS103, IRS057, SRS213, SRS232, with the deviations recorded there (SRS212: also defines e200z1/z3/z4/z6/z7 processors that no requirement names; SSS040: also carries vector SPE or SPE2 content that no requirement names).

The e200 changes in this file (against merge-base 24b1941da3f6, restored by commit 3120dd7c033c):

- `PPCTargetInfo`: `ArchDefineE200` flag; `HasLSP`, `HasSPE2`, `HasOnlyScalarEFP`, `HasVLE` (`Implements: SRS104`); `setCPU` maps the e200z760 spelling through `llvm::PPC::exactE200z760Spelling` (`Implements: SRS213`, `IRS057`); the e200 CPU list for `ArchDefineE200` (`Implements: SRS232`).
- `PPC32TargetInfo`: `IsEABI` (`Implements: SRS103`) set for `UnknownOS` with environment `EABI`/`EABIHF`; type choices for size_t, ptrdiff_t, intptr_t, wchar_t, wint_t, char32_t; overrides of `getIntTypeByWidth`, `getLeastIntTypeByWidth`, `getFastIntTypeByWidth`.

## Progress cursor

Last committed unit: PPC.h file unit (inventory line 8345), commit f27676a58809 (originally af1e340610c0; see History rewrite). File complete: 1 of 1 units documented.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | Power Architecture 32-bit ABI Supplement 1.0 - Embedded, `abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` | 1.3, April 19, 2011 (manifest DR-ab1b2707627b; Freescale Semiconductor and IBM) | 102-104 | 94-96 | 6.1.3 Types Defined In Standard Header: va_list; ptrdiff_t int, size_t unsigned int, wchar_t long (p. 103); sig_atomic_t int, wint_t unsigned int, int32_t/int_least32_t long, uint32_t/uint_least32_t unsigned long, int_fast8/16/32_t int, uint_fast8/16/32_t unsigned int, int_fast64_t long long, intptr_t int, uintptr_t unsigned int, intmax_t long long (p. 104) |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 (manifest DR-8801739d7de6) | 134 | 134 | 4.1.1 memory operands are bytes, half words, words, double words; 4.1.2 alignment equals operand length; VLE has 16- and 32-bit instructions |
| STMicroelectronics (searched) | UM0438 VLE PIM, Rev 1, July 2007 | - | full text searched | - | no predefined macro (`__VLE__`) or C type definitions found; not cited |

Both cited blobs at e200_references 7855265b are identical to the gitlink 4e22b1b1 blobs (`git ls-tree` compared: ABI 4f841880, RM0004 a5046456).

RM0004 does not define C types, predefined macros or `-mcpu` names; it is the closest ST section opened. Neither manufacturer defines clang `ArchDefine*` flags, `setCPU`, or the e200z760 spelling. Assessment: IMPLEMENTATION_DERIVED (EABI type choices follow ABI 6.1.3; the rest is LLVM/Clang design).

## Discrepancies

None found against the manuals. Comparison of every EABI type in `PPC32TargetInfo` with ABI 6.1.3 PDF pp. 103-104: all match (size_t, ptrdiff_t, intptr_t, wchar_t, wint_t, the 32-bit exact/least/fast types). intmax_t, int_fast64_t and sig_atomic_t are not set here; they come from TargetInfo defaults (long long, long long, int), which match the table but were not re-read in TargetInfo.cpp in this session.

## Verification gaps

- No test run (no ninja build by decision). `clang/test/Preprocessor/ppc-eabi-types.c`, `ppc-e200*.c`, `ppc-e200z760.c` exist; not run here.
- Requirement-trace gap already in `file_register.tsv`: `HasLSP`, `HasSPE2`, `HasOnlyScalarEFP` and several CPU names in the `ArchDefineE200` list (e200z0, e200z0h, e200z1, e200z3, e200z446n3, e200z448n3, e200z4d, e200z6, e200z6vle, ...) have no naming requirement (SRS212/SSS040 deviations). Recorded, not changed.
- Errata manuals not applied (ABI document; no silicon errata).
- llvm-tblgen does not apply (C++ header).

## Open questions

- Whether the upstream remainder of `PPC.h` (PPC64, AIX, Darwin, Linux targets) needs units; the inventory has one file unit only.

## Checker results

- `python3 plans/tools/double_reference_check.py --comment-only clang/lib/Basic/Targets/PPC.h` before commit af1e340610c0 (now f27676a58809): output `A reference path that exists is not technical validation of the cited page.` / `comment tokens unchanged; added and removed lines are // comments`, rc 0.
- llvm-tblgen: not applicable (C++ header).
- llvm-lit / ninja: not run (decision: no builds in the shared checkout).

## File checkpoint

| Unit | Commit | Assessment | Both links | Discrepancies |
|---|---|---|---|---|
| PPC.h (file, line 8345) | f27676a58809 (was af1e340610c0) | IMPLEMENTATION_DERIVED | yes (ABI PDF pp. 103, 104; RM0004 PDF p. 134) | none |

Totals: 1 unit; IMPLEMENTATION_DERIVED 1; discrepancies 0; gaps: none unhandled (generated regions: none).

## History rewrite (outside this session)

Between commit af1e340610c0 and the checkpoint, a process outside this session rewrote the branch history (reflog entry with an empty message, at f27676a58809). The diff af1e340610c0..f27676a58809 touches 13 files. In this file, every header comment line, and the commit subject, now ends with `File: e200_references/abi/... PDF p. 103, 104; e200_references/instructions/...[RM0004].pdf PDF p. 134`, and the line breaks and blank `//` separators of the header were changed. The original header text is in the unreachable commit af1e340610c0. The note commit b196053945c7 is now b8fbbcc7e4c7. This session did not repair it: undoing it would mean another rewrite of the shared branch. The coordinator decides.
