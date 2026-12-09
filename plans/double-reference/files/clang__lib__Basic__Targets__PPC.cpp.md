# Double Reference note: clang/lib/Basic/Targets/PPC.cpp

Inventory: 21 units (`unit-inventory.tsv`, phase 4, kind `function`, discovery `PROVISIONAL_TEXT_SCAN`). The file is hand-written. It includes generated tables (`clang/Basic/BuiltinsPPC.def`, `llvm/TargetParser/PPCTargetParser.def`) through `#include`; those tables are not hand-commented here.

`reqs/trace/file_register.tsv` row 38: `required`, SRS104, IRS011, SRS007, SRS107, SRS220, SRS221, IRS055, IRS056, IRS048, IRS049, SRS182, SRS213, SRS214, SRS217, SRS232. The existing `// Implements:` lines sit on `handleTargetFeatures` (SRS220, SRS221, IRS056), `getTargetDefines` (SRS104, IRS011, SRS213, SRS214, SRS217, IRS049, SRS232, IRS055, IRS056) and `e200z4251n3FeaturesCheck` (SRS007, SRS107, SRS182, IRS048). The headers added in this project do not add or move an `Implements:` line.

## Progress cursor

Last committed unit: 21 of 21, `PPCTargetInfo::validateCpuIs` (3da0cc539c18). File complete.

| # | Unit | Commit | Assessment |
|---|---|---|---|
| 1 | handleTargetFeatures | 08d8bbb9368b | DUAL_PARTIAL |
| 2 | defineXLCompatMacros | 298b61d37c15 | N/A |
| 3 | getTargetDefines | ea59daf06ad7 | DUAL_PARTIAL |
| 4 | ppcUserFeaturesCheck | 91fd9240be45 | N/A |
| 5 | e200z4251n3FeaturesCheck | 6fc019f4afe6 | SINGLE_NXP |
| 6 | initFeatureMap | 9f991ce7fb8a | DUAL_PARTIAL |
| 7 | hasFeature | 6d361930ce0b | IMPLEMENTATION_DERIVED |
| 8 | setFeatureEnabled | c0d63e261f14 | SINGLE_NXP |
| 9 | parseTargetAttr | e587454a0648 | N/A |
| 10 | isValidFeatureName | 7cc0d18a273b | N/A |
| 11 | getFMVPriority | c849127b1845 | N/A |
| 12 | getGCCRegNames | bafafc0709ae | DUAL_PARTIAL |
| 13 | getGCCRegAliases | a847b1d830bb | IMPLEMENTATION_DERIVED |
| 14 | getGCCAddlRegNames | 478f885c0264 | N/A |
| 15 | isValidCPUName | 90433359c91f | N/A |
| 16 | fillValidCPUList | e9a144c82442 | N/A |
| 17 | isValidClonesFeatureName | 10b1a5f3139a | N/A |
| 18 | adjust | ae2dc60956ab | SINGLE_NXP |
| 19 | getTargetBuiltins | 1331b8ed66a5 | IMPLEMENTATION_DERIVED |
| 20 | validateCpuSupports | d939ce6f4546 | N/A |
| 21 | validateCpuIs | 3da0cc539c18 | N/A |

Counts: N/A 11, DUAL_PARTIAL 4, SINGLE_NXP 3, IMPLEMENTATION_DERIVED 3. No DUAL_MATCH, DUAL_CONFLICT or UNVERIFIED. Each header carries both an NXP/Freescale and an STMicroelectronics PDF link at the page. Each commit added comment lines only (21 commits, +988 -0).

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

(Charter section 11 fields: ID, location, references, observed, expected, classification, impact, disposition.) No code was changed for any of these.

### DRD-CLANG-PPC-CPP-001 long double size under SPE
- Location: `handleTargetFeatures` (+spe/+efpu2/+spe2 branch), `adjust`.
- References: PPCEABI 1.0 PDF p. 12 (printed 5); ABI Supplement 1.0 Embedded PDF p. 16 (printed 8), Table 3-10.
- Observed: An SPE-family feature sets long double to 64-bit IEEE double. Without one, long double stays 128-bit (IBM double-double or IEEE quad).
- Expected: PPCEABI 1.0 says long double is 16 bytes, 8-byte aligned. The 2011 supplement allows long double to be double (ATR-LONG-DOUBLE-IS-DOUBLE).
- Classification: manual vs manual (older Freescale EABI against the later supplement); the code follows the supplement option.
- Impact: ABI layout of long double differs between SPE and non-SPE e200 configurations. IRS029 governs and is not mapped to this file.
- Disposition: open; no change.

### DRD-CLANG-PPC-CPP-002 VLE rejected on any little-endian triple
- Location: `initFeatureMap`.
- References: VLEPEM PDF p. 31 (2-11) 2.5.5; UM0438 PDF p. 12 chapter 2.
- Observed: +vle or a VLE-default CPU on a powerpcle triple is an error.
- Expected: Both manuals require only VLE instruction pages to be big-endian. UM0438 says the VLE ABI is endian-independent for data.
- Classification: code stricter than the manuals.
- Impact: a little-endian data configuration with big-endian VLE pages cannot be selected. The restriction is conservative.
- Disposition: open; no change; needs a requirement decision.

