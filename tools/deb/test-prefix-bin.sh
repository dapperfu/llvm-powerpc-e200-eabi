#!/bin/sh
# Purpose: Check that staged toolchain executables gain the powerpc-unknown-eabi- prefix and that the package path stays /opt/e200_toolchain.
# Rationale: The rename and the install path can be checked on a fake bin directory, without building LLVM.
# Assumptions: prefix-bin.sh is the program make deb runs, and GNU make is on PATH.
# Constraints: The test does not configure or compile the toolchain.
# Reference: plans/20261210_211313_deb-install-prefix.md
# Reference: Req: SRS133, plans/20261211_110105_deb-compiler-rt-builtins.md
# Reference: Req: SRS134, plans/20261211_110105_deb-compiler-rt-builtins.md

set -eu

script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
repo=$(CDPATH= cd -- "$script_dir/../.." && pwd)
script=$script_dir/prefix-bin.sh
prefix=powerpc-unknown-eabi-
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
    fail "prefix-bin.sh is not executable"
fi

grep -F 'override PREFIX := /opt/e200_toolchain' "$repo/Makefile" >/dev/null \
    || fail "Makefile PREFIX is not /opt/e200_toolchain"
grep -F 'override TOOL_PREFIX := powerpc-unknown-eabi-' "$repo/Makefile" >/dev/null \
    || fail "Makefile TOOL_PREFIX is not powerpc-unknown-eabi-"

install_line=$(make -C "$repo" -n deb PREFIX=/tmp/not-the-package TOOL_PREFIX=host- 2>/dev/null \
    | grep -F 'CMAKE_INSTALL_PREFIX=' || true)
case $install_line in
    *"CMAKE_INSTALL_PREFIX='/opt/e200_toolchain'"*)
        ;;
    *)
        fail "make deb does not install to /opt/e200_toolchain: $install_line"
        ;;
esac
prefix_line=$(make -C "$repo" -n deb PREFIX=/tmp/not-the-package TOOL_PREFIX=host- 2>/dev/null \
    | grep -F 'prefix-bin.sh' || true)
case $prefix_line in
    *"powerpc-unknown-eabi-"*)
        ;;
    *)
        fail "make deb does not pass powerpc-unknown-eabi-: $prefix_line"
        ;;
esac
case $prefix_line in
    *"/opt/e200_toolchain/bin"*)
        ;;
    *)
        fail "make deb does not prefix /opt/e200_toolchain/bin: $prefix_line"
        ;;
esac

recipe=$(make -C "$repo" -n deb 2>/dev/null || true)
printf '%s\n' "$recipe" | grep -F "LLVM_BUILTIN_TARGETS='powerpc-unknown-unknown-eabi'" >/dev/null \
    || fail "make deb does not build builtins for powerpc-unknown-unknown-eabi"
printf '%s\n' "$recipe" | grep -F 'COMPILER_RT_BAREMETAL_BUILD=ON' >/dev/null \
    || fail "make deb does not build bare-metal builtins"
printf '%s\n' "$recipe" | grep -F -- '-mcpu=e200z4251n3' >/dev/null \
    || fail "make deb builtins are not built for e200z4251n3"
printf '%s\n' "$recipe" | grep -F -- '-mvle' >/dev/null \
    || fail "make deb builtins are not built with VLE"
printf '%s\n' "$recipe" | grep -F -- '-mhard-float' >/dev/null \
    || fail "make deb builtins are not built with hardware floating point"

if "$script" >/dev/null 2>&1; then
    fail "prefix-bin.sh accepted no arguments"
fi

mkdir -p "$tmp/bin" "$tmp/lib"
printf '#!/bin/sh\n' >"$tmp/bin/clang"
chmod 755 "$tmp/bin/clang"
ln -s clang "$tmp/bin/clang++"
printf 'lld\n' >"$tmp/bin/lld"
ln -s lld "$tmp/bin/ld.lld"
printf 'ar\n' >"$tmp/bin/llvm-ar"
printf 'opt\n' >"$tmp/bin/${prefix}opt"
ln -s ../lib/foo "$tmp/bin/helper"
ln -s /usr/bin/true "$tmp/bin/abs"

"$script" "$tmp/bin" "$prefix"

for name in clang clang++ lld ld.lld llvm-ar helper abs; do
    if [ -e "$tmp/bin/$name" ] || [ -L "$tmp/bin/$name" ]; then
        fail "unprefixed name remains: $name"
    fi
done

test -f "$tmp/bin/${prefix}clang" || fail "missing ${prefix}clang"
test -L "$tmp/bin/${prefix}clang++" || fail "missing ${prefix}clang++"
test "$(readlink "$tmp/bin/${prefix}clang++")" = "${prefix}clang" \
    || fail "clang++ does not point at ${prefix}clang"
test -f "$tmp/bin/${prefix}lld" || fail "missing ${prefix}lld"
test "$(readlink "$tmp/bin/${prefix}ld.lld")" = "${prefix}lld" \
    || fail "ld.lld does not point at ${prefix}lld"
test "$(readlink "$tmp/bin/${prefix}ld")" = "${prefix}lld" \
    || fail "ld does not point at ${prefix}lld"
test -f "$tmp/bin/${prefix}llvm-ar" || fail "missing ${prefix}llvm-ar"
test -f "$tmp/bin/${prefix}opt" || fail "existing prefixed name was renamed"
test ! -e "$tmp/bin/${prefix}${prefix}opt" || fail "prefixed name was prefixed again"
test "$(readlink "$tmp/bin/${prefix}helper")" = ../lib/foo \
    || fail "relative path symlink was rewritten"
test "$(readlink "$tmp/bin/${prefix}abs")" = /usr/bin/true \
    || fail "absolute symlink was rewritten"

"$script" "$tmp/bin" "$prefix"
test ! -e "$tmp/bin/${prefix}${prefix}clang" || fail "second run doubled the prefix"
ok "rename"

mkdir -p "$tmp/plain/bin"
printf 'x\n' >"$tmp/plain/bin/clang"
"$script" "$tmp/plain/bin" "$prefix"
if [ -e "$tmp/plain/bin/${prefix}ld" ] || [ -L "$tmp/plain/bin/${prefix}ld" ]; then
    fail "ld alias created without lld"
fi
ok "no ld alias without lld"

if "$script" "$tmp/bin" 'a/b-' >/dev/null 2>&1; then
    fail "prefix containing / was accepted"
fi
ok "reject slash"

mkdir -p "$tmp/with-dir/sub"
if "$script" "$tmp/with-dir" "$prefix" >/dev/null 2>&1; then
    fail "directory under bin was accepted"
fi
ok "reject directory"

ok "prefix-bin"
