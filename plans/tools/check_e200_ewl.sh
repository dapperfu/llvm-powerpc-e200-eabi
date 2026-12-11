#!/bin/bash
# Check the EWL C library of an installed e200 toolchain tree: the archives of
# every VLE runtime variant with hardware floating point, the compile and link
# commands the driver constructs for that variant, and that a copy of the tree
# at another path builds the same program from its own files.
#
# Usage: plans/tools/check_e200_ewl.sh PREFIX
#   PREFIX  the installation tree, e.g. /opt/e200-toolchain or the staged
#           tree of "make deb"
#
# Prints each failure and exits with status 1 if there is one.
set -eu
[ $# -eq 1 ] || { echo "usage: $0 PREFIX" >&2; exit 2; }
# clang reports paths below the real path of its own directory.
PREFIX=$(cd "$1" && pwd -P)
TRIPLE=powerpc-unknown-eabi
NM=$PREFIX/lib/llvm/bin/llvm-nm
READELF=$PREFIX/lib/llvm/bin/llvm-readelf
WORK=$(cd "$(mktemp -d "${TMPDIR:-/tmp}/check_e200_ewl.XXXXXX")" && pwd -P)
trap 'rm -rf "$WORK"' EXIT
failures=0
# Defines fail for the e200 target.
fail() {
  echo "FAIL: $*" >&2
  failures=$((failures + 1))
}

cat > "$WORK/hello.c" <<'EOF'
#include <math.h>
#include <stdio.h>
int main(void) {
  volatile double x = 2.0;
  printf("%f\n", sqrt(x));
  return 0;
}
EOF

# The variants of the tree, one "<dir> <flags>" line each, from its
# multilib.yaml.
# Defines variants for the e200 target.
variants() {
  sed -n -e 's/^- Dir: //p' -e 's/^  Flags: \[\(.*\)\]$/\1/p' \
    "$PREFIX/lib/llvm/lib/clang-runtimes/multilib.yaml" | paste -d ' ' - - |
    tr -d ,
}

# member ARCHIVE SYMBOL: the member of ARCHIVE that defines SYMBOL.
# Defines member for the e200 target.
member() {
  "$NM" -A --defined-only "$1" 2>/dev/null |
    sed -n "s/.*:\([^:]*\): [0-9a-f]* [TW] $2\$/\1/p" | head -n 1
}

# line PATTERN: the number of the first line of stdin that is PATTERN.
# Defines line for the e200 target.
line() {
  grep -n -F -x -e "$1" | head -n 1 | cut -d: -f1
}

# The archives of the variant are all there, and every code section in them
# is VLE code, which llvm-readelf marks with V. Empty sections hold no code.
# Verifies: SRS229
# Verifies: STD108

# Defines check archives for the e200 target.
check_archives() {
  local lib=$PREFIX/lib/llvm/lib/clang-runtimes/$1/lib a bad
  for a in libc.a libc99.a libm.a librt.a libhosted.a libuart_e200.a; do
    [ -f "$lib/$a" ] || fail "$1: no $a"
  done
  bad=$("$READELF" -S --wide "$lib"/lib{c99,m,rt,hosted,uart_e200}.a | awk '
    /^File: / { file = $2 }
    /^ *\[ *[0-9]+\]/ {
      sub(/^ *\[ *[0-9]+\] /, "")
      if ($7 ~ /X/ && $5 !~ /^0+$/ && $7 !~ /V/) print file " " $1
    }')
  [ -z "$bad" ] || fail "$1: code sections that are not VLE: $bad"
}

# For C and C++, the compile command searches the tree's EWL headers before
# clang's own, defines __PPC_EABI__ and includes lib_c99.prefix;
# --no-default-config leaves all three out. A strict C89 compile of hello.c
# succeeds.
# Records the e200 behavior covered by check e200 ewl.
# Verifies: SRS230
# Verifies: STD109

# Defines check compile for the e200 target.
check_compile() {
  local tree=$1 name=$2 driver cmd ewl res at_ewl at_res
  shift 2
  ewl="\"$tree/lib/llvm/bin/../lib/clang-runtimes/ewl/include\""
  res="\"$("$tree/bin/$TRIPLE-clang" "$@" -print-resource-dir 2>/dev/null)/include\""
  for driver in clang clang++; do
    cmd=$("$tree/bin/$TRIPLE-$driver" "$@" -### -c "$WORK/hello.c" 2>&1 |
      grep -F -e '"-cc1"' | tr ' ' '\n')
    at_ewl=$(echo "$cmd" | line "$ewl")
    at_res=$(echo "$cmd" | line "$res")
    if [ -z "$at_ewl" ]; then
      fail "$name: $driver does not search $ewl"
    elif [ -z "$at_res" ] || [ "$at_ewl" -gt "$at_res" ]; then
      fail "$name: $driver does not search $ewl before $res"
    fi
    [ -n "$(echo "$cmd" | line '"__PPC_EABI__=1"')" ] ||
      fail "$name: $driver does not define __PPC_EABI__"
    [ -n "$(echo "$cmd" | line '"lib_c99.prefix"')" ] ||
      fail "$name: $driver does not include lib_c99.prefix"
  done
  if "$tree/bin/$TRIPLE-clang" "$@" --no-default-config -### -c \
    "$WORK/hello.c" 2>&1 |
    grep -q -e clang-runtimes/ewl -e __PPC_EABI__ -e lib_c99.prefix; then
    fail "$name: --no-default-config still names EWL"
  fi
  "$tree/bin/$TRIPLE-clang" "$@" -std=c89 -Wall -Wextra -Werror -pedantic \
    -c "$WORK/hello.c" -o "$WORK/hello.o" ||
    fail "$name: hello.c does not compile"
}

# -lc is the C99, math and runtime libraries of the variant, and links printf
# and sqrt from the variant's own directory (semihosting supplies the
# console); -nostdlib links neither archive.
# Verifies: SRS231
# Verifies: STD110

# Defines check link for the e200 target.
check_link() {
  local tree=$1 name=$2 lib trace
  shift 2
  lib=$tree/lib/llvm/bin/../lib/clang-runtimes/$name/lib
  [ "$(cat "$lib/libc.a")" = 'GROUP ( libc99.a libm.a librt.a )' ] ||
    fail "$name: libc.a is not the group of libc99.a, libm.a and librt.a"
  if trace=$("$tree/bin/$TRIPLE-clang" "$@" "$WORK/hello.o" -nostartfiles \
    -Wl,-e,main -lhosted -Wl,--trace -o "$WORK/hello.elf" 2>&1); then
    echo "$trace" | grep -q -F "$lib/libc99.a($(member "$lib/libc99.a" printf))" ||
      fail "$name: printf is not linked from $lib/libc99.a"
    echo "$trace" | grep -q -F "$lib/libm.a($(member "$lib/libm.a" sqrt))" ||
      fail "$name: sqrt is not linked from $lib/libm.a"
  else
    fail "$name: hello.o does not link: $(echo "$trace" | grep error)"
  fi
  trace=$("$tree/bin/$TRIPLE-clang" "$@" "$WORK/hello.o" -nostdlib \
    -Wl,-e,main -Wl,--trace -o "$WORK/hello.elf" 2>&1) || true
  if echo "$trace" | grep -q -e 'libc99\.a(' -e 'libm\.a('; then
    fail "$name: -nostdlib links EWL"
  fi
}

# The same checks run in a copy of the tree at another path, made of hard
# links where the file system allows it.
# [Req: SRS178]

MOVED=$WORK/moved
cp -al "$PREFIX" "$MOVED" 2>/dev/null ||
  { rm -rf "$MOVED"; cp -a "$PREFIX" "$MOVED"; }

checked=0
while read -r name flags; do
  case " $flags " in *" -mvle "*) ;; *) continue ;; esac
  case " $flags " in *" -mhard-float "*) ;; *) continue ;; esac
  check_archives "$name"
  for tree in "$PREFIX" "$MOVED"; do
    check_compile "$tree" "$name" $flags
    check_link "$tree" "$name" $flags
  done
  checked=$((checked + 1))
done < <(variants)

[ "$checked" -gt 0 ] || fail "no VLE variant in $PREFIX"
if [ "$failures" -gt 0 ]; then
  echo "$0: $failures failures in $checked variants" >&2
  exit 1
fi
echo "$0: EWL checked in $checked variants of $PREFIX and of a copy"
