#!/bin/sh
# Purpose: Check that a private shared library staged with its binary does not stop dpkg-shlibdeps.
# Rationale: The toolchain ships libclang in the same package as c-index-test, and that library has no Debian shlibs file.
# Assumptions: gcc, readelf, and dpkg-deb are on PATH, and pack-deb.sh is the program make deb runs.
# Constraints: The test builds a tiny ELF pair. It does not configure or compile LLVM.
# Reference: plans/20261211_083821_dpkg-shlibdeps-private-libs.md

set -eu

script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
script=$script_dir/pack-deb.sh
soname=libe200packpriv.so.9
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

fail() {
    echo "FAIL: $*" >&2
    exit 1
}

ok() {
    echo "ok: $*"
}

if [ ! -x "$script" ]; then
    fail "pack-deb.sh is not executable"
fi

for cmd in gcc readelf dpkg-deb dpkg; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        fail "$cmd is not on PATH"
    fi
done

prefix=/opt/e200-toolchain
stage=$tmp/stage
out=$tmp/out
src=$tmp/src
installed=$stage$prefix
mkdir -p "$src" "$installed/bin" "$installed/lib" "$out"

printf '%s\n' 'int e200_pack_priv(void) { return 1; }' >"$src/priv.c"
printf '%s\n' 'int e200_pack_priv(void);' 'int main(void) { return e200_pack_priv(); }' >"$src/main.c"

gcc -shared -fPIC -Wl,-soname,"$soname" -o "$installed/lib/$soname" "$src/priv.c"
ln -s "$soname" "$installed/lib/libe200packpriv.so"
gcc -o "$installed/bin/e200-pack-priv" "$src/main.c" \
    -L"$installed/lib" -le200packpriv -Wl,-rpath,'$ORIGIN/../lib'

got_soname=$(readelf -d "$installed/lib/$soname" | sed -n 's/.*Library soname: \[\(.*\)\]/\1/p')
if [ "$got_soname" != "$soname" ]; then
    fail "private library SONAME is $got_soname"
fi
if ! readelf -d "$installed/bin/e200-pack-priv" | grep -F "[$soname]" >/dev/null; then
    fail "executable does not need $soname"
fi

"$script" "$stage" "$prefix" "$out"

deb=
for candidate in "$out"/*.deb; do
    [ -f "$candidate" ] || continue
    if [ -n "$deb" ]; then
        fail "more than one package in $out"
    fi
    deb=$candidate
done
if [ -z "$deb" ]; then
    fail "pack-deb.sh wrote no .deb"
fi

depends=$(dpkg-deb -f "$deb" Depends)
case $depends in
    *libc6*)
        ;;
    *)
        fail "Depends does not contain libc6: $depends"
        ;;
esac
case $depends in
    *libe200packpriv*)
        fail "Depends names the private SONAME: $depends"
        ;;
esac
case $depends in
    *powerpc-vle-llvm*)
        fail "Depends names powerpc-vle-llvm: $depends"
        ;;
esac

ok "private SONAME packaged with libc6"
