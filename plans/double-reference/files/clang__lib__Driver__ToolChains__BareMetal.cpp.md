# Double Reference note: clang/lib/Driver/ToolChains/BareMetal.cpp

Inventory: 29 units (`unit-inventory.tsv`, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`), in source order:

| # | Line at HEAD before this work | Symbol |
|---|---|---|
| 1 | 32 | isRISCVBareMetal |
| 2 | 46 | isPPCBareMetal |
| 3 | 52 | isX86BareMetal |
| 4 | 58 | isLoongArchBareMetal |
| 5 | 64 | isCSKYBareMetal |
| 6 | 68 | findRISCVMultilibs |
| 7 | 132 | computeClangRuntimesSysRoot |
| 8 | 149 | BareMetal::initGCCInstallation |
| 9 | 163 | detectGCCToolchainAdjacent |
| 10 | 179 | BareMetal::computeSysRoot |
| 11 | 209 | BareMetal::getCompilerRTPath |
| 12 | 219 | addMultilibsFilePaths |
| 13 | 232 | BareMetal::BareMetal (constructor) |
| 14 | 234 | Generic_ELF (base-class initializer of unit 13) |
| 15 | 281 | BareMetal::findMultilibs |
| 16 | 297 | BareMetal::handlesTarget |
| 17 | 304 | BareMetal::buildLinker |
| 18 | 308 | BareMetal::buildStaticLibTool |
| 19 | 312 | BareMetal::GetDefaultCXXStdlibType |
| 20 | 322 | BareMetal::getDefaultLinker |
| 21 | 328 | BareMetal::GetDefaultRuntimeLibType |
| 22 | 337 | BareMetal::GetUnwindLibType |
| 23 | 344 | BareMetal::AddClangSystemIncludeArgs |
| 24 | 393 | BareMetal::addClangTargetOptions |
| 25 | 399 | BareMetal::addLibStdCxxIncludePaths |
| 26 | 412 | BareMetal::AddClangCXXStdlibIncludeArgs |
| 27 | 512 | baremetal::StaticLibTool::ConstructJob |
| 28 | 558 | baremetal::Linker::ConstructJob |
| 29 | 704 | BareMetal::getSupportedSanitizers |

The file is upstream Clang, hand-written, not generated. The branch change in it is the PowerPC EABI classification (`isPPCBareMetal`) and the `ld.lld` default linker (`getDefaultLinker`, already tagged `Implements: SRS106`).

## Progress cursor

Last committed unit: none yet (note created).

## Requirements found

- `reqs/trace/file_register.tsv` row 44 and `reqs/trace/admission_plan.tsv` row 31 admit the file under SRS106 ("For the MPC5744P the compiler driver SHALL use the toolchain's own assembler, linker and runtime library by default, and SHALL NOT search for or invoke components of another toolchain.").
- STD041 (driver self-containment) has SRS106 as parent. `clang/test/Driver/ppc-e200-baremetal.c` carries `Verifies: SRS106`.
- `getDefaultLinker` carries the only existing `Implements: SRS106` tag. No other unit gains a tag in this campaign; documentation commits use `Requirements: - None`.

## References opened

Read with `pdftotext -layout -f N -l N` into the session scratchpad. Links pin e200_references commit 7855265b0cd8; `git diff` between the gitlink 4e22b1b1 and 7855265b for both files is empty.

| Key | Side | Document | Revision | PDF page | Printed page | Content |
|---|---|---|---|---|---|---|
| N1 | NXP/Freescale | PPCEABI, `abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` | Version 1.0, Initial Release 01/10/95 (title page; © 1995 Motorola; Freescale-distributed; IBM contact also named). Manifest still says UNKNOWN. | 8 | 1 | Ch. 1 Introduction and Overview: EABI for embedded 32-bit PowerPC implementations; "shall"/"may" terminology |
| N3 | NXP/Freescale | PPCEABI | same | 10 | 3 | Ch. 2 Software Installation: no required media, software format, or layout of files |
| N4 | NXP/Freescale | PPCEABI | same | 11 | 4 | Ch. 3 SVR4 ABI Execution Support: base conformance has no requirements on dynamic linking, GOT, PLT, shared objects (EXTENDED adds them) |
| N10 | NXP/Freescale | PPCEABI | same | 17 | 10 | Ch. 4 Object File Processing: static linker accepts EABI and SVR4 relocatable objects and produces EABI objects; e_flags EF_PPC_EMB 0x80000000 |
| N19 | NXP/Freescale | PPCEABI | same | 26 | 19 | Ch. 5: no program loading requirements, no program interpreter requirements |
| N20 | NXP/Freescale | PPCEABI | same | 27 | 20 | Ch. 6 Libraries: SVR4 library routines; libsys 16-byte float routines table |
| S11 | STMicroelectronics | UM0438, `instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | Rev 1, July 2007 | 11 | 11 | 1 Overview, 1.1 ABI: VLE extends the PowerPC ABIs; VLE instructions only in big-endian mode; refer to the e500 ABI otherwise |
| S12 | STMicroelectronics | UM0438 | same | 12 | 12 | 2 ABI, 2.1 instruction and data representation, 2.2 ELF object files: VLE and Book E code in separate ELF sections |
| S15 | STMicroelectronics | UM0438 | same | 15 | 15 | 2.2.2 SHF_PPC_VLE / PF_PPC_VLE; the linker keeps VLE sections in separate output sections; 2.2.3 relocation types begin |

Neither manufacturer defines a compiler driver, a sysroot, multilib layout, include search order, or sanitizer set. For those units the pages above are the closest sections and the headers say so.

## Discrepancies

### DRD-BAREMETAL-CPP-001

- Source file: clang/lib/Driver/ToolChains/BareMetal.cpp
- Unit: isPPCBareMetal
- Affected behavior: which triples are treated as PowerPC EABI bare metal.
- Processor applicability: all e200 cores (MPC5744P e200z4251n3 is the SRS106 target).
- Current implementation: `Triple.isPPC()` accepts powerpc, powerpcle, powerpc64 and powerpc64le with OS unknown and environment EABI.
- Expected implementation per references: PPCEABI N1 defines the EABI for embedded 32-bit implementations only. UM0438 S11 says VLE instructions are supported only in big-endian mode. Neither defines a 64-bit or little-endian EABI.
- NXP/Freescale reference: N1. STMicroelectronics reference: S11.
- Relevant errata: NOT_ASSESSED.
- Potential failure mode: a 64-bit or little-endian "eabi" triple gets the bare-metal driver with ld.lld and compiler-rt although no cited ABI document governs it. For the e200 target (`powerpc-unknown-eabi`) there is no failure.
- Downstream impact: none on the MPC5744P triple; upstream tests in `clang/test/Driver/baremetal.cpp` cover the other three triples.
- Existing verification: `clang/test/Driver/baremetal.cpp` RUN lines for powerpc, powerpc64, powerpcle, powerpc64le -unknown-eabi; `clang/test/Driver/ppc-e200-baremetal.c`. Not run in this session.
- Proposed corrective action: none in code; the wider triple set is upstream behaviour. The requirements owner may record that only `powerpc-unknown-eabi` is qualified.
- Resolution status: OPEN (observation).

### DRD-BAREMETAL-CPP-002

- Source file: clang/lib/Driver/ToolChains/BareMetal.cpp
- Units: detectGCCToolchainAdjacent, BareMetal::computeSysRoot, BareMetal::getCompilerRTPath, BareMetal::BareMetal, baremetal::Linker::ConstructJob (and initGCCInstallation when `--gcc-toolchain`/`--gcc-install-dir` is given).
- Affected behavior: SRS106 "SHALL NOT search for or invoke components of another toolchain".
- Processor applicability: MPC5744P (`powerpc-unknown-eabi`).
- Current implementation: for every bare-metal triple, including PowerPC EABI, the driver tests whether `<clang bin>/../<triple>/lib/crt0.o` exists. If it does, the sysroot becomes `<clang bin>/../<triple>`, compiler-rt is looked up in the resource dir, and the link line adds crtbegin/crtend objects and `-lgloss`. With `--gcc-toolchain`/`--gcc-install-dir`, GCC install paths and its `bin` directories are added to the file and program paths.
- Expected implementation per SRS106: no search for another toolchain's components by default. The manuals (N3, S12) do not define any layout; this is a requirement-vs-code question, not a manual-vs-code one.
- NXP/Freescale reference: N3 (no required file layout). STMicroelectronics reference: S12 (closest; does not define this).
- Relevant errata: N/A.
- Potential failure mode: a GNU toolchain installed in the same prefix as clang silently changes the sysroot, crt objects and libraries on the link line (`-lgloss`), so the link uses another toolchain's components.
- Downstream impact: wrong startup code or libraries in the linked image; SRS106 acceptance (STD041) could pass on a host that lacks the adjacent tree and fail on one that has it.
- Existing verification: `clang/test/Driver/ppc-e200-baremetal.c` checks no `gcc`/`powerpc-eabivle-` names with a default install, but does not create an adjacent `<triple>/lib/crt0.o` tree. Not run in this session.
- Proposed corrective action: separate change, if the requirements owner agrees: skip `detectGCCToolchainAdjacent` for `isPPCBareMetal` triples, and add a test with an adjacent crt0.o tree.
- Resolution status: OPEN.

## Verification gaps

- No `llvm-lit` run in this session (no ninja build by coordinator decision). Tests named in headers were not executed.
- Unit 14 `Generic_ELF` is the base-class mem-initializer of the constructor (unit 13), not a separate definition. A comment cannot be placed above it without splitting the constructor declarator. Covered by the unit 13 header; listed here as a gap.
- Whether ld.lld really implements the PPCEABI static-linker requirements (N10) and the UM0438 VLE section rule (S15) is not verified here; that belongs to `lld/ELF/Arch/PPC.cpp`.
- Whether compiler-rt provides the PPCEABI Chapter 6 library routines is not verified here.
- Errata: NOT_ASSESSED / N/A, no errata manual applied.
- llvm-tblgen: not applicable (C++ source).

## Open questions

- DRD-BAREMETAL-CPP-002: does SRS106 forbid the adjacent-GCC probe, or only a default search of PATH? The STD041 acceptance wording ("another cross toolchain on the search path") is narrower than the SRS106 statement.
- The manifest lists PPCEABI revision/date as UNKNOWN; the title page (PDF p. 2) reads "Version 1.0, Initial Release, 01/10/95". The coordinator may update the manifest.

## Checker results

To be filled per unit commit.

## Assessment counts

To be filled at the file checkpoint.
