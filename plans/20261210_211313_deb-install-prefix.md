# Debian install path and tool prefix

`make deb` installs the toolchain tree at `/opt/e200_toolchain`. Every file in that tree's `bin` directory is renamed so the name starts with `powerpc-unknown-eabi-`. Unprefixed names are not left behind, so putting that directory on `PATH` does not shadow host `clang`, `ld`, or `llvm-ar`.

When the staged `bin` has `lld` or `ld.lld` and has no `ld`, the rename also adds `powerpc-unknown-eabi-ld`. The clang driver looks up `<triple>-ld` before the host linker. A name that already has the prefix is left as it is, and a second run does not prefix it again.

`third-party/e200_ewl2` is a separate Git repository. This package change does not move that submodule. Its toolchain file still looks for `/opt/nxp/powerpc-vle-llvm/bin/clang` unless `EWL_LLVM_ROOT` or `POWERPC_VLE_LLVM` is set.

## TODOs

- [x] Add `tools/deb/prefix-bin.sh` to rename `bin` entries and add the `ld` alias.
- [x] Point `make deb` at `/opt/e200_toolchain` and run the rename before the manifest.
- [x] Add `tools/deb/test-prefix-bin.sh` and run it.
- [x] Leave the `third-party/e200_ewl2` submodule pointer unchanged.
- [x] Register the new and changed files in `reqs/trace/file_register.tsv`.
