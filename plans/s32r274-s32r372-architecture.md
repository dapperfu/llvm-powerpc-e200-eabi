# S32R274 and S32R372 architecture report

This is the engineering record for the LLVM/Clang CPU definitions of the NXP
S32R274 and S32R372. It is not a claim that every item in the development plan
is finished. Items that lack a normative local document stay open.

## 1. Exact cores

S32R274 Reference Manual, Rev. 4, 05/2018, chapter 13:

| Role | Core | Programmable image |
| --- | --- | --- |
| Main Core_0 | e200z4201n3 | Yes. This is the safety execution domain. |
| Checker Core_0s | e200z419 | No. Lockstep checker of Core_0. No I-cache, D-cache, or local memory. |
| Main Core_1 | e200z7260n3 | Yes. |
| Main Core_2 | e200z7260n3 | Yes. |

The device has four hardware cores and three independently compiled execution
domains. The checker executes the same instruction stream as Core_0. It is not
a `-mcpu` target.

The INTC source table once prints `e200z420n3 (Core_0)`. Chapter 13 and
chapter 14 name that core `e200z4201n3`. AN4802 Rev. 0 Table 2 uses
`e200z420n3` for a different part (MPC5744K). That spelling is rejected.
`e200z4201n3` is not `e200z4204n3`. `e200z7260n3` is not `e200z760`.

S32R372 is not in the local reference tree. The public S32R372 data sheet
Rev. 4, 08/2018, Table 1, lists two e200z7260 computation cores and no safety
core. Safety Manual S32R372SM Rev. 3.1, 08/2018, section 5.6.4, names each
performance core an e200z7260n3. `-mcpu=s32r372` therefore selects
`e200z7260n3`. That is an ISA alias. It does not copy the S32R274 memory map,
and the S32R274 scheduling model is what the CPU definition carries until
S32R372RM is available.

## 2. Reference inventory

| Document | Revision | Local path | What it supports |
| --- | --- | --- | --- |
| S32R274 Reference Manual | Rev. 4, 05/2018 | `reference/chips/S32R274/S32R274-Series-Reference-Manual-4.pdf` (same bytes as the copy under `e200_references/chips/`) | Device integration, chapters 13-15 and 20 for the cores, chapter 7 for BAM, chapter 45 for the SPT. PDF trailer and xref are broken. Text was recovered from compressed streams. Figures and the attached flash-block spreadsheet were not recovered. |
| Qorivva MPC57xx e200zx Core Differences | AN4802 Rev. 0, 10/2013 | `e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf` | Confirms the core names, GPR width, Book E = No, SPE2 on z7260, scalar versus vector floating point. |
| S32R372 data sheet | Rev. 4, 08/2018 | Not in the tree. Public NXP document. | Two identical computation cores, SPT 2.5, no integrated radar ADC, no waveform generator. |
| Safety Manual for S32R372 | S32R372SM Rev. 3.1, 08/2018 | Not in the tree. Public NXP document. | Section 5.6.4: each performance core is an e200z7260n3. |
| S32R372 Reference Manual | Rev. 3.2, 11/2018, as cited by the S32 SDK notes | Not local. NXP account gate. | Blocks the S32R372 memory map, peripheral register definitions, SPT 2.5 instruction set, and a device-specific scheduling chapter. |
| Standalone e200z7260 core reference | Not identified beyond the device manual | Not local | The core text used here is S32R274RM chapters 15 and 20. |
| Standalone e200z4201 core reference | Not identified beyond the device manual | Not local | The core text used here is S32R274RM chapter 14. |
| SPE2 / EFP programming references already used by the e200z760 definitions | Existing tree | Existing `PPCInstrSPE.td` and `PPCInstrSPE2.td` citations | Opcode bytes. This manual does not reprint a complete opcode map. |

No new opcode was invented from the broken PDF.

## 3. Compiler-visible configuration

