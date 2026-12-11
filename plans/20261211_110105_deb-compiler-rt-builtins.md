# Build e200 compiler-rt builtins in the Debian package

`compiler-rt/` is in this tree. [`Makefile`](../Makefile) `deb` configures `-DLLVM_ENABLE_PROJECTS='clang;lld'` and leaves `LLVM_ENABLE_RUNTIMES` empty. [`build/llvm/CMakeCache.txt`](../build/llvm/CMakeCache.txt) records `LLVM_TOOL_COMPILER_RT_BUILD=FALSE` and an empty `LLVM_EXTERNAL_COMPILER_RT_SOURCE_DIR`. `cmake --install` therefore has no `libclang_rt.builtins.a`. Hello_World_FreeRTOS stops because clang prints `/opt/e200_toolchain/lib/clang/24/lib/powerpc-unknown-unknown-eabi/libclang_rt.builtins.a` and that file is absent.

CMake does not build a sibling directory unless it is named. [`llvm/CMakeLists.txt`](../llvm/CMakeLists.txt) keeps compiler-rt out of `LLVM_ALL_PROJECTS` and wires `../compiler-rt` only for a project listed in `LLVM_ENABLE_PROJECTS`. The deprecated in-tree `LLVM_ENABLE_PROJECTS=compiler-rt` compiles with the host compiler. `LLVM_ENABLE_RUNTIMES=compiler-rt` with no target list builds the default runtime for `x86_64-unknown-linux-gnu`, while this clang is `LLVM_TARGETS_TO_BUILD=PowerPC`.

## Change

Pass `-DLLVM_BUILTIN_TARGETS=powerpc-unknown-unknown-eabi` from `deb`. Do not set `LLVM_ENABLE_RUNTIMES`. [`llvm/runtimes/CMakeLists.txt`](../llvm/runtimes/CMakeLists.txt) then builds `compiler-rt/lib/builtins` with the just-built clang and does not configure a host runtime. `LLVM_ENABLE_PER_TARGET_RUNTIME_DIR` is already on, so the archive installs at `lib/clang/<major>/lib/powerpc-unknown-unknown-eabi/libclang_rt.builtins.a`.

Forward these through `BUILTINS_<triple>_`:

- `COMPILER_RT_BAREMETAL_BUILD=ON`
- `COMPILER_RT_BUILTINS_ENABLE_PIC=OFF`
- `COMPILER_RT_INCLUDE_TESTS=OFF`
- `CMAKE_SYSTEM_NAME=Generic`
- `CMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY`
- C, C++, and assembler flags: `--target=powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 -mbig-endian -mvle -mregnames -mhard-float -ffreestanding`

Install `compiler-rt/LICENSE.TXT` next to the other licence texts. Reconfigure `build/llvm` without `make clean`, pack the `.deb`, and install it. `powerpc-unknown-eabi-clang -print-libgcc-file-name` with the example flags must print a file that exists, and Hello_World_FreeRTOS must get past the builtins check.

One hard-float e200z4251n3 archive matches this failure and SRS134. A soft-float archive and driver multilib (SRS108, SRS138) stay a later change.

## TODOs

- [x] Pass the e200 builtins target and its flags from `make deb`, and install the compiler-rt licence.
- [x] Reconfigure, build, and pack without `make clean`, then confirm the archive is in the package and on the path clang prints.
- [ ] Install the package and rebuild Hello_World_FreeRTOS past the builtins check.

## Result

`make deb` wrote `build/deb/powerpc-vle-llvm~git20261211.ab0743d2b289.deb`. The package contains `lib/clang/24/lib/powerpc-unknown-unknown-eabi/libclang_rt.builtins.a`. `__moddi3` in that archive is big-endian PowerPC and its `.text` section has `SHF_PPC_VLE`. The build-tree clang prints that path from `-print-libgcc-file-name` for the example flags, and the file is there.

Installing the package needs a sudo password, which this session does not have. Pointing Hello_World_FreeRTOS at the staged tree gets past the builtins check and compiles until `src/Vector.c` inline asm `.section .core_exceptions_table, "axv"`. The ELF assembler reports `unknown flag` for `v`. That flag is the GNU VLE section flag. It is a later assembler gap, not a missing builtins archive.

Later commits on this branch replace the single `LLVM_BUILTIN_TARGETS` configure with [`tools/deb/build-e200-runtimes.sh`](../tools/deb/build-e200-runtimes.sh). `make deb` now clears `LLVM_BUILTIN_TARGETS` and builds one archive per CPU, encoding, and float ABI after clang is installed. The `.deb` named above is the single-archive package from the earlier recipe.
