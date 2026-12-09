# Double Reference note: clang/lib/Driver/ToolChains/Clang.cpp

Inventory: 91 rows in `unit-inventory.tsv` (phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written upstream Clang driver code with e200 changes. It contains no generated region.

`reqs/trace/file_register.tsv` row 46: `required`, IRS005, SRS107, SRS084, SRS150 ("Passes the target options, including the small data options, to the compiler."). Existing links in the file: `// Implements: IRS005` and `// Implements: SRS107` above `Clang::AddPPCTargetArgs`, `// Implements: SRS084` inside `RenderFloatingPointOptions`, and `// Implements: SRS150` inside `renderDebugOptions`. None of these is changed.

## Progress cursor

Last committed unit: none yet. Next unit: `CheckPreprocessingOptions` (inventory line 74).

## Inventory rows that are not separate units

- Line 103 `void`: the text scan matched `llvm::function_ref<void(const ToolChain &)> Work` in the parameter list of `forAllAssociatedToolChains`. That declaration's header covers it. It is not a function.
- Line 8815 `Tool`: the text scan matched the base-class initializer `: Tool("clang", "clang frontend", TC)` of the `Clang::Clang` constructor. The constructor's header covers it. It is not a function.

## References opened

All pages were extracted with `pdftotext -layout` and read in this session. Links are pinned to e200_references commit `7855265b0cd862649fb0209365733d0e4d4dcba9`. `git cat-file -e` confirmed each path exists at that commit.

| Set | Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|---|
| GEN | NXP/Freescale | PPCEABI, `abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` (Freescale Semiconductor, manifest DR-73c9ada0269e) | Version 1.0; date unknown in manifest | 8 | 1 | Chapter 1 Introduction and Overview: the EABI defines a system interface for compiled and assembled embedded application programs on 32-bit PowerPC implementations |
| GEN | ST | RM0004, `instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` (manifest DR-8801739d7de6) | DocID13694 Rev 2, May 2015 | 33 | 33/1025 | 2.1 Overview Book E and the EIS: Book E is a version of the PowerPC architecture intended for embedded processors |
| REG | NXP/Freescale | PPCEABI | Version 1.0 | 12 | 5 | Function Calling Sequence, Registers: GPR2 holds the base of .sdata2/.sbss2; GPR13 holds _SDA_BASE_ for .sdata/.sbss as in the SVR4 ABI. Same page: Fundamental Types changes only long double from SVR4 |
| REG | NXP/Freescale | PPCEABI | Version 1.0 | 18 | 11 | Special Sections .sdata2 and .sbss2; sum at most 64 KB; _SDA2_BASE_ within a signed 16-bit offset |
| REG | ST | RM0004 | DocID13694 Rev 2 | 46 | 46/1025 | 3.1 Register model overview: GPRs are the source and destination operands for most operations; Book E floating point uses FPRs |
| DBG | NXP/Freescale | PPCEABI | Version 1.0 | 16 | 9 | DWARF Definition: an EABI application that uses a debug format shall use DWARF 1.1.0 or 2.0.0; register numbering as in the SVR4 ABI |
| CHR | ST | RM0004 | DocID13694 Rev 2 | 292 | 292/1025 | 6.2.1.7.6 big-endian structure mapping with a char array; padding is determined by the compiler, not the architecture |
| FP | NXP/Freescale | SPEPEM, `instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf` (manifest DR-faf15bf2ed83) | Rev. 0, 01/2008 | 49 | 3-11 | 3.3 Embedded Floating-Point Instruction Set: vector single, scalar single, scalar double; scalar single uses 32-bit GPRs |
| FP | ST | UM0434, `cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` (manifest DR-85c63c30f5bf) | Rev 2 | 24 | footer 25/391 | e200z3 overview: SPE APU and embedded scalar/vector single-precision FP APUs use the GPRs; Book E FP instructions are not supported in hardware and trap for emulation |
| OTHER | Power.org | ATR-EABI, `abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` (Power.org PowerABI TSC; authors from IBM, Freescale, Green Hills, CodeSourcery) | Revision 1.0, April 19, 2011 | 15 | 7 | 3.1.2.2 Table 3-5 Fundamental Types: char is an unsigned byte |
| OTHER | Power.org | ATR-EABI | Revision 1.0 | 66 | 58 | 3.4 DWARF Definition: the ABI does not define a debug format; gives the DWARF register mapping |

## Discrepancies

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-CLANG-CPP-001 (manual vs code and requirement: DWARF version)

- Source file: clang/lib/Driver/ToolChains/Clang.cpp (with `tools::getDwarfVersion` in CommonArgs.cpp)
- Unit: `renderDebugOptions`, `RenderDebugEnablingArgs`
- Affected architectural behavior: DWARF version of the debug information
- Exact processor applicability: powerpc-*-eabi; DWARF 4 default for `-mcpu=e200z4251n3` (IRS036), toolchain default (DWARF 5) for other e200 CPUs
- Current implementation: `-dwarf-version=4` by default for e200z4251n3, `-dwarf-version=5` for other CPUs, any version on request with `-gdwarf-N`
- Expected implementation: PPCEABI Version 1.0, PDF p. 16, printed p. 9: "An EABI-conforming application that uses a debug format shall use either DWARF Version 1.1.0 or DWARF Version 2.0.0." ATR-EABI Revision 1.0 (2011, Power.org) lists DWARF Version 4 among its references and defines no required version. IRS036 requires DWARF 4 by default.
- NXP/Freescale reference: PPCEABI Version 1.0, PDF p. 16, printed p. 9
- STMicroelectronics reference: RM0004 DocID13694 Rev 2, PDF p. 33 (defines no debug format)
- Relevant errata: N/A
- Potential failure mode: a debugger or tool that accepts only the DWARF versions PPCEABI 1.0 names cannot read the output
- Potential downstream impact: debug tooling compatibility only; SRS150 requires code to be identical with and without -g
- Existing verification coverage: IRS036 tests (not run in this session)
- Proposed corrective action: none in code. Record that IRS036 deliberately supersedes the 1995 PPCEABI version list, or admit ATR-EABI as the governing ABI, through a requirement change
- Resolution status: OPEN

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-CLANG-CPP-002 (manual vs code: stack protector guard register)

- Source file: clang/lib/Driver/ToolChains/Clang.cpp
- Unit: `RenderSSPOptions`
- Affected architectural behavior: register used for the TLS stack protector guard on 32-bit PowerPC
- Exact processor applicability: all 32-bit PowerPC triples, including powerpc-*-eabi with e200 CPUs, only when `-mstack-protector-guard=tls` is given
- Current implementation: `-mstack-protector-guard-reg=` accepts only `r2` for PPC32
- Expected implementation: PPCEABI Version 1.0, PDF p. 12, printed p. 5: GPR2 "shall instead be dedicated to contain the base of the ELF sections named .sdata2 and .sbss2". On an EABI target, r2 is not a thread pointer
- NXP/Freescale reference: PPCEABI Version 1.0, PDF p. 12, printed p. 5
- STMicroelectronics reference: RM0004 DocID13694 Rev 2, PDF p. 46 (GPRs; no register convention)
- Relevant errata: N/A
- Potential failure mode: with `-mstack-protector-guard=tls` on an EABI target the guard is read at an offset from the small-data base, so the check compares against data, not a guard value
- Potential downstream impact: stack protector ineffective or false failures; default `-mstack-protector-guard` (global) is not affected
- Existing verification coverage: none found for powerpc-*-eabi
- Proposed corrective action: reject `-mstack-protector-guard=tls` for powerpc-*-eabi, or document it, in a separate change with a requirement
- Resolution status: OPEN

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-CLANG-CPP-003 (traceability: requirement satisfied without a link)

- Source file: clang/lib/Driver/ToolChains/Clang.cpp
- Unit: `isSignedCharDefault`, `RenderCharacterOptions`; also `renderDwarfFormat`, `renderDebugOptions` for IRS036
- Affected architectural behavior: plain char is unsigned by default (IRS028); 32-bit DWARF format (IRS036)
- Exact processor applicability: powerpc (big-endian 32-bit) triples
- Current implementation: `isSignedCharDefault` returns false for `ppc`, and `RenderCharacterOptions` passes `-fno-signed-char`. `renderDwarfFormat` rejects `-gdwarf64` on a 32-bit architecture. No `Implements: IRS028` or `Implements: IRS036` comment is in this file, and file_register.tsv row 46 does not list them
- Expected implementation: CLAUDE.md StrictDoc rule: the function that makes a requirement statement true carries `Implements: <UID>`
- NXP/Freescale reference: PPCEABI Version 1.0, PDF p. 12, printed p. 5 (defers char to the SVR4 ABI)
- STMicroelectronics reference: RM0004 DocID13694 Rev 2, PDF p. 292
- Relevant errata: N/A
- Potential failure mode: `git grep "Implements: IRS028"` does not find the driver default
- Potential downstream impact: traceability matrix incompleteness only
- Existing verification coverage: not checked in this session
- Proposed corrective action: add the links and file_register.tsv entries in a separate traceability commit, if the requirement owner agrees
- Resolution status: OPEN

## Verification gaps

- No test was run (no ninja build by decision). The tests for IRS005, SRS107, SRS084, SRS150, IRS028 and IRS036 were not run.
- Errata manuals were not applied (driver logic, no silicon behavior).
- llvm-tblgen does not apply (C++ source).
- The comment-only checker does not validate header blocks. Each block was also validated with `validate_block` from `plans/tools/double_reference_check.py`.

## Open questions

- `AddPPCTargetArgs` passes an unrecognized `-mabi=` value to cc1 as `-target-abi` with no driver diagnostic. SRS107 asks the driver to report an option it does not implement. Whether the backend error is enough was not checked.
- The checker's text scan treats a split declaration (`static void` on one line and the name on the next) as a unit whose preceding line is code. Headers placed above the whole declaration therefore may not lower the checker's undocumented count for `forAllAssociatedToolChains`, `shouldUseExceptionTablesForObjCExceptions`, `RenderDebugEnablingArgs`, `getCXX20NamedModuleOutputPath` and `renderDebugOptions`.

## Checker results

Recorded per commit in each commit message.
