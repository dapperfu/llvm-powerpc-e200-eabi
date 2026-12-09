# e200 capability matrix

Status words: `N/A`, `Missing`, `Partial`, `Implemented`, `Verified`, `Blocked`.

`Verified` requires a check against the manual and a test that encodes that check.
Hardware execution and QEMU smoke apps are out of scope for this pass.
Authority: `e200_references/` only (the removed `reference/` tree is not cited).

Phase 0 audit date: 2026-12-08. Lit baseline (focused e200): 37 passed, 1 failed
(`Clang :: Driver/ppc-e200-baremetal.c`, environment expects `/opt/e200-toolchain` ld path).

## Chip topology (17 targets)

| Chip | Exact programmable CPU(s) | Physical | Independent | Lockstep / checker | Classic | VLE | SPE | SPE2 | EFPU/EFPU2 | Alias | Status | Primary references |
|---|---|---:|---:|---|---|---|---|---|---|---|---|---|
| MPC5604P | `e200z0h` | 1 | 1 | no | no | yes (only) | no | no | no | `mpc5604p` → `e200z0h` | Partial | `e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf` ch. 1/13 |
| MPC5607B | `e200z0h` | 1 | 1 | no | no | yes (only) | no | no | no | `mpc5607b` → `e200z0h` | Partial | `.../MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf` |
| SPC560B50 | `e200z0h` | 1 | 1 | no | no | yes (only) | no | no | no | `spc560b50` → `e200z0h` | Partial | `.../SPC560B40x ... Reference Manual [RM0017].pdf` |
| MPC5748G | `e200z4204n3` (C0/C1), `e200z210n3` (C2) | 3 | 3 | no | no | yes (only) | no | no | scalar efs* on z4204 | rejected | Partial | AN4802 Table 2; `.../MPC5748G Reference Manual [MPC5748GRM].pdf` |
| MPC5746C | `e200z4204n3`, `e200z210n3` | 2 | 2 | no | no | yes (only) | no | no | scalar EFPU2 on z4204 | rejected | Partial | `.../MPC5746C Reference Manual [MPC5746CRM].pdf` (Overview of e200z210n3 and e200z4204n3) |
| MPC5534 | `e200z3` | 1 | 1 | no | yes | yes | SPE APU | no | SPFP (SPE FP) | `mpc5534` → `e200z3` | Partial | `.../MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf` |
| MPC5644A | `e200z448n3` | 1 | 1 | no | yes | optional | SPE 1.1 | no | (see RM) | `mpc5644a` → `e200z448n3` | Partial | `.../MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf` (prints e200z448n3) |
| SPC564A80 | `e200z448n3` | 1 | 1 | no | yes | optional | SPE 1.1 | no | EFPU2 | `spc564a80` → `e200z448n3` | Partial | `.../SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf` |
| SPC58NH92 | `e200z4256n3`; checker `e200z4246` | lockstep pair | 1 | yes | no | yes (only) | no | no | scalar EFPU2 | `spc58nh92` → `e200z4256n3` | Partial | `.../SPC58 H Line Reference Manual [RM0452].pdf` |
| SPC56EL60 | `e200z4d` (RM token; no n3) | 2 | 1 | lockstep / RCCU | yes | yes | SPE 1.1 | no | (SPE FP) | `spc56el60` → `e200z4d` once model lands | Blocked→Partial | `.../SPC56EL60 Reference Manual [RM0032].pdf` prints `e200z4d`, not an n3 part |
| MPC5553 | `e200z6` | 1 | 1 | no | yes | no (RM Rev set) | SPE | no | SPFP | `mpc5553` → `e200z6` | Partial | `.../MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf` |
| MPC5554 | `e200z6` | 1 | 1 | no | yes | no | SPE | no | SPFP | `mpc5554` → `e200z6` | Partial | same shared RM |
| MPC5565 | `e200z6` with VLE (`e200z6vle`) | 1 | 1 | no | yes | yes | SPE | no | SPFP | `mpc5565` → `e200z6vle` | Partial | `.../MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf` |
| MPC5566 | `e200z6` with VLE (`e200z6vle`) | 1 | 1 | no | yes | yes | SPE | no | SPFP | `mpc5566` → `e200z6vle` | Partial | `.../MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf` |
| MPC5674F | chip RM: `e200z7` + SPE2 + VLE; core RM: `e200z760n3` | 1 | 1 | no | yes | yes | — | SPE2 | EFPU2 | `mpc5674f` → `e200z760` | Partial | chip RM prints family `e200z7`; LLVM model is `e200z760` per `e200z760RM` |
| MPC5676R | two identical `e200z7` (SPE2/VLE) | 2 | 2 (same ISA) | no | yes | yes | — | SPE2 | EFPU2 | `mpc5676r` → `e200z760` | Partial | `.../MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf` (identical cores) |
| MPC5777M | **Rev 2.0 only:** `e200z710n3`×2 + `e200z425Bn3` (LSP) + checker `e200z709` (not a `-mcpu`); Rev 1.0 / `e200z720n3` / `e200z719` **out of scope** | multi | multi-ISA | delayed lockstep | no | yes (only) | yes (Bn3/z425*) | no | scalar EFPU2 on z710/Bn3 | rejected (`mpc5777m`) | Partial (z710 Partial; z425B LSP MC) | AN4802 Table 2; MPC5777MRM Rev 4.3 ch. 13–15; LSPAPURM Rev. 3 |

Also retained (regression / related): MPC5744P `e200z4251n3` (+ checker `e200z424`); MPC5777C `e200z759n3`; unsuffixed `mpc5777` rejected.

## Cores

