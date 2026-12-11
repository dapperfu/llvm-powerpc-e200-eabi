# Working-target compiler-rt and EWL in the Debian package

`make` in DEVKIT-MPC5744P-Examples stops in `make/include.mk` because `powerpc-unknown-eabi-clang -print-libgcc-file-name` reports `/opt/e200_toolchain/lib/clang/24/lib/powerpc-unknown-unknown-eabi/libclang_rt.builtins.a` and that file is absent. The package recipe builds one unsuffixed hard-float e200z4251n3 archive. Clang does not select a directory from `-mcpu`, VLE, or the float ABI, so one archive cannot satisfy every working target. DEVKIT stays unchanged.

## Decisions

- Install into `/opt/e200_toolchain` from `make deb`.
- A working target is a processor the driver accepts with `-mvle` and `-mhard-float`: e200z4201n3, e200z4204n3, e200z4251n3, e200z4256n3, e200z425Bn3, e200z425n3, e200z446n3, e200z448n3, e200z710n3, e200z7260n3, e200z759n3, e200z760.
- One builtins archive per CPU, encoding, and float ABI. Soft and hard for every working CPU. VLE for every working CPU. Classic Book E as well when `e200ClassicProhibited` is false and classic is Required: e200z446n3, e200z448n3, e200z759n3, e200z760. e200z710n3 and e200z425Bn3 stay VLE-only because classic is Unknown.
- EWL C99, math, runtime, semihosting, and UART are built for each VLE hard-float variant and installed in that variant's directory. Headers are shared. A config file next to clang applies them unless `--no-default-config`.
- Both triple spellings: files live under `lib/clang/<major>/lib/powerpc-unknown-unknown-eabi/<cpu>/{vle|booke}/{hard|soft}/`, and `powerpc-unknown-eabi` is a symlink to that directory.
- Restore `compiler-rt/lib/builtins/ppc/savegpr.S` and `restgpr.S`.
- Rebuild the variants with the just-built clang as part of `make deb`. Do not keep the single `LLVM_BUILTIN_TARGETS` archive, or `-print-libgcc-file-name` can return it for the wrong CPU.
- Proof is an in-tree freestanding smoke program and an EWL C program, both linked for every variant. DEVKIT is only run, never edited.

## Driver

`BareMetal::findMultilibs` selects one of those directories from the normalized CPU, `-mvle`/`-mno-vle` (default VLE when `e200DefaultsToVLE`), and `-mhard-float`/`-msoft-float` (default hard). The selected `gccSuffix` is prepended to `getRuntimePath()` so `getCompilerRT` prints `libclang_rt.builtins.a` inside that directory.

## TODOs

- [ ] Add SRS283: every working target has a builtins archive, and a freestanding program and a C program link from the installation.
- [x] Restore the EABI GPR save and restore routines and build them into the 32-bit PowerPC builtins.
- [x] Select the per-target builtins directory in the bare-metal driver, and test `-print-libgcc-file-name`.
- [ ] Build and install every variant, EWL, the triple symlink, and the clang config from `make deb`.
- [x] Add the freestanding smoke program and the EWL program, and link both for every variant before the package is written.
