# Double Reference note: compiler-rt/lib/builtins/CMakeLists.txt

Inventory: 1 unit (`unit-inventory.tsv` line 8984, phase 4, kind `file`, symbol `CMakeLists.txt`, discovery `FILE_IS_THE_UNIT`). Hand-written CMake, not generated. Comment syntax `#`.

`reqs/trace/file_register.tsv` row 59: `required`, SRS133, "Adds the register save and restore functions to the runtime library build."

The e200 change in this file (commit 828a34cc6b29): `powerpc_SOURCES` gains `ppc/restgpr.S` and `ppc/savegpr.S` (`# Implements: SRS133`), and `powerpcspe_SOURCES` becomes `${powerpc_SOURCES}` instead of `${GENERIC_SOURCES}`.

## Progress cursor

Last committed unit: none (note created before the header commit).

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | Power Architecture 32-bit ABI Supplement 1.0 - Embedded, `abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` | 1.3, April 19, 2011 (manifest DR-ab1b2707627b; Freescale Semiconductor and IBM) | 49 | 41 | 3.3.4 Register Saving and Restoring Functions: footprint reduction; non-standard calling convention; must be linked statically |
| NXP/Freescale | same | same | 50, 51 | 42, 43 | 32-bit save/restore of rm..r31; r11 = backchain address; higher-numbered registers at higher addresses; ATR-SPE 64-bit and CTR variants; Table 3-33 |
| NXP/Freescale | same | same | 52 | 44 | 3.3.4.1 names: `_savegpr_m`, `_savegpr_m_g`, `_restgpr_m`; ATR-SPE `_save32gpr_m`, `_save64gpr_m`, `_save64gpr_ctr_m` |
| NXP/Freescale | same | same | 99 | 91 | 6.1.2 qualifiers `_g`, `_x`, `_t`, `_ctr` |
| STMicroelectronics | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | DocID13694 Rev 2, May 2015 (manifest DR-8801739d7de6) | 774 | 774 | `e_stmw` (VLE): stores GPR(rS)..GPR(31) at increasing addresses; EA multiple of 4 |
| STMicroelectronics (searched) | RM0004 full text, UM0438 VLE PIM full text | - | all pages | - | no `_savegpr`/`_restgpr`/save-restore function text; not cited |
| NXP/Freescale (searched) | PPCEABI | - | all pages | - | no `_savegpr`/`_restgpr` text |

Both cited blobs at e200_references 7855265b are identical to the gitlink 4e22b1b1 blobs (`git ls-tree` compared: ABI 4f841880, RM0004 a5046456).

Assessment: IMPLEMENTATION_DERIVED. The PowerPC rows follow ABI 3.3.4; the source list itself is compiler-rt design; ST defines only the in-line `e_stmw` alternative.

## Discrepancies

### DRD-BUILTINS-CMAKELISTS-001: SPE and GOT save/restore families not built

- Source file: `compiler-rt/lib/builtins/CMakeLists.txt`
- Unit: `powerpc_SOURCES`, `powerpcspe_SOURCES` (file unit)
- Affected architectural behavior: ABI register saving and restoring functions.
- Exact processor applicability: powerpc and powerpcspe builtins (e200 with SPE/EFP, e.g. e200z4251n3 hard-float EFP).
- Current implementation: builds `_savegpr_m`, `_restgpr_m`, `_restgpr_m_x`, `_restgpr_m_t` (m = 14..31) for both powerpc and powerpcspe.
- Expected implementation (ABI 3.3.4.1, PDF p. 52): the ABI also names `_savegpr_m_g` (GOT) and, under ATR-SPE, `_save32gpr_m`, `_save64gpr_m`, `_save64gpr_ctr_m` and their restore and `_g`/`_x`/`_t` forms. Whether this toolchain needs them depends on what the code generator emits.
- NXP/Freescale reference: ABI Supplement 1.0 Embedded, 3.3.4.1, PDF p. 52 (printed 44).
- STMicroelectronics reference: none defines the functions; RM0004 `e_stmw` PDF p. 774 is the in-line alternative.
- Relevant errata: N/A.
- Potential failure mode: an object built by another compiler (e.g. GCC `-Os` with SPE) that calls `_save64gpr_m` or `_savegpr_m_g` fails to link against this library.
- Potential downstream impact: link failure only; no silent ABI corruption, since the symbol is absent.
- Existing verification coverage: none in this session. `grep` of `llvm/lib/Target/PowerPC/*.cpp` found no reference to `_savegpr`/`_restgpr`/`_save32gpr`/`_save64gpr`, so LLVM-generated code does not call any of them; SRS133 ("functions compiler-generated code can call") is therefore not violated by LLVM's own output.
- Proposed corrective action: none in code. Decide in `reqs/` whether the IRS runtime interface includes the SPE and GOT families (mixed GCC/LLVM linking).
- Resolution status: OPEN (informational).

## Verification gaps

- `double_reference_check.py --comment-only` handles only `//` comments; on this `#` file it reports `non-comment tokens differ (2399 vs 2775)`, rc 1 (real output). Substitute check: lines not starting with `#` are identical to HEAD (`diff` of `grep -v '^\s*#'`), and every added diff line starts with `#`.
- `validate_block` (run on the header with `#` mapped to `//`): all labels, vocabulary and UIDs pass; it reports 3 "reference path is not in the manifest or the tree" errors because `PDF_RE` matches `e200_references/blob/<sha>/...` inside the GitHub URLs. Checker artifact, affects every header with the required links.
- SRS134 (VLE-only library built for e200z4251n3) is not enforced by this file; `savegpr.S`/`restgpr.S` select VLE mnemonics by `__VLE__`; the flags come from the runtime build configuration (not read here).
- No cmake configure, ninja build or lit test run (no builds by decision). llvm-tblgen does not apply.
- Errata manuals not applied (ABI/build list; no silicon errata).

## Open questions

- Should the upstream remainder of the file (other architectures) have units? The inventory has one file unit only.

## Checker results

(filled in at the checkpoint)