Both programmable cores are VLE-only. Table 13-1 says Book E support is No.
`FeatureVLE` still implies `FeatureBookE` in this backend so that the VLE
shared-instruction filter can reject classic encodings (`addi` is rejected).
That implication is the existing mechanism. It does not mean the core
implements the classic Book E instruction encodings.

| Feature | e200z4201n3 | e200z7260n3 | Basis |
| --- | --- | --- | --- |
| VLE, dual issue, in-order | VERIFIED_EXISTING mechanism, new CPU | same | Table 13-1 |
| GPR file | 32-bit | 64-bit | Table 13-1 |
| SPE2 integer SIMD | NOT_SUPPORTED | Enabled by `FeatureSPE2` | Table 13-1. Chapter 20 is SPE version 2.1 and says it is backward compatible with SPE. |
| Scalar EFPU2 (`efs*`, including `efsmax` and `efssqrt`) | Enabled | Enabled | Chapter 14 Table 14-8 lists the scalar set. EFPU2 is on both columns of Table 13-1. |
| Vector single-precision (`evfs*`) | NOT_SUPPORTED on this CPU | Enabled with the existing EFPU2 vector predicates | Table 13-1 says both columns support scalar and vector single precision. The z4201 GPR file is 32-bit, chapter 14's timing list is the scalar `efs*` set, and the recovered text contains no `evfs` mnemonic. Vector forms stay off on z4201. On z7260 the 64-bit GPR file is what SPE2 and vector floating point use. |
| Double-precision `efd*` | NOT_SUPPORTED | NOT_SUPPORTED | Table 13-1 is single precision. `FeatureEFPU2` implies `FeatureSPFP`, which keeps `efd*` off. `fadd double` lowers to `__adddf3`. |
| `isel`, `msync`, `mpure`/`mpuwe`/`mpusync`, `se_dnh`, partword reservations, decorated storage | Enabled on both | Enabled on both | Described for both core chapters in the recovered manual. |
| `mftb`, volatile context `e_lmv`/`e_stmv`, LSP | NOT_SUPPORTED | NOT_SUPPORTED | Those mnemonics were not in the recovered core text. |
| Lockstep e200z419 | NOT_APPLICABLE as a compiler CPU | NOT_APPLICABLE | Chapter 13.1 |

`FeatureOnlyScalarEFP` is set on e200z4201n3 only. That is the existing
predicate that rejects `ev*` while leaving scalar `efs*` legal. It is not a
mask that makes this core pretend to be e200z4204n3. e200z4204n3 does not
enable EFPU2, so it rejects `efsmax`. e200z4201n3 accepts `efsmax` because
Table 14-8 lists it.

## 4. Instruction coverage

No new instruction encoding was added. The SPE, SPE2, and EFPU2 definitions
already in `PPCInstrSPE.td` and `PPCInstrSPE2.td` are selected by the new CPU
feature sets.

A text search of the recovered manual is a presence check, not an encoding
check. Spaces between PDF text runs are often missing, so adjacent mnemonics
were concatenated and a longest-match count under-counts split names.

| Check | Result |
| --- | --- |
| Chapter 14 scalar `efs*` names matched to TableGen | 32 names, one hit each, including `efsadd`, `efsmax`, `efssqrt`, `efsdiv` |
| `evfs` anywhere in the recovered manual | 0 |
| `efdadd` anywhere in the recovered manual | 0 |
| Chapter 20 longest-match against the SPE and SPE2 assembler strings | 521 of 1048 strings occurred as a contiguous substring. The other 527 include every `evfs*` and `efd*` string, plus integer SPE2 names that the smashed columns may have split. |
| New instruction definitions | 0 |
| Encodings re-derived from this manual | 0. Opcode bytes remain those already cited for the e200z760 and the SPE programming references. |

