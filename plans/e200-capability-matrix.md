# e200 capability matrix

Status words: `N/A`, `Missing`, `Partial`, `Implemented`, `Verified`, `Blocked`.

`Verified` requires a check against the manual and a test that encodes that check. An existing test is not enough on its own. Hardware execution is not run. This file starts from the manuals in `reference/` and is updated when a later commit lands the model, the schedule, or the alias.

| Part | Exact core | Physical cores | Independent application cores | Lockstep | Documents | Alias | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| MPC5744P | `e200z4251n3`; checker `e200z424` | 2 | 1 | yes | `chips/MPC5744P/MPC5744PRM-6.1.pdf` ch. 14–15 | `mpc5744p` → `e200z4251n3` | Partial |
| MPC5604P | — | — | — | — | no file | none | Missing |
| MPC5607B | `e200z0h` | 1 | 1 | no | `chips/MPC5607B/MPC5607BRM.pdf` Rev. 7.2. The errata removes the e200z4 manual citation | `mpc5607b` → `e200z0h` | Partial |
| SPC560B50 | `e200z0h` | 1 | 1 | no | `chips/SPC560Bxx/RM0017.pdf` | `spc560b50` → `e200z0h` | Partial |
| MPC5748G | `e200z4204n3`, `e200z210n3` | 3 | 3 | no | `chips/MPC5748G/MPC5748G.md`, AN4802. `MPC5748GRM` absent | `mpc5748g` rejected | Blocked |
| MPC5746C | — | — | — | — | no file | none | Missing |
| MPC5534 | — | — | — | — | no file | none | Missing |
| MPC5644A | datasheet prints `e200z448n3` | — | — | — | datasheet only; no reference manual | none | Blocked |
| SPC564A80 | `e200z448n3` | 1 | 1 | no | `chips/SPC564A80/RM0029.pdf` | `spc564a80` → `e200z448n3` | Partial |
| SPC58NH92 | `e200z4256n3`; checker `e200z4246` | lockstep pair | 1 | yes | `chips/SPC58NH92/RM0452_SPC58NH92.pdf` | `spc58nh92` → `e200z4256n3` | Partial |
| SPC56EL60 | printed `e200z4`, `e200z4d`, `e200z4xx` | lockstep pair | 1 | yes | `chips/SPC56EL60/RM0032.pdf`. No n3 token | none | Blocked |
| MPC5553 | `e200z6` | 1 | 1 | no | `chips/MPC5553/MPC5553_MPC5554_RM.pdf` Rev. 5.1 | `mpc5553` → `e200z6` | Partial |
| MPC5554 | `e200z6` | 1 | 1 | no | same shared RM | `mpc5554` → `e200z6` | Partial |
| MPC5565 | datasheet defers to an absent RM | — | — | — | datasheet only | none | Blocked |
| MPC5566 | `e200z6` with VLE (`e200z6vle`) | 1 | 1 | no | `chips/MPC5566/MPC5566RM.pdf` | `mpc5566` → `e200z6vle` | Partial |
| MPC5674F | datasheet prints `e200z7` and SPE2, not `e200z760n3` | — | — | — | no chip reference manual | `mpc5674f` → `e200z760` stays, unverified | Blocked |
| MPC5676R | — | — | — | — | no RM; `AN4175.pdf` absent | none. `e200z759n3` is not this chip | Missing |
| MPC5777 | — | — | — | — | no unsuffixed manual. C and M differ | hard error | Blocked |
| MPC5777C | `e200z759n3`; checker `e200z758` | 2 application + checker | 2, same ISA | yes | `chips/MPC5777C/MPC5777CRM_Rev8.pdf` | `mpc5777c` → `e200z759n3` | Partial |

Silicon aliases `mpc5607b`, `spc560b50`, `spc564a80`, `spc58nh92`, `mpc5553`, `mpc5554`, and `mpc5777c` are implemented.
| MPC5777M | `e200z7`, `e200z4` I/O, `e200z0` | heterogeneous | more than one ISA | checker on one z7 | datasheet only | hard error | Blocked |

## Cores

| Core | Instruction set from the in-tree manual | Schedule | Status |
| --- | --- | --- | --- |
| `e200z0` | e200z0CORERM Rev. 0: VLE only, ISEL, `msync`, no SPE | `PPCE200Z0Model` (chapter 4) | Partial |
| `e200z0h` | same instruction set; BTB, 4-entry buffer, split buses, NMI | `PPCE200Z0Model` (same cycle numbers) | Partial |
| `e200z446n3` | e200z4RM Rev. 0 machine. `-mcpu=e200z4` is not this name | no pipeline table applied yet | Partial |
| `e200z4251n3` | MPC5744P RM ch. 15 | `PPCE200Z4Model`, this core only | Partial |
| `e200z4256n3` | RM0452: VLE only, scalar EFPU2, dual issue. Latencies not printed | `PPCE200Z4256Model` (issue width only) | Partial |
| `e200z448n3` | RM0029: Book E and per-page VLE, SPE 1.1, EFPU2, 64-bit GPR file. One load-to-use bubble | `PPCE200Z448Model` | Partial |
| `e200z6` | e200z6RM Rev. 0, non-VLE | `PPCE200Z6Model` | Partial |
| `e200z6vle` | e200z6 with VLE addendum; MPC5566 | same model | Partial |
| `e200z759n3` | e200z759n3CRM | no schedule. Not the z760 model | Partial |
| `e200z760` | e200z760RM. SPE2 encodings are not verified | `PPCE200Z760Model` | Partial |
| `e200z1`, `e200z3` | core manuals absent. Left as they are | none | Blocked |

## Reference applications

| Silicon | Directory | ELFs | Composition | Status |
|---|---|---|---|---|
| MPC5744P | `llvm/utils/mpc5744p/` | one (lockstep) | `llvm-objcopy` S-record | Partial |
| SPC58NH92 | `llvm/utils/spc58nh92/` | one (lockstep) | `llvm-objcopy` S-record | Partial |
| MPC5748G | `llvm/utils/mpc5748g/multicore/` | three | `srec_cat` | Blocked (`srec_cat` not on PATH; `make flash` reports it) |

Parts without a boot/memory map in `reference/` have no example.

## ABI / LLD relocations

In-tree authorities: `reference/abi/Power-Arch-32-bit-ABI-supp-1.0-Embedded.pdf` and `reference/PPCEABI.pdf` (when present). LLD (`lld/ELF/Arch/PPC.cpp`) applies `R_PPC_EMB_SDA21`, `R_PPC_EMB_SDA2REL`, `R_PPC_EMB_RELSDA`, `R_PPC_EMB_NADDR*`, `R_PPC_EMB_RELSEC16`, `R_PPC_EMB_RELST_*`, and `R_PPC_EMB_SPE_*` (201–215). `R_PPC_EMB_SDAI16`, `R_PPC_EMB_SDA2I16`, `R_PPC_EMB_MRKREF`, and `R_PPC_EMB_BIT_FLD` stay unsupported (need linker pointer slots or field descriptors not expanded here). `R_PPC_VLE_*` details that exist only in the zero-byte `VLEPIM.pdf` stay blocked beyond what is already implemented. compiler-rt variant list in `plans/tools/build_e200_runtimes.sh` includes the accepted cores from this effort.

## Not marked verified

SPE2 opcode bits, LSP encodings, VLE relocation details that exist only in the absent `VLEPIM.pdf`, and every hardware-execution cell.
