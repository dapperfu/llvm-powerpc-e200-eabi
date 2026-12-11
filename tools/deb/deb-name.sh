#!/bin/sh
# Print the package filename, the Debian Version, and the committer time.
# Line 1 is powerpc-vle-llvm[-<tag>]~git<YYYYMMDD>.<commit>[.dirty].deb.
# Line 2 is a Debian version that starts with a digit.
# Line 3 is the committer time in seconds since the epoch.
# Tags come only from the commits they point at. Missing Git data is an error.

set -eu

stem=powerpc-vle-llvm

die() {
    echo "deb-name: $*" >&2
    exit 1
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    die "not a git work tree"
fi

if ! full=$(git rev-parse --verify HEAD 2>/dev/null); then
    die "git metadata is missing"
fi

full=$(printf '%s' "$full" | tr 'A-F' 'a-f')
case $full in
    *[!0-9a-f]*)
        die "git metadata is missing"
        ;;
esac
if [ "${#full}" -ne 40 ] && [ "${#full}" -ne 64 ]; then
    die "git metadata is missing"
fi
short=$(printf '%s' "$full" | cut -c1-12)

epoch=$(git log -1 --format=%ct)
case $epoch in
    ''|*[!0-9]*)
        die "git metadata is missing"
        ;;
esac

date=$(date -u -d "@$epoch" +%Y%m%d) || die "git metadata is missing"
case $date in
    [0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9])
        ;;
    *)
        die "git metadata is missing"
        ;;
esac

tag_file=$(mktemp)
trap 'rm -f "$tag_file"' EXIT
git tag --points-at HEAD >"$tag_file"

count=0
only=
while IFS= read -r name || [ -n "$name" ]; do
    [ -n "$name" ] || continue
    count=$((count + 1))
    only=$name
done <"$tag_file"

chosen=
if [ -n "${DEB_TAG-}" ]; then
    found=0
    while IFS= read -r name || [ -n "$name" ]; do
        [ -n "$name" ] || continue
        if [ "$name" = "$DEB_TAG" ]; then
            found=1
        fi
    done <"$tag_file"
    if [ "$found" -ne 1 ]; then
        die "DEB_TAG does not point at HEAD"
    fi
    chosen=$DEB_TAG
elif [ "$count" -gt 1 ]; then
    die "several tags point at HEAD; set DEB_TAG"
elif [ "$count" -eq 1 ]; then
    chosen=$only
fi

if [ -n "$chosen" ]; then
    case $chosen in
        */*|*[[:space:]]*)
            die "tag cannot be a single filename"
            ;;
    esac
fi

upstream=0
if [ -n "$chosen" ]; then
    rest=$chosen
    case $rest in
        v*)
            rest=${rest#v}
            ;;
    esac
    case $rest in
        [0-9]*)
            if printf '%s' "$rest" | grep -Eq '^[0-9][A-Za-z0-9.+~-]*$'; then
                upstream=$rest
            fi
            ;;
    esac
fi

dirty=
status=$(git status --porcelain=v1 --untracked-files=normal --ignore-submodules=none)
if [ -n "$status" ]; then
    dirty=.dirty
fi

tagpart=
if [ -n "$chosen" ]; then
    tagpart=-$chosen
fi

printf '%s\n' "${stem}${tagpart}~git${date}.${short}${dirty}.deb"
printf '%s\n' "${upstream}~git${date}.${short}${dirty}"
printf '%s\n' "$epoch"