Chapter 20's own introduction says the signal processing engine is version
2.1, uses 64-bit GPRs, has an accumulator, and is backward compatible with
SPE. It does not reprint the opcode map. Treat a missing contiguous mnemonic
as an extraction limit, not as proof the instruction is absent, except for
`evfs` and `efd`, which do not occur even as fragments.

## 5. CPU selection

| Command | Result |
| --- | --- |
| `-mcpu=e200z4201n3` | S32R274 Core_0 |
| `-mcpu=e200z7260n3` | S32R274 Core_1 and Core_2, and each S32R372 computation core |
| `-mcpu=s32r372` | Rewrites to `e200z7260n3` |
| `-mcpu=s32r274` | Hard error. Names both programmable cores and says e200z419 is not a compiler target. |
| `-mcpu=e200z7260` | Hard error. The exact name is `e200z7260n3`. |
| `-mcpu=e200z4201` | Hard error. The exact name is `e200z4201n3`. |
| `-mcpu=e200z420` | Hard error. Lists `e200z4201n3` and `e200z4204n3`. |
| `-mcpu=e200z419` | Hard error. Lockstep checker. |
| `-mno-vle` on either new CPU | Hard error. Both cores are VLE-only. |
| `-mspe2` on `e200z4201n3` | Hard error. |
| `-mspe2` on `e200z7260n3` | Accepted. SPE2 is already part of that CPU. |

`e200z4` and `e200z7` remain ambiguous and now list the new exact names.

## 6. Scheduling

`PPCScheduleE200z4201.td` uses Table 13-1 and Tables 14-5, 14-6, and 14-8.

| Class | Latency recorded | Source |
| --- | --- | --- |
| Integer, compare, CR logical | 1 | Table 14-5 |
| Branch itinerary | 1 | Table 14-5 single-cycle lookahead case |
| Mispredict penalty | 3 | Table 14-5 worst-case mispredicted branch |
| Multiply | 2 | Table 14-5 |
| Divide | 14 | Table 14-5 upper end of the 4-14 blocking range |
| Load and store | 2 | Table 13-1 and Table 14-5 |
| Load/store multiple | 2 | Fixed part only. The manual's `2 + n/2` term is not a single itinerary. |
| Scalar floating-point add class | 2 | Table 14-8 |
| `efsdiv` | 13, blocking | Table 14-8 |
| `efssqrt` | 11, blocking | Table 14-8 |
| `se_isync` | 6 | Table 14-6 |
| Issue width | 2 | Table 13-1 |

`CompleteModel` is 0. Per-mnemonic rows in Tables 14-6 and 14-7 are not all
copied into itineraries. The class rows are.

`PPCScheduleE200z7260.td` does not reuse the e200z760 model. Section 13.4
says this core has a ten-stage pipeline with four execution stages. That
depth is not an instruction latency.

| Class | Latency recorded | Source |
| --- | --- | --- |
| Issue width | 2 | Table 13-1 and section 15.1 |
| Simple integer | 1 | Section 13.4, most integer operations are one clock |
| Load | 3 | Table 13-1 |
| Branch itinerary | 1 | Section 13.4 BTB-hit case. The same paragraph also says four clocks for a correctly predicted branch without quoting a mispredict penalty. No mispredict number is set. |
| Simple SPE integer and permute classes | 1 | Chapter 20 Tables 20-14 through 20-21 |
| Multiply, divide, SPE MAC, vector floating point | Not set | A reliable numeric table was not recovered. Table 15-4's title still says e200z425n3/e200z720n3. Those numbers were not used. |

These latencies are scheduling hints. They are not a worst-case execution-time
qualification.

## 7. ABI, ELF, and linker

No new relocation, data layout, or calling convention was added. Both CPUs use
the existing PowerPC VLE EABI path: GPR arguments, SPE/embedded floating point
in the GPRs, soft double, VLE instruction selection, and the existing LLD
relocation set. That path was not re-audited instruction by instruction for
this manual. Unsupported classic encodings are rejected by the VLE filter
rather than emitted.

