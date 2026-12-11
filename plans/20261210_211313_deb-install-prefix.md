# Debian install path and tool prefix

`make deb` installs the toolchain tree at `/opt/e200_toolchain`. Every file in that tree's `bin` directory is renamed so the name starts with `powerpc-unknown-eabi-`. Unprefixed names are not left behind, so putting that directory on `PATH` does not shadow host `clang`, `ld`, or `llvm-ar`.

When the staged `bin` has `lld` or `ld.lld` and has no `ld`, the rename also adds `powerpc-unknown-eabi-ld`. The clang driver looks up `<triple>-ld` before the host linker. A name that already has the prefix is left as it is, and a second run does not prefix it again.

The EWL CMake toolchain file uses `/opt/e200_toolchain` and those prefixed tool names when `EWL_LLVM_ROOT` and `POWERPC_VLE_LLVM` are unset.

## TODOs

- [x] Add `tools/deb/prefix-bin.sh` to rename `bin` entries and add the `ld` alias.
- [x] Point `make deb` at `/opt/e200_toolchain` and run the rename before the manifest.
- [x] Add `tools/deb/test-prefix-bin.sh` and run it.
- [ ] Select the prefixed compilers in `third-party/e200_ewl2/cmake/powerpc-vle-llvm.cmake`.
- [ ] Update `third-party/e200_ewl2/README.md` to the new root and tool names.
- [ ] Register the new and changed files in `reqs/trace/file_register.tsv`.
