#!/bin/bash
# Purpose: Link the freestanding program for every working variant and the EWL program for every VLE hard-float variant.
# Rationale: The package is acceptable only when those links use the clang and libraries in the installation and no other toolchain.
# Assumptions: The argument is the toolchain prefix. Its bin/powerpc-unknown-eabi-clang is the driver that selects the variant directories.
# Constraints: Freestanding links pass --no-default-config. The EWL link uses the default config and adds only -lhosted.
# Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: STD200], plans/20261211_111737_working-target-runtimes.md

set -eu
set -o pipefail

if [ "$#" -ne 1 ]; then
    echo "usage: $0 TOOLCHAIN_PREFIX" >&2
    exit 2
fi

ROOT=$(CDPATH= cd -- "$(dirname "$0")/../../.." && pwd)
PREFIX=$1
CLANG=$PREFIX/bin/powerpc-unknown-eabi-clang
RUNTIMES=$ROOT/tools/deb/build-e200-runtimes.sh
[ -x "$CLANG" ] || {
    echo "$0: no clang at $CLANG" >&2
    exit 1
}

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

awk "/^VARIANTS='/,/^'/" "$RUNTIMES" | while read -r cpu enc float; do
    case $cpu in
        e200*) ;;
        *) continue ;;
    esac
    flags=(--target=powerpc-unknown-eabi -mcpu="$cpu" -mbig-endian -mregnames)
    if [ "$enc" = vle ]; then
        flags+=(-mvle)
    else
        flags+=(-mno-vle)
    fi
    if [ "$float" = hard ]; then
        flags+=(-mhard-float)
    else
        flags+=(-msoft-float)
    fi
    echo "freestanding $cpu $enc $float"
    "$CLANG" "${flags[@]}" --no-default-config -ffreestanding -nostdlib \
        -rtlib=compiler-rt "$ROOT/tools/e200/smoke/freestanding.c" \
        -o "$out/freestanding.elf"
    if [ "$enc" = vle ] && [ "$float" = hard ]; then
        echo "ewl $cpu $enc $float"
        "$CLANG" "${flags[@]}" -nostartfiles "$ROOT/tools/e200/smoke/ewl.c" \
            -lhosted -o "$out/ewl.elf"
    fi
done

echo "ok: smoke"