## 8. Multicore images

The compilation model is one ELF per programmable core:

```
S32R274:  Core_0  -mcpu=e200z4201n3
          Core_1  -mcpu=e200z7260n3
          Core_2  -mcpu=e200z7260n3
S32R372:  Core_0  -mcpu=e200z7260n3   (or -mcpu=s32r372)
          Core_1  -mcpu=e200z7260n3
```

The checker does not get an ELF. Combining the ELFs into one flash image is
outside LLVM.

Chapter 7, Table 7-2, is a serial-download map, not a flash map:

| Entity | Address as printed |
| --- | --- |
| BAM ROM | 8 KB |
| BAM entry | 0xFFFF_C000 |
| RAM the BAM uses, which the download must not use | 0x4000_0000 through 0x4000_00FF |
| Downloaded code base | 0x4000_0100, 8-byte aligned |
| BAM exit | printed `0xFFFF_COCE` (the third digit is not a reliable hex glyph in the recovered text) |

The flash sector map is an attached spreadsheet that was not inside the PDF
streams. No per-core flash linker script is generated. Copying the MPC5748G
linker scripts would invent a memory map.

## 9. Signal Processing Toolbox

Chapter 45 describes a separate engine with its own use-oriented instruction
set. It is not an e200 extension. The CPU sees it as an AHB master (bulk
transfers) and a peripheral bus (configuration, status, start/stop, program
pointer, small constants). The feature list includes FFT lengths 8 through
4096, histogram, max and peak search, vector math, DMA, and MIPI CSI-2.

SPT opcodes are not represented as PowerPC instructions. A complete SPT
assembler is a separate toolchain. It needs an opcode reference this text
recovery did not produce, and S32R372 SPT 2.5 needs S32R372RM.

Public device-level differences, not an instruction-set diff:

| Item | S32R274 | S32R372 |
| --- | --- | --- |
| SPT generation | 2.0, from the data sheet comparison | 2.5 |
| Integrated radar ADC | Present | Absent |
| Waveform generator | Present | Absent |
| External radar ADC / MIPI CSI-2 | Present in chapter 45 | Present on the public data sheet |
| Safety core | e200z4201n3 plus e200z419 lockstep | None |

## 10. Device registers

This repository's e200 device work is CPU definitions, tests, and per-core
linker examples. There is no generator for a full peripheral header set.
Producing SIUL2, INTC, flash, SPT, and the rest of the module list from the
smashed PDF text would invent offsets. That work stays blocked until the
manual can be read as a register reference, and until S32R372RM exists for
the second device. Identical module names are not assumed to share a layout.

## 11. Tests

New tests:

- `llvm/test/MC/PowerPC/s32r-cpu.s`
- `clang/test/Driver/s32r-cpu.c`
- `llvm/test/CodeGen/PowerPC/s32r-cores.ll`

The ambiguous-CPU notes and the invalid-CPU list name the new cores. Those
expectations are in `clang/test/Driver/ppc-e200-ambiguous.c`,
`llvm/test/MC/PowerPC/e200-ambiguous.s`, and
`clang/test/Misc/target-invalid-cpu-note/powerpc.c`.

`build-deb` is a Release build with `LLVM_INCLUDE_TESTS` off, so `check-llvm`,
`check-clang`, and `check-lld` are not targets. The new checks were run by
hand with `build-deb/bin` and FileCheck from LLVM 18.

| Run | Result |
| --- | --- |
| `s32r-cpu.s` (18 invocations: chip error, short names, checker, VLE rejection, `efsadd`, `efsmax`, `efdadd` rejected, `evaddw` rejected on z4201 and accepted on z7260 and `s32r372`) | 18 passed |
| `s32r-cores.ll` on `e200z7260n3`, `e200z4201n3`, and `s32r372` | 3 passed. `se_blr`, `efsadd 3, 3, 4`, `bl __adddf3` |
| `s32r-cpu.c` driver checks, including `-mno-vle` on both cores and `-mspe2` rejected on z4201 | 9 passed |
| Family notes for `-mcpu=e200z4` and `-mcpu=e200z7` in clang and llvm-mc | 4 passed |
| Invalid CPU note (`powerpc.c`) | 1 passed |
| Failed | 0 |
| `check-llvm`, `check-clang`, `check-lld` | Not run |

