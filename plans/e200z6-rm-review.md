# e200z6 Rev. 0 review

Authority: `reference/cores/e200z6/e200z6RM-0.pdf`, e200z6 PowerPC Core Reference Manual, Rev. 0 (6/2004), 428 pages. Text was regenerated with `pdftotext -layout` into `/tmp/e200z6-audit-txt/e200z6RM-0.txt`. This revision does not describe VLE. Multiply-add stays off: EB689 puts `efsmadd` and the vector forms on the e200z6 parts that implement VLE.

The family model `-mcpu=e200z6` is unchanged. No microcontroller is named here. No schedule model was added. No source change was required for the freestanding program.

Verdicts below are one of: **matches**, **gap that blocks a correct compile**, or **outside the compiler**.

## Inventory

`ProcessorModel<"e200z6", NoSchedModel, ...>` is `llvm/lib/Target/PowerPC/PPCProcessors.td` lines 179-181. It enables:

| Feature | Where | What it turns on |
| --- | --- | --- |
| `DirectiveE200` | same list | `.machine` directive |
| `FeatureBookE` | `PPCFeatures.td` 193-195 | Book E, and `FeatureICBT` |
| `FeatureISEL` | same list | `isel` (manual 3.6.1) |
| `FeatureMSYNC` | `PPCFeatures.td` 196-198 | `msync` only, not `sync`/`lwsync` as a separate opcode |
| `FeatureMFTB` | `PPCFeatures.td` 309-310 | assembler `mftb` is rewritten to `mfspr` of TBL (SPR 268) |
| `FeatureSPFP` | `PPCFeatures.td` 85-92 | implies `FeatureSPE` (line 82), which implies hard float |

`FeatureSPFP` selects the whole SPE integer and vector set in `llvm/lib/Target/PowerPC/PPCInstrSPE.td` (`HasSPE` and `HasSPEVector`). It is not a z6-only subset. `HasSPEVector` is `!hasOnlyScalarEFP()` (`PPCFeatures.td` 519). `FeatureOnlyScalarEFP` is off, so `ev*` is accepted. `HasSPEFloatDouble` is `!hasSPFP()` (line 515), so `efd*` and `efscfd` are off. `HasEFPMulAdd` and `FeatureEFPU2` are off, so multiply-add, `efsmax`, and `evfscfh` are off. `FeatureSPE2`, `FeatureVLE`, and `FeaturePartwordAtomic` (`PPCFeatures.td` 289) are off.

`FeatureGPR64File` (`PPCFeatures.td` 131-132) is set on e200z759n3 and e200z760 and is not read by any C++ file. e200z6 does not set it. The 64-bit file is the SPE register class instead: `SPE` in `PPCRegisterInfo.td` lines 57-62 has low `R` (`sub_32`) and an artificial high `H` (`sub_32_hi_phony`), `CoveredBySubRegs = 1`. A 32-bit def of `R` does not def `H`, so an integer op does not clobber the high half a vector value needs. That matches chapter 1: integer instructions use the low 32 bits, and only SPE vector instructions see the upper word (manual footnote at the register set, extract line 1348). `f32` is legal in `GPRC`. `f64` is not a legal register class when `hasSPFP()` (`PPCISelLowering.cpp` 152-156), so `double` is a libcall. The SPE calling convention still splits a `double` with the high half in r3, r5, r7, r9 and the low half in r4, r6, r8, r10 (`PPCCallingConv.cpp` 143-168). The return uses r3 and r4.

Clang lists `e200z6` and defines `__PPCE200Z6__` and `__SPE__`.

Existing checks, all still the right behavior for this manual:

- `llvm/test/CodeGen/PowerPC/e200-cpus.ll` — `isel`, `msync`, `efsadd`, `__adddf3`, `lwarx`/`stwcx.`
- `llvm/test/CodeGen/PowerPC/e200-spe-float.ll` — `efsadd`, `__adddf3`, no `efd*`
- `llvm/test/CodeGen/PowerPC/e200-efp-madd.ll` — no multiply-add
- `llvm/test/MC/PowerPC/spe-e200-invalid.s` — rejects `efsmadd`, `evfsnmsub`, `efsmax`, `evfscfh`, `efdadd`, `efdcfs`, `efscfd`; accepts `efsadd`, `evfscfui`
- `llvm/test/MC/PowerPC/booke-e200.s` — `mcrxr`, `dcbtls`, `dcbtstls`, `dcblc`
- `clang/test/Driver/ppc-e200.c` and `clang/test/Preprocessor/ppc-e200.c`

## Chapter 1, e200z6 Overview

