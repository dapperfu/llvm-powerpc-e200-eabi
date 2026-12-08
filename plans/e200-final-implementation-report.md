# e200 automotive support — final implementation report

Section 23 of `plans/automotive.md`. Hardware execution was not run. Nothing
is marked `Verified` from tests alone. Living status remains in
`plans/e200-capability-matrix.md`.

## 23.1 Silicon support matrix

| Silicon | Exact core variants | Physical cores | Independent cores | Lockstep | `-mcpu` alias | Status |
|---|---|---:|---:|---|---|---|
| MPC5744P | `e200z4251n3` (+ checker `e200z424`) | 2 | 1 | yes | `mpc5744p` | Partial |
| MPC5604P | — | — | — | — | none | Missing |
| MPC5607B | `e200z0h` | 1 | 1 | no | `mpc5607b` | Partial |
| SPC560B50 | `e200z0h` | 1 | 1 | no | `spc560b50` | Partial |
| MPC5748G | `e200z4204n3`, `e200z210n3` | 3 | 3 | no | rejected | Blocked |
| MPC5746C | — | — | — | — | none | Missing |
| MPC5534 | — | — | — | — | none | Missing |
| MPC5644A | datasheet `e200z448n3` | — | — | — | none | Blocked |
| SPC564A80 | `e200z448n3` | 1 | 1 | no | `spc564a80` | Partial |
| SPC58NH92 | `e200z4256n3` (+ checker `e200z4246`) | 2 | 1 | yes | `spc58nh92` | Partial |
| SPC56EL60 | `e200z4` / `e200z4d` (no n3 token) | 2 | 1 | yes | none | Blocked |
| MPC5553 | `e200z6` | 1 | 1 | no | `mpc5553` | Partial |
| MPC5554 | `e200z6` | 1 | 1 | no | `mpc5554` | Partial |
| MPC5565 | — | — | — | — | none | Blocked |
| MPC5566 | `e200z6vle` | 1 | 1 | no | `mpc5566` | Partial |
| MPC5674F | datasheet `e200z7` | — | — | — | `mpc5674f`→`e200z760` unverified | Blocked |
| MPC5676R | — | — | — | — | none | Missing |
| MPC5777 | — | — | — | — | hard error | Blocked |
| MPC5777C | `e200z759n3` (+ checker) | 2+ | 2 | yes | `mpc5777c` | Partial |
| MPC5777M | heterogeneous | — | — | — | hard error | Blocked |

## 23.2 Processor architecture matrix

| Exact core | Book E | VLE | SPE | SPE2 | EFPU | EFPU2 | Scheduling | ABI |
|---|---|---|---|---|---|---|---|---|
| `e200z0` | no | yes | no | no | no | no | `PPCE200Z0Model` | Partial |
| `e200z0h` | no | yes | no | no | no | no | `PPCE200Z0Model` | Partial |
| `e200z446n3` | yes | optional | — | no | — | — | none applied | Partial |
| `e200z4251n3` | no | yes | no | no | — | scalar | `PPCE200Z4Model` | Partial |
| `e200z4256n3` | no | yes | no | no | no | scalar | `PPCE200Z4256Model` (issue width) | Partial |
| `e200z448n3` | yes | optional | 1.1 | no | — | yes | `PPCE200Z448Model` | Partial |
| `e200z6` | yes | no | — | no | — | — | `PPCE200Z6Model` | Partial |
| `e200z6vle` | yes | yes | — | no | — | — | `PPCE200Z6Model` | Partial |
| `e200z759n3` | — | yes | — | — | — | — | none | Partial |
| `e200z760` | — | yes | — | encodings unverified | — | — | `PPCE200Z760Model` | Partial |

## 23.3 Compiler identifier matrix

| Identifier | Accepted | Canonical processor | Reason |
|---|---|---|---|
| `e200z0` | yes | `e200z0` | e200z0CORERM Rev. 0 |
| `e200z0h` | yes | `e200z0h` | same manual |
| `e200z446n3` | yes | `e200z446n3` | e200z4RM machine name |
| `e200z4` | no | — | family name; lists exact z4 tokens |
| `e200z7`, `e200z759` | no | — | ambiguous; lists exact variants |
| `e200z4251n3` | yes | `e200z4251n3` | MPC5744P |
| `e200z4256n3` | yes | `e200z4256n3` | RM0452 |
| `e200z448n3` | yes | `e200z448n3` | RM0029 |
| `mpc5744p` | yes | `e200z4251n3` | alias |
| `mpc5607b`, `spc560b50` | yes | `e200z0h` | aliases |
| `spc564a80` | yes | `e200z448n3` | alias |
| `spc58nh92` | yes | `e200z4256n3` | alias |
| `mpc5553`, `mpc5554` | yes | `e200z6` | aliases |
| `mpc5566` | yes | `e200z6vle` | alias |
| `mpc5777c` | yes | `e200z759n3` | alias |
| `mpc5777`, `mpc5777m` | no | — | ambiguous / heterogeneous |
| `mpc5748g` | no | — | heterogeneous; needs three ELFs |

