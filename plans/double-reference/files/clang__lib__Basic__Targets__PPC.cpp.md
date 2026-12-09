# Double Reference note: clang/lib/Basic/Targets/PPC.cpp

Inventory: 21 units (`unit-inventory.tsv`, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written. It includes generated tables (`clang/Basic/BuiltinsPPC.def`, `llvm/TargetParser/PPCTargetParser.def`) through `#include`; those tables are not hand-commented here.

`reqs/trace/file_register.tsv` row 38: `required`, SRS104, IRS011, SRS007, SRS107, SRS220, SRS221, IRS055, IRS056, IRS048, IRS049, SRS182, SRS213, SRS214, SRS217, SRS232. The existing `// Implements:` lines sit on `handleTargetFeatures` (SRS220, SRS221, IRS056), `getTargetDefines` (SRS104, IRS011, SRS213, SRS214, SRS217, IRS049, SRS232, IRS055, IRS056) and `e200z4251n3FeaturesCheck` (SRS007, SRS107, SRS182, IRS048). The headers added in this project do not add or move an `Implements:` line.

## Progress cursor

Last committed unit: none (note created before the first header commit).

## References opened

All links are pinned to e200_references commit 7855265b0cd862649fb0209365733d0e4d4dcba9. Each cited file was checked byte-identical (same blob) to the gitlink 4e22b1b1. Pages were read with `pdftotext -layout`.

| Side | Document | Revision | PDF page | Printed page | Content read |
|---|---|---|---|---|---|
| NXP/Freescale | EREF 2.0 (EREFRM) | Rev. 0, 09/2011 | 42 | 1-7 | Table 1-2 PowerISA category acronyms: FP, SP, SP.FD, SP.FS, SP.FV, VLE, V, 64. No VSX, decimal or BCD category. |
| NXP/Freescale | SPE2PIM | Rev. 1.0-2 (manifest 1.0, 08/2013) | 13 | 2-1 | Table 2-1 SPE2 data types, including __ev64_u8__ and __ev64_s8__ |
| NXP/Freescale | SPE2PIM | same | 17 | 2-5 | 2.2.5: if an implementation provides __SPE__, define it nonzero |
| NXP/Freescale | SPE2PIM | same | 34 | 3-16 | 3.7.1 SPE2 intrinsic definitions; the list begins with __brinc, an SPE instruction |
| NXP/Freescale | VLEPEM | Rev. 0, 07/2007 | 31 | 2-11 | 2.5.5: VLE fetch from a little-endian page is an ISI byte-ordering exception |
| NXP/Freescale | e200z4RM | Rev. 0, 10/2009 | 95 | 3-3 | 3.6: msync and mbar; no lwsync |
| NXP/Freescale | MPC5744PRM | page footer Rev. 6, 06/2016 (manifest 6.1, 10/2017) | 446 | 84 | 2.1.2: z425n3 is VLE; EFPU2 and LSP APUs; base 32-bit fixed-length set not supported |
| NXP/Freescale | PPCEABI 1.0 | manifest UNKNOWN | 12 | 5 | Fundamental types: long double 16 bytes, 8-byte aligned |
| NXP/Freescale (co-authored with IBM, Green Hills, CodeSourcery, Eager Consulting) | Power Architecture 32-bit ABI Supplement 1.0 Embedded | 1.3, April 19, 2011 | 16 | 8 | Table 3-10 long double is double; choices for long double |
| same | same | same | 67 | 59 | Table 3-34 DWARF register mappings |
| NXP/Freescale | LSPAPURM | Rev. 3, 12/2012 | 3 | 3 | 1.1 LSP APU overview |
| STMicroelectronics | RM0004 | DocID13694 Rev 2, May 2015 | 34 | 34 | 2.1.1 APUs; 2.2 instruction set: SPE, embedded vector/scalar FP APUs |
| STMicroelectronics | RM0004 | same | 47 | 47 | 3.2 register model: embedded FP APUs do not implement FPRs |
| STMicroelectronics | RM0004 | same | 75 | 75 | Table 22 HID0[LWSYNC_EN]: msync is Book E sync unless the bit is set |
| STMicroelectronics | PM0045 | Doc ID 13881 Rev 3 (manifest Rev 3, September 2013) | 15 | 15 | Table 1 SPE data types (no 8-bit element types) |
| STMicroelectronics | PM0045 | same | 18 | 18 | 2.2.5: if an implementation provides __SPE__, define it nonzero |
| STMicroelectronics | UM0438 | Rev 1, July 2007 | 12 | 12 | 2 ABI: VLE instructions big-endian only; data endian-independent |
| STMicroelectronics | UM0434 | Rev 2 | 23 | 24 | 3.1 e200z3 overview: implements VLE APU |

## Discrepancies

(Charter section 11 fields: ID, location, references, observed, expected, classification, impact, disposition.)

## Verification gaps

- No test run in this session (no ninja build by decision). Related tests exist and were not run: `clang/test/Preprocessor/ppc-e200.c`, `ppc-e200z425n3.c`, `ppc-e200z710n3.c`, `ppc-e200z760.c`, `ppc-mpc5748g.c`, `clang/test/Driver/ppc-e200-contradictory-features.c`, `ppc-e200z425n3.c`, `s32r-cpu.c`, `ppc-features.cpp`.
- Errata manuals not applied.
- llvm-tblgen does not apply (C++ source).

## Open questions

## Checker results

(filled in at the checkpoint)