| Section | Finding | Verdict |
| --- | --- | --- |
| 1.1 | Single-issue, 32-bit Book E, 64-bit GPRs, in-order. The model is `NoSchedModel` (single-issue is not modeled). The machine stays 32-bit. | matches |
| 1.1.1 | SPE integer on both halves, scalar and vector single-precision embedded floating point, no classic FPU. `FeatureSPFP` is that set. | matches |
| 1.1.1 | Big- and little-endian on a per-page basis (MMU). The compiler default stays big-endian `powerpc-unknown-eabi`. | outside the compiler |
| 1.5 | Cache, MMU, AHB-Lite, OnCE/Nexus. Not instruction selection. | outside the compiler |

No compile blocker.

## Chapter 2, Register Model

Numeric `mfspr`/`mtspr` accepts every SPR number, including CTXCR (560) and ALTCTXCR (568). Codegen emits the SPRs it needs (LR, CTR, XER, SPEFSCR, CR). SPEFSCR is SPR 512 in `PPCRegisterInfo.td`.

| Section | Finding | Verdict |
| --- | --- | --- |
| 2.4.1 | 64-bit GPRs, integer ops on the low word. Modeled by `GPRC` plus the SPE subregs above. | matches |
| 2.6 | SPEFSCR and the accumulator. SPEFSCR is a named SPR. The accumulator is an implicit use/def on the SPE accumulator instructions, not a GPR. | matches |
| 2.9.3 | TBL read is SPR 268, TBU is 269. `mftb 3` assembles as `mfspr 3, 268`. | matches |
| Table 2-42 | Named `mfctxcr` / `mfaltctxcr` are not defined. `mfdear` is the PPC4xx SPR 981, not Book E DEAR 61. `mfsprg4`–`mfsprg7` use the user read-only numbers 260-263, not the privileged 276-279. | matches for numeric `mfspr`/`mtspr`. The missing names do not block a correct compile. |

IVOR9 is defined by the EIS and not supported (manual footnote). IVOR32-34 are the SPE and embedded-float vectors (528-530). No new codegen.

## Chapter 3, Instruction Model

This is the compile gate. `python3 -I plans/tools/e200_isa_audit.py z6` (fresh text under `/tmp/e200z6-audit-txt`):

- Section 3.9 index: 207 rows, 201 ok, 6 known, 0 unexpected. Known: `cmp`/`cmpi`/`cmpl`/`cmpli` print as `cmpw`/`cmpwi`/`cmplw`/`cmplwi`; `dcbtlst` is the Table 3-9 typo for `dcbtls`; `msync` is the same word as `sync 0` and LLVM prints `sync`.
- Tables 3-5 and 3-6: 243 rows (196 from 3-5, 46 from 3-6, plus the corrected `evstwwe`), 240 ok, 3 known, 0 unexpected.

| Section | Finding | Verdict |
| --- | --- | --- |
| 3.2, Table 3-1 | Classic floating point, string ops, and `mfdcr`/`mtdcr` stay unsupported. `spe-e200-invalid.s` rejects the z6-illegal SPE forms. | matches |
| 3.3 | `msync`, `mbar` (behaves as `msync`), `lwarx`/`stwcx.`. No `lwsync`. No part-word atomics. A byte `cmpxchg` lowers to `lwarx`/`stwcx.`. | matches |
| 3.6.1 | `isel`. | matches |
| 3.6.2 | `rfdi`. Assembler mnemonic. Freestanding C does not emit it. | outside the compiler |
| 3.6.3, Table 3-5 | SPE vector mnemonics decode, including `brinc` and `evfs*`. | matches |
| 3.6.4, Table 3-6 | Scalar/vector single-precision pairs. No `efd*`, no `efscfd`, no multiply-add. | matches |
| Table 3-5 | Three printed rows are typos. The corrected form decodes: D-form `evstwwex rS,d(rA)` is `evstwwe`; `evaddsmiaaw` is `rD,rA` like the other accumulator adds on that page; `evmwlsmi` on the unsigned row is `evmwlumi`. Recorded in `KNOWN['z6']`. | matches |
| 3.9 | Book E index, as the audit above. | matches |

No compile blocker. `FeatureSPFP` accepting the full SPE integer set did not add an instruction the tables omit, and it did not drop one the tables list, once the three printed typos are read as the instructions LLVM already has.

## Chapter 4, L1 Cache

| Section | Finding | Verdict |
| --- | --- | --- |
| 4.10, 4.11 | `dcbf`, `dcbi`, `dcbst`, `dcbz` are real. `icbi` is mapped to `dcbf`. `icbt`, `dcba`, `dcbt`, `dcbtst` are no-ops on this core. | matches |
| 4.12, Table 4-3 | Line lock: `dcbtls`, `dcbtstls`, `dcblc`, `icbtls`, `icblc`. `dcbtls`/`dcbtstls`/`dcblc` assemble for `-mcpu=e200z6` (`booke-e200.s`). `FeatureBookE` implies `FeatureICBT`, so `icbt`/`icbtls`/`icblc` assemble too. | matches |
| codegen | Ordinary C does not emit `dcbz`. The freestanding program has no cache opcode. | matches |

