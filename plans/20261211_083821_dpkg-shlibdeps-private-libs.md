# Fix dpkg-shlibdeps for private libclang

`pack-deb.sh` runs `dpkg-shlibdeps` before `mkdir "$stage/DEBIAN"`. `Dpkg::Path::get_pkg_root_dir` only recognizes a library as part of the package being built when a `DEBIAN` directory is an ancestor of both the binary and the library (`/usr/bin/dpkg-shlibdeps`, the same-package ignore just before the "no dependency information found" error). That directory is absent, so the scan treats the staged library as an unpackaged file.

The staged file `build/deb/stage/opt/e200_toolchain/lib/libclang.so.24.0git` is a symlink to `libclang.so.24.0.0git`. Its SONAME is `libclang.so.24.0git`. The only staged executable that needs it is `powerpc-unknown-eabi-c-index-test`, via `RUNPATH` `$ORIGIN/../lib`. The same failure would hit `libclang-cpp.so.24.0git`, `libLTO.so.24.0git`, and `libRemarks.so.24.0git` if a later binary linked them. System libraries (`libxml2.so.2`, `libz.so.1`, `libc.so.6`) stay on the normal shlibs path.

```mermaid
flowchart TD
  scan["dpkg-shlibdeps scans ELF bins"]
  debian{"stage/DEBIAN exists"}
  same["same package: skip private SONAME"]
  external["shlibs for libc libxml2 zlib"]
  fail["error: no dependency information"]
  scan --> debian
  debian -->|yes| same --> external
  debian -->|no today| fail
```

## Change

In [tools/deb/pack-deb.sh](tools/deb/pack-deb.sh), create `$stage/DEBIAN` before `dpkg-shlibdeps`. Keep writing `DEBIAN/control` after `Depends` is known. Do not pass `--ignore-missing-info`: that would also hide a real missing external library. Do not drop `c-index-test`; the toolchain install includes it, and the missing package root is the defect.

Add a short comment at that `mkdir` in the existing `tools/deb` comment style: two sentences on why the directory must exist first, and a `Reference` to this plan file. No `Req:` line. This does not implement an SRS statement; `SSS042` is the delivery-tree contents, not Debian `Depends`.

## Regression test

Add [tools/deb/test-pack-deb.sh](tools/deb/test-pack-deb.sh), following [tools/deb/test-prefix-bin.sh](tools/deb/test-prefix-bin.sh). Build a private shared library whose SONAME is not in any Debian package, link one executable against it with `$ORIGIN/../lib`, and place both under a fake `$stage/opt/e200_toolchain`. Run `pack-deb.sh` into a temp output directory. The script must exit 0, `dpkg-deb -I` must show `Depends` containing `libc6`, and that field must not name the private SONAME.

Add a `check-pack-deb` target in [Makefile](Makefile), next to `check-prefix-bin`.

## Verify the real package

Re-run [tools/deb/pack-deb.sh](tools/deb/pack-deb.sh) on the existing stage (`build/deb/stage`, prefix `/opt/e200_toolchain`, output `build/deb`). Do not `make clean` and do not reconfigure. Confirm `dpkg-shlibdeps` exits 0 and `dpkg-deb -I` shows package `powerpc-vle-llvm`, a version that starts with a digit, architecture `dpkg --print-architecture`, and `Depends` that includes the system libraries `c-index-test` needs (`libc6`, `libxml2`, `zlib1g`) and does not depend on `powerpc-vle-llvm` itself.

After that package exists, check off the two open items in [plans/20261211_060545_make-deb-package.md](plans/20261211_060545_make-deb-package.md).

## TODOs

- [x] Create `$stage/DEBIAN` before `dpkg-shlibdeps` in `tools/deb/pack-deb.sh`, with a traceability comment.
- [x] Add `tools/deb/test-pack-deb.sh` for a private SONAME and commit it with the pack-deb.sh fix.
- [x] Add a `check-pack-deb` target in the Makefile.
- [ ] Re-run `pack-deb.sh` on the existing stage and confirm `dpkg-deb -I`.
- [ ] Check off the two open items in `plans/20261211_060545_make-deb-package.md`.
