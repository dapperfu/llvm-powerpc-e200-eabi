#!/bin/bash
# Check an installed e200 toolchain tree.
#
# Usage: tools/e200/smoke/check.sh PREFIX
#
# The variant list is read from tools/deb/build-e200-runtimes.sh. For every
# variant: -print-libgcc-file-name with -rtlib=compiler-rt must name a file
# that exists, and freestanding.c (which needs __divdi3) must link against
# it. -nostdlib drops -rtlib=compiler-rt, so the archive is passed on the
# link line, and --no-default-config keeps the EWL configuration out. For
# every VLE hard-float variant ewl.c (printf and sqrt) must link with the
# default configuration, -nostartfiles and -lhosted. -nolibc is not used: it
# still asks for crt0.o.
#
# Every archive must also define _savegpr_14 and _restgpr_14.
#
# Implements: SRS291
# Verifies: SRS289
# Verifies: SRS285
# Verifies: SRS286
# Verifies: SRS287
# Verifies: SRS230
# Verifies: SRS231
set -eu
[ $# -eq 1 ] || { echo "usage: $0 PREFIX" >&2; exit 2; }
PREFIX=$1
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
CC=$PREFIX/bin/powerpc-unknown-eabi-clang
OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT
fail=0
count=0

variants=$(sed -n '/^VARIANTS="/,/^"/{/^[a-z0-9A-Z]/p}' \
  "$ROOT/tools/deb/build-e200-runtimes.sh" | grep -v '^VARIANTS')
[ -n "$variants" ] || { echo "$0: no variants found" >&2; exit 1; }

while read -r cpu enc fp; do
  vleflag=-mno-vle; [ "$enc" = vle ] && vleflag=-mvle
  flags="--target=powerpc-unknown-eabi -mcpu=$cpu -mbig-endian -mregnames $vleflag -m$fp-float"
  name=$cpu-$enc-$fp
  count=$((count + 1))
  lib=$("$CC" $flags -rtlib=compiler-rt -print-libgcc-file-name)
  if [ ! -f "$lib" ]; then
    echo "FAIL $name: $lib does not exist"; fail=1; continue
  fi
  case "$lib" in
    */$cpu/$enc/$fp/libclang_rt.builtins.a) ;;
    *) echo "FAIL $name: $lib is not in $cpu/$enc/$fp"; fail=1; continue ;;
  esac
  for sym in _savegpr_14 _restgpr_14; do
    if ! "$PREFIX/bin/powerpc-unknown-eabi-llvm-nm" --defined-only "$lib" \
        2> /dev/null | grep -q " T $sym\$"; then
      echo "FAIL $name: $sym is not defined in $lib"; fail=1; continue 2
    fi
  done
  if ! "$CC" $flags --no-default-config -nostdlib -fuse-ld=lld \
      "$HERE/freestanding.c" "$lib" -o "$OUT/$name.elf" 2> "$OUT/$name.log"; then
    echo "FAIL $name: freestanding link"; cat "$OUT/$name.log"; fail=1; continue
  fi
  if [ "$enc" = vle ] && [ "$fp" = hard ]; then
    if ! "$CC" $flags -nostartfiles -fuse-ld=lld "$HERE/ewl.c" -lhosted \
        -o "$OUT/$name-ewl.elf" 2> "$OUT/$name-ewl.log"; then
      echo "FAIL $name: EWL link"; cat "$OUT/$name-ewl.log"; fail=1; continue
    fi
  fi
  echo "ok   $name"
done <<< "$variants"

[ "$fail" -eq 0 ] || { echo "$0: failures in $PREFIX" >&2; exit 1; }
echo "$0: $count variants checked in $PREFIX"
