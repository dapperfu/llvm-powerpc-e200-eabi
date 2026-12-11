#!/bin/sh
# Purpose: Give every installed toolchain executable a target prefix so it does not shadow a host tool of the same name.
# Rationale: Clang selects its target from a name such as powerpc-unknown-eabi-clang, and it searches for powerpc-unknown-eabi-ld before the host ld.
# Assumptions: The directory is the bin directory of one staged install, and entry names do not contain newlines.
# Constraints: Shared libraries stay under lib. A name that already has the prefix is left in place. An ld name is added only when this directory has lld or ld.lld and no ld.
# Reference: plans/20261210_211313_deb-install-prefix.md

set -eu

if [ "$#" -ne 2 ]; then
    echo "usage: prefix-bin.sh BIN_DIR PREFIX" >&2
    exit 2
fi

bin=$1
prefix=$2

if [ ! -d "$bin" ]; then
    echo "prefix-bin: not a directory: $bin" >&2
    exit 1
fi

case $prefix in
    */*)
        echo "prefix-bin: PREFIX must not contain /" >&2
        exit 1
        ;;
    *- ) ;;
    *)
        echo "prefix-bin: PREFIX must end with -" >&2
        exit 1
        ;;
esac

names=$(mktemp)
trap 'rm -f "$names"' EXIT

find "$bin" -mindepth 1 -maxdepth 1 -type d -print >"$names"
if [ -s "$names" ]; then
    echo "prefix-bin: unexpected directory under $bin" >&2
    cat "$names" >&2
    exit 1
fi
: >"$names"

find "$bin" -mindepth 1 -maxdepth 1 -printf '%f\n' | sort >"$names"

while IFS= read -r name; do
    [ -n "$name" ] || continue
    rest=${name#"$prefix"}
    if [ "$rest" != "$name" ]; then
        continue
    fi
    dest=$bin/$prefix$name
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        echo "prefix-bin: $prefix$name already exists" >&2
        exit 1
    fi
    mv "$bin/$name" "$dest"
done <"$names"

while IFS= read -r name; do
    [ -n "$name" ] || continue
    rest=${name#"$prefix"}
    if [ "$rest" != "$name" ]; then
        continue
    fi
    link=$bin/$prefix$name
    if [ ! -L "$link" ]; then
        continue
    fi
    target=$(readlink "$link")
    case $target in
        */*)
            continue
            ;;
    esac
    target_rest=${target#"$prefix"}
    if [ "$target_rest" != "$target" ]; then
        continue
    fi
    if grep -Fxq "$target" "$names"; then
        ln -sfn "$prefix$target" "$link"
    fi
done <"$names"

ld=$bin/${prefix}ld
if [ ! -e "$ld" ] && [ ! -L "$ld" ]; then
    if [ -e "$bin/${prefix}lld" ] || [ -L "$bin/${prefix}lld" ]; then
        ln -s "${prefix}lld" "$ld"
    elif [ -e "$bin/${prefix}ld.lld" ] || [ -L "$bin/${prefix}ld.lld" ]; then
        ln -s "${prefix}ld.lld" "$ld"
    fi
fi
