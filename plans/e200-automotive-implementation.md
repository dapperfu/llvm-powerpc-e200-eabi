# e200 automotive microcontroller support

The specification in [automotive.md](automotive.md) is the requirements text. This plan is how to implement it on the current tree. Work stays in the existing PowerPC backend (`llvm/lib/Target/PowerPC/PPCProcessors.td`, `llvm/lib/TargetParser/PPCTargetParser.cpp`, Clang’s PPC target, LLD’s `lld/ELF/Arch/PPC.cpp`). No second backend, no new LLVM executable, no edits under `reqs/`, and no peripheral SDK.

`reference/` is the only authority. Manuals that exist only under `/projects/reference` or `/projects/qemu/reference` are reported as gaps. They are not copied in and not used as silent substitutes. The citation index [reference/README.md](../reference/README.md) is the inventory of the nested manuals. [e200-capability-matrix.md](e200-capability-matrix.md) is the per-part status.

## What the manuals already establish

Header and table-of-contents reads, not a full instruction audit:

- **MPC5744P** (`reference/chips/MPC5744P/MPC5744PRM-6.1.pdf`): application core `e200z4251n3`, checker `e200z424`, lockstep. Existing alias `mpc5744p` matches that split. Regression target. Schedule is `PPCE200Z4Model` from this manual’s tables, and that model stays specific to this core.
- **MPC5748G**: research note `reference/chips/MPC5748G/MPC5748G.md` plus AN4802 in-tree. Cores 0 and 1 are `e200z4204n3`; core 2 is `e200z210n3`. No lockstep checker. Alias `mpc5748g` is already rejected. `MPC5748GRM` is not in `reference/`, so boot-header and schedule work stays blocked. The example under `llvm/utils/mpc5748g/multicore/` remains the heterogeneous pattern (three ELFs, `srec_cat` to one S-record).
- **MPC5566**: chip RM names `e200z6` with VLE. Alias `mpc5566` → `e200z6vle` and shared `PPCE200Z6Model` stay, then get a regression audit against the “features not supported” section.
- **MPC5553 and MPC5554**: shared RM says both use the `e200z6` core and points at the e200z6 core RM, which is in-tree, plus a “features not supported” section. Table 3-1 of that section is power management, debug, and a PVR halfword, not a different instruction set. Alias `mpc5553` and `mpc5554` to `e200z6`. The token `e200z3` is not a second application core in that table.
- **e200z0 and e200z0h** (`reference/cores/e200z0/E200Z0.pdf`): document `e200z0CORERM`, Rev. 0 (4/2008). `e200z0CORERM_Rev0.pdf` in the same directory is the same bytes. The cover supports both cores. Both are single-issue, 32-bit, VLE-only. The SPE control bit is marked “Not supported on e200z0 or e200z0h”. ISEL and `msync` are implemented. Chapter 4 is the four-stage pipeline, including 1-cycle load latency, a 1-to-4-cycle multiply (the model uses 4), and a 5-to-34-clock divide (the model uses 34). A taken branch with no prediction refills in 2 cycles. `e200z0h` adds a 1-entry branch target buffer, a 4-entry instruction buffer, split instruction and data buses, and non-maskable interrupt behavior. Those differences have no separate cycle count. `-mcpu=e200z0` is the non-h core. `-mcpu=e200z0h` is the other.
- **MPC5607B** (`MPC5607BRM` Rev. 7.2) and **SPC560B50** (RM0017): both print `e200z0h` as the application core. The MPC5607B errata removes the citation of the e200z4 core manual; it is not a second application core. Aliases `mpc5607b` and `spc560b50` select `e200z0h`.
- **SPC564A80** (RM0029) prints one `e200z448n3`. Alias `spc564a80`. The MPC5644A datasheet prints the same core and has no reference manual here, so `mpc5644a` is not an alias.
- **SPC56EL60** (RM0032): lockstep safety platform, host core printed as `e200z4d` and `e200z4`. No n3 configuration name. No alias.
- **SPC58NH92** (RM0452): independent application cores are `e200z4256n3`. Checker `e200z4246` is lockstep only. Alias `spc58nh92`. The feature set is taken from RM0452, not copied from `e200z4251n3`.
- **MPC5674F** datasheet: `e200z7` and SPE2. It does not print `e200z760n3`. There is no chip reference manual in `reference/`. The existing `mpc5674f` → `e200z760` alias stays and is marked unverified.
- **MPC5676R**: no reference manual. AN4175 is not in `reference/`. No alias. The existing `e200z759n3` model is the core manual’s processor, not this chip.
- **MPC5777C** (`MPC5777CRM` Rev. 8): two identical `e200z759n3` application cores. The `e200z758` checker lacks instruction cache, data cache, and Nexus 3+ and is not a compiler CPU. Alias `mpc5777c`. **MPC5777** with no suffix is a hard error. **MPC5777M** is heterogeneous (`e200z7`, `e200z4`, `e200z0`) and is a hard error.
- **MPC5565**: datasheet only. **No file**: MPC5604P, MPC5534, MPC5746C.

SPE2 mnemonics are already in `llvm/lib/Target/PowerPC/PPCInstrSPE2.td`. [e200-spe2-inventory.md](e200-spe2-inventory.md) records that no in-tree manual prints those opcode bits. Encodings stay as they are and are not marked verified. LSP stays unimplemented.

## CPU names

Canonical names are the exact cores the manuals print.

- `e200z7`, `e200z759`, `e200z4`, `mpc5777`, and `mpc5777m` are hard errors that list the documented variants. There is no fallback that picks one member.
- `e200z6` stays the Rev. 0 non-VLE machine. `e200z6vle` stays the VLE name. No third spelling.
- `e200z0` and `e200z0h` are both exact names. They share the VLE-only instruction set.
- `e200z1` and `e200z3` stay as they are. Their core manuals are absent, so this effort does not re-decide them.
- Feature checks follow the existing `e200z4251n3` path: enabling an instruction set the selected core cannot execute is a hard error.
- Case stays significant.

## Implementation order

Each step is one atomic commit, with its tests in that commit. Because `.sdoc` files exist and this effort does not edit `reqs/`, the requirements section is `Requirements: - None` unless the commit changes a function that already cites a UID.

1. Matrix and citation index.
2. Ambiguous names: `e200z446n3`, rejection of `e200z4`, richer `e200z7` / `e200z759` notes, and hard errors for `mpc5777` and `mpc5777m`.
3. Documented cores, one commit per core, plus a silicon alias only when every independent application core is that model.
4. Schedules only where that core’s manual prints pipeline resources and latencies. `PPCE200Z4Model` is not reused for other z4 parts. No invented cycle numbers.
5. ABI relocations defined by the in-tree EABI documents, and the compiler-rt build script extended only for accepted CPUs.
6. Reference applications only for silicon whose boot and memory map are in `reference/`. Composition stays `srec_cat`. If it is absent, the composition demo is reported blocked.
7. Tests and the closing report. Hardware execution is not run.

## Gaps recorded up front

- Core manuals missing or not the instruction encoding: `e200z1RM.pdf`, UM0434 (`e200z3`), `SPEPEM.pdf`, `VLEPIM.pdf`, `SPEPIM.pdf`, Book E and PEM originals, `E500ABIUG.pdf`.
- Chip manuals absent: MPC5604P, MPC5534, MPC5746C, MPC5565 RM, MPC5644A RM, MPC5674F RM, MPC5676R RM, MPC5777M RM, `MPC5748GRM`.
- SPE2 opcode verification has no source manual in `reference/`.
- `S32R274-Series-Reference-Manual-4.pdf` does not open. It is not one of the requested parts.