## 23.4 Instruction implementation coverage

Methodology: count distinct primary opcodes / forms that the selected core’s
in-tree manual lists as implemented, against assembler acceptance under that
`-mcpu`. Aliases and Pseudos do not count as extra. SPE2 bit patterns remain
unverified (no in-tree opcode manual). LSP is unimplemented.

| Processor | Documented applicable (approx.) | Implemented | Verified | Missing |
|---|---:|---:|---:|---:|
| `e200z0` / `e200z0h` | VLE-only Book E subset per e200z0CORERM | assembler predicates reject SPE | Partial MC/codegen tests | full instruction audit |
| `e200z4256n3` | VLE + scalar EFPU2 | predicates reject vector SPE forms | Partial | full RM0452 opcode audit |
| `e200z448n3` | Book E + VLE + SPE1.1 + EFPU2 | MC/codegen smoke | Partial | full RM0029 audit |
| `e200z760` SPE2 | SPE2 table in backend | encodings present | 0 (no source manual) | opcode verification |

## 23.5 Reference deficiencies

| Silicon/core | Missing document | Document number | Revision | Blocked functionality |
|---|---|---|---|---|
| e200z1 / e200z3 | core RMs | e200z1RM, UM0434 | — | re-audit / new silicon hanging |
| SPE / VLE PIM | zero-byte or absent | SPEPEM, VLEPIM, SPEPIM | — | SPE2 verify; some VLE reloc detail |
| MPC5748G | chip RM | MPC5748GRM | — | boot header / schedule / alias |
| MPC5604P, MPC5534, MPC5746C | any | — | — | CPU, alias, example |
| MPC5644A, MPC5565, MPC5674F, MPC5676R, MPC5777M | chip RM | — | — | alias / support |
| Errata | zero-byte files | various | — | known-errata cells empty |
| Multi-ELF flash merge | tool | `srec_cat` | — | MPC5748G `make flash` |

## 23.6 Verification results

- Tests added (this effort): MC/codegen for `e200z0`, `e200z4256n3`,
  `e200z448n3`; Clang silicon-alias and ambiguous-CPU driver tests; LLD
  `ppc32-emb-spe.s`; reference-app Makefiles.
- Tests modified: existing `-mcpu=e200z4` expectations updated to
  `e200z446n3` / hard-error paths.
- Tests executed (focused): 13/13 e200 core lit tests passed; e200-filtered
  suites 51 passed; all 28 `ppc32` LLD ELF tests passed.
- Tests failed: `Clang :: Driver/ppc-e200-baremetal.c` (expects a different
  `ld.lld` path under `/opt/e200-toolchain`; environment mismatch).
- Tests unresolved: `LLVM :: CodeGen/PowerPC/mpc5748g-empty.ll` (no `RUN:`).
- Outstanding implementation: SDAI16/SDA2I16/MRKREF/BIT_FLD; SPE2 verify;
  SPC56EL60 / MPC5777M / absent-RM parts; `srec_cat` composition.
- Outstanding verification: no cell marked `Verified`; no full opcode census;
  no `llvm-mca` claims where latencies were not printed.
- Hardware verification status: **not run**.
- Reference-based scheduling verification: models only where manuals print
  resources; `PPCE200Z4256Model` records issue width only.

## 23.7 Implementation summary

- Processor variants added: `e200z0`, `e200z0h`, `e200z446n3`, `e200z4256n3`,
  `e200z448n3` (plus prior `e200z4251n3` / z6 / z7 family retained).
- Silicon aliases added: `mpc5607b`, `spc560b50`, `spc564a80`, `spc58nh92`,
  `mpc5553`, `mpc5554`, `mpc5777c`.
- Ambiguous identifiers rejected: `e200z4`, `e200z7`, `e200z759`, `mpc5777`,
  `mpc5777m` (and existing heterogeneous rejects).
- Architectural extensions: VLE-only z0 path; scalar EFPU2 for z4256;
  SPE1.1/EFPU2/GPR64 for z448; HasSPE assembler predicate.
- Scheduling models: `PPCE200Z0Model`, `PPCE200Z4256Model`,
  `PPCE200Z448Model` (no invented latencies; no reuse of z4 model for other
  z4 parts).
- Relocations: LLD EMB SPE 201–215, SDA2REL, RELSDA, NADDR*, RELSEC16,
  RELST_*; SDAI16/SDA2I16/MRKREF/BIT_FLD unsupported by design.
- ABI / compiler-rt: `build_e200_runtimes.sh` extended for accepted CPUs;
  builtins still gated by compiler feature checks.
- Reference applications: `llvm/utils/mpc5744p/`, `llvm/utils/spc58nh92/`;
  MPC5748G composition blocked without `srec_cat`.
- Remaining blockers: absent/zero-length manuals listed in 23.5; SPE2 opcode
  verification; multi-image `srec_cat`; hardware execution.
