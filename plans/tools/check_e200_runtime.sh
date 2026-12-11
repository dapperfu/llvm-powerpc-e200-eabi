#!/usr/bin/env bash
# Check the e200z4251n3 runtime library of a build or installed tree: every
# code section that is not empty carries the VLE flag, the whole archive
# decodes for e200z4251n3 with no unknown word and no privileged instruction,
# and it needs no symbol outside itself but memcpy, memmove, memset and
# memcmp.
#
# Usage: plans/tools/check_e200_runtime.sh RUNTIMES BIN
#   RUNTIMES  the clang-runtimes directory, e.g. build/lib/clang-runtimes
#   BIN       the directory of llvm-readelf, llvm-objdump and llvm-nm
#
# Prints each failure and exits with status 1 if there is one.

set -eu
[ $# -eq 2 ] || { echo "usage: $0 RUNTIMES BIN" >&2; exit 2; }
ARCHIVE=$1/e200z4251n3/lib/libclang_rt.builtins.a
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

check_runtime "$1" "$2"
check_undefined "$1" "$2"
if [ "$failures" -gt 0 ]; then
  echo "$0: $failures failures" >&2
  exit 1
fi
echo "$0: $ARCHIVE is VLE code for e200z4251n3"
