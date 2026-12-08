# MPC5748G independent cores

The compiler already implements the in-scope half of this architecture. `-mcpu=e200z4204n3` and `-mcpu=e200z210n3` are distinct models in `llvm/lib/Target/PowerPC/PPCProcessors.td`. Family names are not rewritten into them. Core 0 and Core 1 share `e200z4204n3` (VLE, scalar `efs*` in the GPRs, double via a library call). Core 2 is `e200z210n3` (VLE, soft-float, hard-float rejected). Both models stay `NoSchedModel`. `reference/chips/MPC5748G/MPC5748G.md` does not record per-instruction timing from MPC5748GRM, and the MPC5744P itinerary in `llvm/lib/Target/PowerPC/PPCScheduleE200z4.td` is a different core.

What does not belong in LLVM is already there, and it is the change:

- `llvm/utils/mpc5748g/` (Make, CMake, and `start.S`) is a toolchain image description. SSS064 and SRS208 require it. The application Makefile is the place that names each core.
- `PPCELFStreamer` writes a `.e200.cpu` note, and `checkMPC5748GCPU()` in `lld/ELF/Writer.cpp` rejects a link of the two configurations. SSS066 and SRS210 require that. A standard link does not need it. The application links each executable alone.

Numbered requirements stay as written. Successors use the next free UIDs and parent the requirement they replace. Code and tests cite the successor.

## Requirements to add

Leave SSS064, SSS066, SRS208, SRS210, STD086, STD088, and STP022 unchanged.

- **SSS071**, parent SSS064. Keep the family-name rule, the baseline `e200z4` model, and the `mpc5744p` / `mpc5743r` aliases, using the same words as SSS064 for those sentences. Replace the Make/CMake image sentences with: the toolchain shall not provide a Make or CMake description of an MPC5748G image, and shall not require a toolchain build variable to name that image's processor.
- **SSS072**, parent SSS066. The toolchain shall not record an MPC5748G processor name in a relocatable object in order to reject a later link, and shall not reject a link because one object was built for `e200z4204n3` and another for `e200z210n3`. Each link is a standard PowerPC ELF link of the objects the user passes. Keep the sentence that MPC5744P, MPC5743R, and baseline processors are unchanged.
- **SRS222**, parents SRS208 and SSS071. The software shall not contain that Make or CMake image description.
- **SRS223**, parents SRS210 and SSS072. The object writer shall not emit `.e200.cpu`. The linker shall not reject a link of those two processors.
- **STD100**, parent SRS222. The test shall not run `llvm/utils/mpc5748g/`, and that directory shall be absent.
- **STD101**, parent SRS223. An `e200z4204n3` object and an `e200z210n3` object shall have no `.e200.cpu` section. Linking two such objects that do not define the same global shall write an output file.
- **STP024**, parents STP022, SSS071, and SSS072. The suite still covers both cores, the rejected family names, and the excluded sister parts. It shall not require a Make or CMake variable test. It shall require STD100 and STD101.

Update the unnumbered TEXT in `reqs/irs/IRS001.sdoc` (section 1.2 and the interface list in 3.1) so Make and CMake are no longer a toolchain interface for an MPC5748G image. Do not edit IRS054 or any other UID. In `reference/chips/MPC5748G/MPC5748G.md`, replace the two sentences that say a Make or CMake variable inside the image build must be the full core name. The rejected-spelling table stays. The application build is what names `e200z4204n3` or `e200z210n3` on each compiler command.

## Code to remove

- Delete `llvm/utils/mpc5748g/image.mk`, `llvm/utils/mpc5748g/CMakeLists.txt`, and `llvm/utils/mpc5748g/start.S`.
- Remove `ppcNoteELFCPU`, `ppcCurrentELFCPU`, `ELFCPU`, `setELFCPU`, and `emitCPURecord`. Leave `emitAPUInfo` (VLE `.PPC.EMB.apuinfo`, SRS043).
- In `PPCMCTargetDesc.cpp`, drop the `ppcNoteELFCPU` call and the `setELFCPU` / `emitCPURecord` calls in `finish()`. Leave `emitAPUInfo()`.
- In `lld/ELF/Writer.cpp`, remove `checkMPC5748GCPU` and its call.

## Tests to retarget

- `llvm/test/MC/PowerPC/mpc5748g.s`: stop expecting `.e200.cpu`. Check that the section is absent. Keep the VLE, `efsadd`, SPE, Book E, and family-name checks.
- `lld/test/ELF/ppc-mpc5748g.s`: delete every `make` and `cmake` line that uses `llvm/utils/mpc5748g`. Assert that directory is gone. Assemble two objects with distinct globals, link them with `ld.lld -m elf32ppc`, and require an output file.

Do not add a compiler flag, a pass, a schedule model, a boot header, a linker script, or a firmware composer.

## Not in this repository

The application repository owns `main0` / `main1` / `main2`, the four linker scripts, per-core startup, MC_ME release from core 0, `srec_cat`, and flash. This tree does not gain those files. Each application compile is one of `-mcpu=e200z4204n3` or `-mcpu=e200z210n3` on `powerpc-unknown-eabi`. `srec_cat` and existing binutils do the image merge. The three ELF files stay the debug images. Hardware boot, partition programming, and byte-compare of the deployment ELF are tests in that repository, using the GCC tree at `dapperfu/mpc5748G_examples` as the reference for memory layout and startup, not as a SingleElf pattern to copy.