`efsadd` encoding from `llvm-mc` is `0x106322c0`. Clang `-O2` emits those
bytes. `-O0`, `-O1`, `-O2`, `-O3`, `-Os`, and `-Oz` for both CPUs emit VLE
integer code and that `efsadd` encoding. `-flto` emits LLVM bitcode and was
not linked. `R_PPC_VLE_REL24` against `__adddf3` resolves with `ld.lld` and
the compiler-rt builtins built for that CPU. `.text` is `AXV`, the same VLE
section flag as an `e200z760` object. ELF `e_flags` stays 0, matching that
object.

compiler-rt builtins for `e200z4201n3` and `e200z7260n3` were built into
`build-deb/lib/clang-runtimes/` and the multilib list there was extended.
That directory is gitignored. The runtime script lists the two variants for
the next full runtime build. EWL was not rebuilt, and no per-core flash image
was linked. A driver link with `-ffreestanding -nostartfiles` produces an
ELF32 PowerPC executable and warns that `_start` is absent, which is the
startup gap in section 8.

## 12. What remains open

| Blocker | Effect |
| --- | --- |
| S32R372RM Rev. 3.2 is not local | No S32R372 memory map, register headers, SPT 2.5 opcodes, or proof that its pipeline chapter matches S32R274 chapter 15. The ISA alias still stands on the data sheet and safety manual. |
| S32R274 PDF xref is broken | Text recovered. Figures, the flash-block spreadsheet, and any opcode table stored as a drawing were not. |
| No per-core flash map | Linker scripts and startup images for the three domains are not written. |
| z7260 multiply, divide, MAC, and vector-float latencies | Not modeled. `CompleteModel` is 0. |
| SPE2 opcode reprint | Not in the recovered chapter 20 text. Existing TableGen opcodes are reused, not re-certified from this manual. |
| Vector `evfs*` mnemonics | Named as a capability in Table 13-1, absent from the text layer. Enabled on e200z7260n3 through the existing EFPU2 predicates. Not enabled on e200z4201n3. |
| Full peripheral headers | No existing generator. Not invented. |
| Physical hardware | Not run. |
| `check-llvm`, `check-clang`, `check-lld` | Not available in the Release build used here. |
| EWL C library for the two new variants | Not built. compiler-rt builtins were. |

## 13. Commits

The CPU rows, the `s32r372` alias, the ambiguous-name diagnostics, and the
schedule includes are in `89bbe182604c`. That commit also contains unrelated
requirement HTML, LSP tables, and other dirty-tree files. It was not created
as an S32R-only commit, and it is not rewritten here.

The files that commit includes, and that were still untracked after it, are:

| Commit | Subject |
| --- | --- |
| `42922d738fc5` | Add the e200z4201n3 scheduling model |
| `f5665297a5dd` | Add the partial e200z7260n3 scheduling model |
| `d79ae2be5f95` | Test S32R CPU selection in the assembler |
| `8f9358c168eb` | Test S32R code generation for VLE and scalar float |
| `531afd69b4fb` | Test S32R CPU selection in the Clang driver |
| `fd80dc97ce4e` | Document the S32R execution domains and the missing flash map |
| `f9fcbae0b914` | Add S32R cores to the e200 runtime variant list |

Upstream `main` moved to `36cd96f10618` after the merge already on this
branch (`70158ca7a5f5`, which contained `a008915c99be`). That newer upstream
was not merged: the worktree still has unrelated edits, and a merge would
mix them into these commits.