### DRD-CLANG-PPC-CPP-003 efpu2 enables the spe feature
- Location: `setFeatureEnabled` (efpu2 sets spe), `handleTargetFeatures` (+efpu2 sets HasSPE), `hasFeature("spe")`.
- References: MPC5744PRM PDF p. 446 (84); EREF PDF p. 42 (1-7) Table 1-2; RM0004 PDF p. 34.
- Observed: Enabling efpu2 enables spe, and hasFeature("spe") is true. getTargetDefines suppresses __SPE__ only through HasOnlyScalarEFP.
- Expected: The MPC5744P core has EFPU2 and LSP, not the SPE APU. EREF lists SP apart from SP.FS/SP.FD/SP.FV. RM0004 lists the SPE APU apart from the embedded floating-point APUs. SRS220 requires SPE vector instructions to be disabled for the e200z4204n3.
- Classification: LLVM modeling vs manual.
- Impact: Target-feature queries and target attributes report spe on EFPU2-only cores. Whether the back end still rejects SPE vector instructions there is covered by the SRS220 tests, which were not run here.
- Disposition: open; no change.

### DRD-CLANG-PPC-CPP-004 GCCRegNames index is not the ABI DWARF number above 63
- Location: comment above `GCCRegNames` (says the index should be the DWARF number); `getGCCRegNames`, `getGCCAddlRegNames`.
- References: ABI Supplement 1.0 Embedded PDF p. 67 (59), Table 3-34.
- Observed: indices 64 mq, 65 lr, 66 ctr, 67 ap, 68-75 cr0-cr7, 76 xer, 77-108 v0-v31, 109 vrsave, 110 vscr, 111 spe_acc, 112 spefscr, 113 sfp. vs32-vs63 map to 77-108.
- Expected: Table 3-34: 64 CR, 65 FPSCR, 66 MSR, 99 ACC, 100-1123 SPRs, 1124-1155 V0-V31, 1200-1231 SPE upper GPR halves. Indices 0-63 (R0-R31, F0-F31) match.
- Classification: code comment vs manual.
- Impact: The comment is misleading for indices above 63. Emitted DWARF numbers come from PPCRegisterInfo.td; this was not traced here.
- Disposition: open; the existing comment was not edited.

### DRD-CLANG-PPC-CPP-005 FPR and vector names accepted for e200
- Location: `getGCCRegNames`, `getGCCRegAliases`.
- References: RM0004 PDF p. 47 (3.2); SRS111.
- Observed: f0-f31, fr0-fr31, v0-v31, vrsave and vscr are valid inline-assembly register names for every PowerPC processor, including e200 cores without FPRs or AltiVec.
- Expected: RM0004 says the embedded floating-point APUs do not implement FPRs. SRS111 requires an error for a register that does not exist.
- Classification: code vs requirement (SRS111 is not mapped to this file in file_register.tsv).
- Impact: front-end validation may accept a clobber or operand that names a non-existent register; whether a later stage rejects it was not checked.
- Disposition: open question for the coordinator.

## Verification gaps

- No test run in this session (no ninja build by decision). Related tests exist and were not run: `clang/test/Preprocessor/ppc-e200.c`, `ppc-e200z425n3.c`, `ppc-e200z710n3.c`, `ppc-e200z760.c`, `ppc-mpc5748g.c`, `clang/test/Driver/ppc-e200-contradictory-features.c`, `ppc-e200z425n3.c`, `s32r-cpu.c`, `ppc-features.cpp`.
- Errata manuals not applied.
- llvm-tblgen does not apply (C++ source).

## Open questions

- A separate Cursor campaign (identity `jed | Cursor.sh | Grok 4.7`, "[PowerPC][e200][Chip][NFC]" commits 178b74ba9d5c through f8907286e397, 22:55-23:09) also added chip-specific comment blocks to this file and rewrote two existing doc comments. Those blocks cite NXP pages only, and the full checker rejects their errata value `UNAVAILABLE.` and their assessments (SINGLE_VERIFIED, MULTI_VERIFIED, SINGLE_PARTIAL) for want of `PDF p.` paths in the expected form. This session did not edit those blocks. The coordinator should decide how the two header styles coexist.
- MPC5744PRM: the page footer reads Rev. 6, 06/2016; the manifest records 6.1, 10/2017. SPE2PIM: footer Rev. 1.0-2; manifest 1.0.
- SRS111 and IRS029 bear on `getGCCRegNames` and on long double, but file_register.tsv does not map them to this file.
- Per-core VLE-only claims in `e200z4251n3FeaturesCheck` for e200z0, e200z0h, e200z4201n3, e200z4256n3 and e200z7260n3 were not checked against those cores' manuals.

## Checker results

Per-commit: `python3 plans/tools/double_reference_check.py --comment-only clang/lib/Basic/Targets/PPC.cpp`, exit 0 on each of the 21 commits: "comment tokens unchanged; added and removed lines are // comments" (also prints "A reference path that exists is not technical validation of the cited page." and "project: double"). Each commit was also checked by `git diff --numstat` to contain only the inserted block (no foreign hunks).

Checkpoint: `python3 plans/tools/double_reference_check.py` (checker at 16cb557b23fd), exit 1, last line "undocumented units increased from 11127 to 12165". 14 findings name this file:
- 13 are at the Cursor Chip-campaign blocks (lines 164, 684, 849, 917, 1158, 1279, 1339 at the time of the run): errata `UNAVAILABLE.` not in the vocabulary, and SINGLE_VERIFIED / MULTI_VERIFIED / SINGLE_PARTIAL citing 0 PDF paths.
- 1 is at this session's `getTargetBuiltins` header: "reference path is not in the manifest or the tree: e200_references/blob/7855265b.../instructions/LSPAPURM.pdf". That is the GitHub link: `PDF_RE` skips URLs only when they contain `%`, and the LSPAPURM URL has none. Checker false positive; the header also names the real path `e200_references/instructions/LSPAPURM.pdf`.

llvm-tblgen: not applicable (C++). llvm-lit: not run.
