# MPC5748G multicore images

One application builds into three independently linked ELFs, one per core. `srec_cat` is the only way those images become one flash file. There is no unified ELF.

## Decisions

- One application, three links. Core 0 and core 1 are `e200z4204n3`. Core 2 is `e200z210n3`. The same sources may define `main0`, `main1`, and `main2`. Each link calls only its own `mainN`. A function the three images share is compiled once per core, with that core's `-mcpu`, and linked only into that core's ELF.
- A single flash file is an S-record merge. `srec_cat` is the path. The Makefile is the only orchestrator: `core0`, `core1`, and `core2` rebuild one ELF, and `flash` depends on the three S-records. A change to one core rebuilds that ELF and then runs `srec_cat` again. The other two ELFs are left as they are.
- There is no unified ELF, no SingleElf target, and no link of the three cores into one executable. That shape is not a compilation model this toolchain will support. AN4830's one-ELF examples are not a pattern to copy.
- The GCC baseline is the archived S32DS tree in `/projects/mpc5748G_examples/archive/s32ds` and the per-core LLVM scripts beside it. Each archived core was already its own ELF. The debugger launch group loaded the three ELFs, and a single flash file was those records combined. LLVM keeps that split and replaces the family names `e200z4` and `e200z2` with the full core names.
- Do not copy the S32DS code-flash origins. `reference/chips/MPC5748G/MPC5748G.md` records MPC5748GDS Rev. 6, Table 2: code flash is 256 KB blocks from `0x01000000` through `0x0157FFFF`. The archived origins `0x011D0000` and `0x013A0000` sit 64 KB inside a block, so erasing one image would erase the tail of another. LLVM code flash is whole blocks: core 0 at `0x01000000` for 7 blocks, core 1 at `0x011C0000` for 7 blocks, core 2 at `0x01380000` for the last 8 blocks. SRAM stays the archived split, which already matches Table 4: `0x40000000`, `0x40040000`, and `0x40080000`, 256 KB each.
- Boot header and MC_ME values come from that archive, not from a guessed register map. Only the core 0 image contains the header. Reset words and `CADDR` use the linker origins above, with the run bit set. The key sequence stays `0x5AF0` then `0xA50F`. No PIR read until `reference/chips/MPC5748G/MPC5748G.md` records the SPR number from `MPC5748GRM`. Identity on hardware is a debugger halt in `main0`, `main1`, or `main2`.
- Pipeline models stay `NoSchedModel`. Section 7 of the reference note still blocks pipeline timing. No new target attribute, schedule model, or linker flag.
- SSS071 and SRS222 said the toolchain contained no Make description of an MPC5748G image, and STD100 required `llvm/utils/mpc5748g` to be absent. SSS073 replaces SSS071. The family-name rejection stays. The one Make description of the three executables is the new image. SRS223 stays: a link of the two processors is still a standard PowerPC ELF link, and objects still have no `.e200.cpu` note. The Makefile never puts both processors in one link.

## Build products

Sources live in `llvm/utils/mpc5748g/multicore/`. One `app/` directory holds `main0`, `main1`, and `main2` across one or more `.c` files. Each core's link references only its `mainN`, so `--gc-sections` drops the other two from that ELF. A float function is compiled into each image with that image's `-mcpu`: `efsadd` on core 0 and core 1, a library call on core 2.

The Makefile targets are `core0`, `core1`, `core2`, and `flash`. `flash` is an S-record from `srec_cat`, not an ELF.
