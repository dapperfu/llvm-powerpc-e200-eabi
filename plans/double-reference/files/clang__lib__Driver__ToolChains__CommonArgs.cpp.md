# Double Reference note: clang/lib/Driver/ToolChains/CommonArgs.cpp

Inventory: 105 units (`unit-inventory.tsv`, phase 4, kind `function`). `reqs/trace/file_register.tsv` row 302: `required`, IRS036 ("Defaults to DWARF 4 for the e200z4251n3"). The only e200 code in this file relative to merge-base a008915c99be is the IRS036 block in `getDwarfVersion` (6 added lines, already carrying `// Implements: IRS036`). The other units are inherited upstream Clang driver code.

## Progress cursor

Last committed unit: none. 0 of 105 units documented. The session stopped at its usage limit after the reference reading and before the first header. Resume at unit 1 (`parseOffloadJobs`, line 69).

## Insertion points (original line numbers at HEAD before any header)

The inventory line is the first line of the definition, except for these units, whose return type sits on the line before. The header goes above that line: `getFramePointerKind` 237, `unifyTargetFeatures` 424, `collectSanitizerRuntimes` 1708, `ParsePICArgs` 2148 (below its existing `///` block), `getAMDGPUCodeObjectArgument` 2776, `renderComplexRangeOption` 3435.

Inventory row 1671 `bool` is a text-scan artifact. It is the `llvm::function_ref<bool(...)>` parameter of `hostNeedsOffloadRt`, not a unit. Proposed gap: covered by the `hostNeedsOffloadRt` (1669) header.

## References opened (pdftotext -layout, read in this session)

All files are byte-identical at e200_references 7855265b and gitlink 4e22b1b1 (checked with `git rev-parse` blob ids). URL base: `https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/<path>#page=N`.

| Group | Side | Document | PDF p. | Printed | Content |
|---|---|---|---|---|---|
| GEN | NXP | PPCEABI (Freescale; footer "Version 1.0"; manifest revision UNKNOWN) | 8 | 1 | Ch. 1 Introduction: system interface for embedded 32-bit PowerPC programs |
| LINK | NXP | PPCEABI | 11 | 4 | SVR4 execution support: no requirements for dynamic linking, GOT, PLT, shared objects |
| FRAME | NXP | PPCEABI | 13 | 6 | Stack Frame: GPR1 keeps 8-byte alignment; no frame-pointer register named |
| DEBUG | NXP | PPCEABI | 16 | 9 | DWARF Definition: DWARF 1.1.0 or 2.0.0; SVR4 register numbers |
| SECT | NXP | PPCEABI | 18 | 11 | Special sections .sdata2/.sbss2, 64 KB, _SDA2_BASE_ |
| LIBS | NXP | PPCEABI | 27 | 20 | Ch. 6 Libraries: SVR4 routine names keep the SVR4 interface |
| CPU | NXP | e200z4RM Rev. 0, 10/2009 | 43 | 1-1 | 1.1 Overview: dual-issue 32-bit, no Power ISA FP in hardware, embedded FP and SPE |
| ATOM | NXP | EREF 2.0 Rev. 0, 09/2011 | 243 | 4-35 | Table 4-16 load-and-reserve / store-conditional |
| FP/VEC | NXP | SPEPEM Rev. 0, 01/2008 | 49 | 3-11 | 3.3 Embedded FP categories; scalar SP in 32-bit GPRs |
| ALIGN | NXP | VLEPEM Rev. 0, 07/2007 | 109 | A-1 | VLE instructions 2 or 4 bytes, halfword-aligned |
| GEN/LIBS | ST | RM0004 DocID13694 Rev 2, May 2015 | 26 | 26/1025 | 1.1.2 Organization of the manual |
| FRAME/FP | ST | RM0004 | 47 | 47/1025 | 3.2 32 GPRs; embedded FP APUs use GPRs, not FPRs |
| DEBUG | ST | RM0004 | 109 | 109/1025 | 3.13 Debug registers, for debug tools |
| FP | ST | RM0004 | 120 | 120/1025 | 3.14.1 SPEFSCR |
| ATOM | ST | RM0004 | 608 | 608/1025 | lwarx |
| CPU/VEC | ST | UM0434 Rev 2 | 24 | 25/391 | e200z3 overview: SPE and embedded FP in 64-bit GPRs, VLE APU |
| ALIGN/FRAME | ST | UM0438 Rev 1, July 2007 | 12 | 12/50 | 2 ABI: VLE ABI extends the e500 ABI; VLE is selected per page |
| LINK/SECT | ST | UM0438 | 13 | 13/50 | VLE relocation types; .PPC.EMB.apuinfo |

None of these pages defines a Clang driver function. Planned assessments: N/A for host-only or other-target units (offload, sanitizers, AMDGPU, x86, AArch64 outline atomics, remarks, and so on); IMPLEMENTATION_DERIVED for units with a PowerPC path (frame pointer, getCPUName, getTargetFeatures, getLDMOption, ParsePICArgs, section flags, ParseFunctionAlignment, addMCModel, runtime libraries); OTHER_AUTHORITY (IRS036) for getDwarfVersion.

## Discrepancies

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-COMMONARGS-CPP-001 (manual vs requirement and code)

- Unit: `getDwarfVersion`. Applicability: e200z4251n3 (and `-mcpu=mpc5744p`).
- Current: default DWARF 4 (IRS036); other e200 cores get the toolchain default, 5.
- NXP: PPCEABI PDF p. 16 (printed 9): an EABI application that uses a debug format shall use DWARF 1.1.0 or 2.0.0.
- ST: RM0004 PDF p. 109 does not define a debug format.
- Failure mode: EABI-strict consumers that expect DWARF 2 may not read the output. Corrective action: a requirement decision (SSS/IRS), not a code fix. Status: OPEN.

### DRD-CLANG-LIB-DRIVER-TOOLCHAINS-COMMONARGS-CPP-002 (requirement vs code)

- Unit: `getDwarfVersion`. IRS036 says the compiler SHALL default to DWARF 4. The IRS001 scope also covers e200z425n3, e200z4204n3, e200z210n3, e200z760 and e200z759n3.
- Observed: `build-deb/bin/clang` and `build-e200/bin/clang -### -c -g --target=powerpc-unknown-eabi -mcpu=<cpu>` gave `-dwarf-version=4` only for e200z4251n3. The other five cores gave 5. build-sco, build-spe and build-vlebase gave 5 for every core. The build revisions of these binaries were not checked against HEAD.
- Test `clang/test/Driver/ppc-e200-dwarf-version.c` checks e200z4251n3 and mpc5744p only. Status: OPEN (could be "not a defect" if IRS036 is meant for the MPC5744P only).

## Checker observation

In full mode, `double_reference_check.py` runs `PDF_RE` (`e200_references/.+?\.pdf`) over References. That pattern also matches the GitHub URL (`.../e200_references/blob/<sha>/...pdf`), so a block that carries the required links would be flagged "not in the manifest or the tree". `--comment-only` mode does not validate blocks. The first token after `Reference Assessment:` and after `Errata:` must stand alone (for example `N/A`, not `N/A.`).

## Verification gaps

- No header committed yet, so no comment-only check has run for this file.
- No llvm-lit run. No ninja build (by decision).
- Errata not applied.