| Exact CPU | Book E | VLE | SPE / SPE2 | EFPU | Schedule | Status | Manual |
|---|---|---|---|---|---|---|---|
| `e200z0` / `e200z0h` | manual is VLE-only; FeatureVLE implies Book E (SRD-005) | only | no | no | `PPCE200Z0Model` | Partial; FeatureMFTB is SRD-001 | `e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf` |
| `e200z1` | yes | manual implements VLE; model omits FeatureVLE (SRD-006) | no | no | none | Partial | `.../e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf` |
| `e200z3` | yes | manual implements VLE; model omits FeatureVLE (SRD-007) | SPE APU | SPFP | none | Partial; GPR file is SRD-002 | `.../e200z3 PowerPC Core Reference Manual [UM0434].pdf` / `e200z3coreRM` |
| `e200z4d` | yes | manual has VLE; model omits FeatureVLE (SRD-012) | SPE 1.1 | (chip) | none yet | Partial | RM0032 device section; not an n3 cover name |
| `e200z446n3` | yes | manual implements VLE; model omits FeatureVLE (SRD-008) | SPE 1.1 | EFPU2 | none applied | Partial; GPR file is SRD-003 | `.../e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf` |
| `e200z448n3` | yes | manual has VLE; model omits FeatureVLE (SRD-013) | SPE 1.1 | EFPU2 | `PPCE200Z448Model` | Partial | RM0029 / MPC5644ARM |
| `e200z4251n3` | no | only | no (LSP yes) | scalar EFPU2 | `PPCE200Z4Model` | Partial; model lists FeatureBookE (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z425n3` | no | only | no (LSP yes) | scalar EFPU2 | `NoSchedModel` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z4256n3` | no | only | no | scalar EFPU2 | `PPCE200Z4256Model` (issue width) | Partial | RM0452 Rev 4, PDF p. 425 |
| `e200z4204n3` | no | only | no | scalar efs* | `PPCE200Z4204Model` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z4201n3` | no | only | no | scalar | `PPCE200Z4201Model` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z210n3` | no | only | no | no | `PPCE200Z210Model` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 3 |
| `e200z6` | yes | no | SPE | SPFP | `PPCE200Z6Model` | Partial; GPR file is SRD-010 | `.../e200z6 PowerPC Core Reference Manual [e200z6RM].pdf` |
| `e200z6vle` | yes | addendum adds VLE; model omits FeatureVLE (SRD-011) | SPE | SPFP + muladd | `PPCE200Z6Model` | Partial | e200z6RMAD1; MPC5566RM |
| `e200z759n3` | yes | yes | SPE 1.1 | EFPU2 | none | Partial; overview read, schedule absent | `.../e200z759n3 Core Reference Manual [e200z759n3CRM].pdf` |
| `e200z760` | yes | yes | SPE2 | EFPU2 | `PPCE200Z760Model` | Partial; manual name is e200z760n3 | `.../e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf` |
| `e200z710n3` | no | only | no | scalar EFPU2 | `PPCE200Z710Model` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z7260n3` | no | only | SPE2 | vector | `PPCE200Z7260Model` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z720n3` / `e200z719` | — | — | — | — | N/A | **Out of scope** (preproduction rev 1.0) | AN4802 Table 2 footnote |
| `e200z425Bn3` | no | only | no (LSP yes) | scalar EFPU2 | `NoSchedModel` | Partial; Book E column is No (SRD-009) | AN4802 Rev 0 Table 3, PDF p. 4 |
| `e200z709` | — | — | — | — | N/A | **Not a `-mcpu`** (lockstep checker) | MPC5777MRM Rev 4.3 ch. 13 |

## Dedup / citation inventory (Phase 0)

- Stale `reference/` paths in `PPCProcessors.td` and `clang/lib/Basic/Targets/PPC.cpp` → migrate to `e200_references/`.
- Six schedule files (`PPCScheduleE200z{0,4,4256,448,6,760}.td`); no duplicate models for the same exact CPU.
- `mpc5748g` currently fails as an unknown CPU without an ambiguity note listing `e200z4204n3` / `e200z210n3` → add to ambiguous table with `mpc5746c`.
- SPE2 opcode verification: SPEPEM has SPE encodings; SPE2 relies on `e200z760RM` + SPE2PIM (intrinsics). Keep SPE2 Partial until instruction census.

## Blockers

| Item | Gap | Impact |
|---|---|---|
| `e200z425Bn3` schedule | No Bn3 latency table in manuals | `NoSchedModel`; LSP ISA unblocked (`plans/lsp-encodings-unblock.md`) |
| Preproduction MPC5777M rev 1.0 | Out of scope by policy | `e200z720n3` / `e200z719` rejected |
| e200z759n3 / e200z4d schedule | No usable latency table applied | `NoSchedModel` hard stop |
| SPE2 full census | Opcode-by-opcode vs e200z760RM unfinished | Assembler may accept more/less than documented |
| `ppc-e200-baremetal.c` | Hard-coded `/opt/e200-toolchain` linker path | Environment mismatch; not an ISA defect |
| QEMU / UART / CAN / GPIO smoke | Deferred by plan | No execution Verified cells |

## Alias policy summary

**Permit** when one programmable ISA (lockstep checker does not count): mpc5604p, mpc5607b, spc560b50, mpc5534, mpc5644a, spc564a80, spc58nh92, mpc5553, mpc5554, mpc5565, mpc5566, mpc5674f, mpc5676r, mpc5744p, mpc5777c, spc56el60 (→ e200z4d).

**Reject** with exact-CPU list: mpc5748g, mpc5746c, mpc5777m, mpc5777, e200z4, e200z7, e200z759.