## Chapter 5, Interrupts and Exceptions

`rfi`, `rfci`, and `rfdi` are assembler mnemonics. Freestanding C does not generate an exception prologue. **Outside the compiler.**

## Chapter 6, Memory Management Unit

`tlbwe`, `tlbre`, `tlbsx`, `tlbivax` are assembler mnemonics. Freestanding C does not generate TLB sequences. **Outside the compiler.**

## Chapter 7, Instruction Pipeline and Execution Timing

The model stays `NoSchedModel`. A missing itinerary does not change which instruction is selected. The generic scheduler did not emit an opcode chapter 3 omits (see the disassembly below). No `PPCScheduleE200z6.td`.

Latencies, recorded only:

| Table | Latency / throughput |
| --- | --- |
| 7-1 integer add, shift, logical, compare, CR | 1 / 1 |
| 7-1 integer multiply | 3 / 1 |
| 7-1 integer divide | 6-16, blocking |
| 7-1 branch | 3 / 1, 1 when the BTB hits |
| 7-1 loads and stores | 3 / 1 |
| 7-1 `lmw` / `stmw` | 3+n/2 |
| 7-1 `mtmsr`, `wrtee`, `wrteei` | 4, serializing |
| 7-1 debug `mfspr`/`mtspr` | 3, serializing |
| 7-1 internal `mfspr`/`mfmsr`, `mfcr`/`mtcr` | 1 / 1 |
| 7-1 `rfi`, `rfci`, `rfdi`, `sc`, `tw`/`twi` | 4 |
| 7-2 SPE integer simple (`brinc`, `evabs`, `evaddw`, …) | 1 / 1 |
| 7-3 SPE integer complex (`evm*`) | 3 / 1 (`evmhegsmfaa` is 3 / 1) |
| 7-5 vector floating point (`evfsadd`) | 3 / 1 |
| 7-5 `evfsdiv` | 12 / 12, blocking |
| 7-6 scalar floating point (`efsadd`) | 3 / 1 |
| 7-6 `efsdiv` | 12 / 12, blocking |

**Outside the compiler** for scheduling. Not a compile blocker.

## Chapters 8-11

Chapter 8 is the core complex bus, chapter 9 is power (`MSR[WE]` and `HID0` doze/nap/sleep, no wait opcode), chapter 10 is OnCE/JTAG, chapter 11 is Nexus. Branch-trace names in Nexus are Book E branches already in section 3.9. ALTCTXCR is the chapter 2 SPR. No instruction encoding or SPR number that chapters 2 and 3 did not already name. **Outside the compiler.**

## Production compile

`build-e200/bin/clang --target=powerpc-unknown-eabi -mcpu=e200z6 -ffreestanding -fno-builtin`, `-O0` and `-O2`, linked with `build-e200/bin/ld.lld` against `build-e200/lib/clang-runtimes/e200z6/lib/libclang_rt.builtins.a` and no C library.

The program does integer add and multiply, a 64-bit shift, a byte `__atomic_compare_exchange_n`, a `float` add, and a `double` add.

`llvm-objdump -d --mcpu=e200z6`:

| Check | -O0 | -O2 |
| --- | --- | --- |
| Instructions | 504 | 384 |
| `efsadd` (float, GPRs r3 and r4) | yes | yes |
| `lwarx` / `stwcx.` for the byte compare-exchange | yes | yes |
| `lbarx` or any other part-word atomic | no | no |
| `double` add | `bl __adddf3` | `bl __adddf3` |
| `efd*`, classic floating point, VLE `e_`/`se_`, `lwsync` | none | none |
| Undecoded words | none | none |

The `sync` lines in the dump are the `msync` word (`0x7c0004ac`). The audit already records that LLVM prints `sync` for that word. It is not `lwsync` (`0x7c2004ac`).

`__adddf3` was already built for this CPU. At `-O0` the call reloads the first double into r3/r4 and the second into r5/r6, then `bl __adddf3`. The builtin reads r3, r4, r5, and r6 and returns in r3/r4 (`mr 3, 30` / `mr 4, 29`). At `-O2` the arguments are already in those registers, so the call site does not move them. No runtime rebuild.

The 64-bit shift is inlined (`slw`, `srw`, `subfic`, `or`). It does not call `__ashldi3`.

## Fixes

None. The program links, and every instruction word is Book E or an SPE/SPFP mnemonic from chapter 3. The three Table 3-5 typos and the missing SPR names do not show up in that program. Scheduler, Nexus, JTAG, and a new processor name stay out of this pass.
