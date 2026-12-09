# Double Reference note: clang/lib/Driver/ToolChains/Arch/PPC.h

Inventory: 1 unit (`unit-inventory.tsv` line 4, phase 4, kind `file`, symbol `PPC.h`, discovery `NO_UNIT_PATTERN`). The file is hand-written, not generated.

`reqs/trace/file_register.tsv` row 43: `required`, IRS004 ("Selects embedded or all-software floating point for the processor"). The declaration of `getPPCFloatABI` already carries `// Implements: IRS004`.

## Progress cursor

Last committed unit: `PPC.h` (file unit, commit a2060627ee94). File complete: 1 of 1 inventory units documented.

## References opened

| Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|
| NXP/Freescale | SPEPEM, `instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf` (Freescale Semiconductor; IBM also named on title page; manifest DR-faf15bf2ed83) | Rev. 0, 01/2008 | 49 | 3-11 | 3.3 Embedded Floating-Point Instruction Set: vector single, scalar single and scalar double categories; scalar single uses 32-bit GPRs |
| STMicroelectronics | UM0434, `cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` (manifest DR-85c63c30f5bf) | Rev 2, date not recorded in manifest | 24 | footer "25/391" | e200z3 overview: SPE APU plus embedded scalar and vector single-precision floating-point APUs using the GPRs; Book E floating-point instructions are not supported in hardware and trap for software emulation |

Neither page defines the Clang driver interface (`FloatABI`, `ReadGOTPtrMode`, `-mabi=` lookup, assembler mode, feature vector). They define the hardware the `Hard`/`Soft` choice maps onto. Assessment: IMPLEMENTATION_DERIVED.

## Discrepancies

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-ARCH-PPC-H-001 (code comment vs code)

- Source file: clang/lib/Driver/ToolChains/Arch/PPC.h
- Unit: file (namespace closing comments, line 49 before the header commit)
- Affected architectural behavior: none (comment text only)
- Exact processor applicability: all PowerPC targets
- Current implementation: the third closing brace says `// end namespace target`; the namespace opened is `tools`.
- Expected implementation: `// end namespace tools`.
- NXP/Freescale reference: N/A (not manual-defined)
- STMicroelectronics reference: N/A (not manual-defined)
- Relevant errata: N/A
- Potential failure mode: misleading comment; none at compile or run time.
- Potential downstream impact: none.
- Existing verification coverage: none needed.
- Proposed corrective action: correct the comment in a separate commit (upstream LLVM text; consider upstreaming).
- Resolution status: OPEN

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-ARCH-PPC-H-002 (traceability: declaration vs definition)

- Source file: clang/lib/Driver/ToolChains/Arch/PPC.h (with clang/lib/Driver/ToolChains/Arch/PPC.cpp)
- Unit: `getPPCFloatABI` declaration
- Affected architectural behavior: floating-point ABI selection (IRS004, SRS083, SRS221, IRS056)
- Exact processor applicability: e200 cores selected by `-mcpu`, including e200z210n3
- Current implementation: the header declaration carries `Implements: IRS004` only; the definition in PPC.cpp carries `Implements: IRS004` and `Implements: SRS083` above the function and `SRS221`/`IRS056` inside it.
- Expected implementation: CLAUDE.md StrictDoc rule: when declaration and definition both carry links they SHALL name the same UIDs. The header should name IRS004 and SRS083, or drop the link (definition carries it). `file_register.tsv` row 43 lists IRS004 only.
- NXP/Freescale reference: SPEPEM Rev. 0, PDF p. 49, printed 3-11
- STMicroelectronics reference: UM0434 Rev 2, PDF p. 24
- Relevant errata: N/A
- Potential failure mode: `git grep "Implements: SRS083"` misses the declaration; trace_check may report a mismatch.
- Potential downstream impact: traceability matrix incompleteness only; no code-generation effect.
- Existing verification coverage: not checked by trace tooling in this session.
- Proposed corrective action: align the header link with the definition in a separate traceability commit, with `file_register.tsv` row 43 updated in the same commit.
- Resolution status: OPEN

No discrepancy was found between the manuals and the declarations: both manuals describe single-precision embedded floating point in GPRs with no Book E FPU on e200, which matches a two-value Hard/Soft driver choice where Hard maps to embedded FP (implemented in PPC.cpp, not here).

## Verification gaps

- No test run in this session (no ninja build by decision). IRS004 is verified by STD tests in `reqs/std/STD001.sdoc` (parent IRS004); not run here.
- Errata manuals not applied (driver interface, no silicon behavior).
- llvm-tblgen does not apply (C++ header).

## Open questions

- Whether the four declarations (`hasPPCAbiArg`, `getPPCAsmModeForCPU`, `getPPCReadGOTPtrMode`, `getPPCTargetFeatures`) and two enums should be separate units; the inventory has one file unit only.

## Checker results

File checkpoint, 2026-12-08:

- `python3 plans/tools/double_reference_check.py --comment-only clang/lib/Driver/ToolChains/Arch/PPC.h` before commit a2060627ee94: exit 0, output
  `A reference path that exists is not technical validation of the cited page.` /
  `comment tokens unchanged; added and removed lines are // comments`
- llvm-tblgen: not applicable (C++ header).
- Assessment counts: IMPLEMENTATION_DERIVED 1; N/A 0; other 0.
- Gaps: none (no generated region in this file).
