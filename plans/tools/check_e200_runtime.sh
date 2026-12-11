#!/usr/bin/env bash
# Check the e200z4251n3 runtime library of a build or installed tree: every
# code section that is not empty carries the VLE flag, the whole archive
# decodes for e200z4251n3 with no unknown word and no privileged instruction,
# it needs no symbol outside itself but memcpy, memmove, memset and memcmp,
# and it defines every helper of the IRS runtime interface.
#
# Usage: plans/tools/check_e200_runtime.sh RUNTIMES BIN
#   RUNTIMES  the triple runtime directory, e.g.
#             /opt/e200-toolchain/lib/clang/<major>/lib/powerpc-unknown-unknown-eabi
#   BIN       the directory of llvm-readelf, llvm-objdump, llvm-nm, llvm-mc
#             and ld.lld
#
# Prints each failure and exits with status 1 if there is one.

set -eu
[ $# -eq 2 ] || { echo "usage: $0 RUNTIMES BIN" >&2; exit 2; }
ARCHIVE=$1/e200z4251n3/vle/hard/libclang_rt.builtins.a
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
failures=0
# Defines fail for the e200 target.
fail() {
  echo "FAIL: $*" >&2
  failures=$((failures + 1))
}

# Verifies: SRS134
# Defines check runtime for the e200 target.
check_runtime() {
  local bad dis
  [ -f "$ARCHIVE" ] || { fail "no $ARCHIVE"; return; }
  # llvm-readelf splits "[ 2]" into two fields, so the size is field 7.
  bad=$("$2/llvm-readelf" -S "$ARCHIVE" |
    awk '/ AX/ && !/AXV/ && $7 != "000000" { print $3 }' | sort -u)
  [ -z "$bad" ] || fail "code sections that are not VLE: $bad"
  dis=$("$2/llvm-objdump" -d --no-show-raw-insn --mcpu=e200z4251n3 "$ARCHIVE")
  if echo "$dis" | grep -q -E '<unknown>'; then
    fail "words that do not decode for e200z4251n3"
  fi
  if echo "$dis" | grep -q -w -E \
    'mtmsr|mfmsr|wrtee|wrteei|rfi|se_rfi|rfci|se_rfci|rfdi|se_rfdi|rfmci|se_rfmci|tlbwe|tlbre|tlbsx|tlbivax|tlbsync'; then
    fail "privileged instructions"
  fi
}

# The library needs no symbol it does not define except the block memory
# functions of the IRS, which the C library supplies.
# Verifies: SRS135
# Defines check undefined for the e200 target.
check_undefined() {
  local undef def extra
  [ -f "$ARCHIVE" ] || return
  undef=$("$2/llvm-nm" -u "$ARCHIVE" | awk 'NF == 2 { print $2 }' | sort -u)
  def=$("$2/llvm-nm" -g --defined-only "$ARCHIVE" |
    awk 'NF == 3 { print $3 }' | sort -u)
  extra=$(comm -23 <(echo "$undef") <(echo "$def") |
    grep -v -x -E 'memcpy|memmove|memset|memcmp' || true)
  [ -z "$extra" ] || fail "undefined symbols outside the IRS set:" $extra
}

# A program that references every helper of the IRS runtime interface (the
# list of e200-runtime-calls.c) links with the library alone; only the block
# memory functions, which the C library supplies, stay undefined.
# Verifies: SRS133
# Defines check complete for the e200 target.
check_complete() {
  local list work missing
  list=$ROOT/clang/test/CodeGen/PowerPC/e200-runtime-calls.c
  [ -f "$ARCHIVE" ] || return
  [ -f "$list" ] || { fail "no $list"; return; }
  work=$(mktemp -d "${TMPDIR:-/tmp}/check_e200_runtime.XXXXXX")
  {
    echo '.globl _start'
    echo '_start: se_blr'
    echo '.data'
    sed -n '/^\/\/--- allowed.txt/,/^\/\/---/p' "$list" |
      grep -v '^//' | grep . | grep -v -x -E 'memcpy|memmove|memset|memcmp' |
      sed 's/^/.long /'
  } > "$work/all.s"
  "$2/llvm-mc" -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 \
    -filetype=obj "$work/all.s" -o "$work/all.o"
  missing=$("$2/ld.lld" --error-limit=0 "$work/all.o" "$ARCHIVE" \
    -o "$work/all.elf" 2>&1 | sed -n 's/.*undefined symbol: //p' | sort -u |
    grep -v -x -E 'memcpy|memmove|memset|memcmp' || true)
  rm -rf "$work"
  [ -z "$missing" ] || fail "helpers the library does not define:" $missing
}

check_runtime "$1" "$2"
check_undefined "$1" "$2"
check_complete "$1" "$2"
if [ "$failures" -gt 0 ]; then
  echo "$0: $failures failures" >&2
  exit 1
fi
echo "$0: $ARCHIVE passes the runtime checks"
