#!/bin/sh
# Pack a staged toolchain tree into a Git-named Debian package.
# The filename and Version come from deb-name.sh. Shared-library
# dependencies come from dpkg-shlibdeps.

set -eu

if [ "$#" -ne 3 ]; then
    echo "usage: pack-deb.sh STAGE PREFIX OUTPUT_DIR" >&2
    exit 2
fi

stage=$1
prefix=$2
out_dir=$3

case $prefix in
    /*)
        ;;
    *)
        echo "pack-deb: PREFIX must be absolute" >&2
        exit 1
        ;;
esac

script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
repo=$(CDPATH= cd -- "$script_dir/../.." && pwd)
installed=$stage$prefix

if [ ! -d "$installed/bin" ]; then
    echo "pack-deb: no binaries under $installed/bin" >&2
    exit 1
fi

info=$(cd "$repo" && "$script_dir/deb-name.sh")
filename=$(printf '%s\n' "$info" | sed -n '1p')
version=$(printf '%s\n' "$info" | sed -n '2p')
epoch=$(printf '%s\n' "$info" | sed -n '3p')

chmod -R u=rwX,go=rX "$installed"

set --
for bin in "$installed"/bin/*; do
    [ -f "$bin" ] || continue
    magic=$(od -An -t x1 -N 4 "$bin" | tr -d ' \n')
    if [ "$magic" = "7f454c46" ]; then
        set -- "$@" "$bin"
    fi
done
if [ "$#" -eq 0 ]; then
    echo "pack-deb: no ELF binaries under $installed/bin" >&2
    exit 1
fi

arch=$(dpkg --print-architecture)
size=$(du -sk "$installed" | awk '{print $1}')

ctrl=$(mktemp -d)
trap 'rm -rf "$ctrl"' EXIT
mkdir -p "$ctrl/debian"
cat >"$ctrl/debian/control" <<EOF
Source: powerpc-vle-llvm
Maintainer: powerpc-vle-llvm <powerpc-vle-llvm@localhost>

Package: powerpc-vle-llvm
Architecture: $arch
Description: PowerPC VLE LLVM toolchain for e200
 Clang, LLD, and LLVM tools that target NXP e200 PowerPC cores.
EOF

libopt=
if [ -d "$installed/lib" ]; then
    libopt="-l$installed/lib"
fi

# dpkg-shlibdeps treats a shared library as part of this package only when a
# DEBIAN directory is an ancestor of both the binary and the library. Create
# that directory before the scan so a private SONAME such as libclang.so.24.0git
# is not reported as unpackaged.
#
# Reference: plans/20261211_083821_dpkg-shlibdeps-private-libs.md
mkdir -p "$stage/DEBIAN"

shlibs_out=$ctrl/shlibs.out
(
    cd "$ctrl"
    # shellcheck disable=SC2086
    dpkg-shlibdeps -xpowerpc-vle-llvm $libopt -O "$@" >"$shlibs_out"
)
depends=$(sed -n 's/^shlibs:Depends=//p' "$shlibs_out")

mkdir -p "$stage/DEBIAN"
{
    echo "Package: powerpc-vle-llvm"
    echo "Version: $version"
    echo "Architecture: $arch"
    echo "Section: devel"
    echo "Priority: optional"
    echo "Maintainer: powerpc-vle-llvm <powerpc-vle-llvm@localhost>"
    echo "Installed-Size: $size"
    if [ -n "$depends" ]; then
        echo "Depends: $depends"
    fi
    echo "Description: PowerPC VLE LLVM toolchain for e200"
    echo " Clang, LLD, and LLVM tools that target NXP e200 PowerPC cores."
    echo " Installed under $prefix."
} >"$stage/DEBIAN/control"

mkdir -p "$out_dir"
SOURCE_DATE_EPOCH="$epoch" dpkg-deb --root-owner-group --build \
    "$stage" "$out_dir/$filename"
