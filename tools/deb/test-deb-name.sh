#!/bin/sh
# Check the package filename against a temporary Git repository.
# The committer date is taken in UTC. The author date is a different day.

set -eu

script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
script=$script_dir/deb-name.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/no-hooks"
unset DEB_TAG || true

author_date=2019-01-01T00:00:00Z
# 22:00 in a -0500 offset is 03:00 the next day in UTC.
committer_date=2026-12-08T22:00:00-0500

fail() {
    echo "FAIL: $*" >&2
    exit 1
}

ok() {
    echo "ok: $*"
}

if grep -n 'git describe' "$script" >/dev/null; then
    fail "deb-name.sh uses git describe"
fi

setup_repo() {
    git init -q "$1"
    git -C "$1" config user.name "deb-name test"
    git -C "$1" config user.email "deb-name@example.local"
    git -C "$1" config commit.gpgsign false
    git -C "$1" config tag.gpgsign false
    git -C "$1" config core.hooksPath "$tmp/no-hooks"
}

commit_file() {
    repo=$1
    path=$2
    content=$3
    message=$4
    adate=$5
    cdate=$6
    mkdir -p "$(dirname "$repo/$path")"
    printf '%s\n' "$content" >"$repo/$path"
    git -C "$repo" add -- "$path"
    GIT_AUTHOR_DATE="$adate" GIT_COMMITTER_DATE="$cdate" \
        git -C "$repo" -c core.hooksPath="$tmp/no-hooks" commit -q -m "$message"
}

short_of() {
    git -C "$1" rev-parse HEAD | tr 'A-F' 'a-f' | cut -c1-12
}

epoch_of() {
    git -C "$1" log -1 --format=%ct
}

utc_of() {
    date -u -d "@$1" +%Y%m%d
}

run_at() {
    repo=$1
    shift
    (cd "$repo" && "$@")
}

assert_lines() {
    label=$1
    repo=$2
    exp_file=$3
    exp_ver=$4
    exp_epoch=$5
    shift 5
    out=$(run_at "$repo" "$@") || fail "$label: script failed"
    got_file=$(printf '%s\n' "$out" | sed -n '1p')
    got_ver=$(printf '%s\n' "$out" | sed -n '2p')
    got_epoch=$(printf '%s\n' "$out" | sed -n '3p')
    n=$(printf '%s\n' "$out" | wc -l | tr -d ' ')
    [ "$n" -eq 3 ] || fail "$label: expected 3 lines, got $n"
    [ "$got_file" = "$exp_file" ] || fail "$label: filename '$got_file' != '$exp_file'"
    [ "$got_ver" = "$exp_ver" ] || fail "$label: version '$got_ver' != '$exp_ver'"
    [ "$got_epoch" = "$exp_epoch" ] || fail "$label: epoch '$got_epoch' != '$exp_epoch'"
    case $got_file in
        *20190101*)
            fail "$label: filename used the author date"
            ;;
    esac
    ok "$label"
}

assert_fail() {
    label=$1
    repo=$2
    shift 2
    if out=$(run_at "$repo" "$@" 2>"$tmp/err"); then
        fail "$label: expected failure, got '$out'"
    fi
    ok "$label"
}

base_commit() {
    setup_repo "$1"
    commit_file "$1" file base base "$author_date" "$committer_date"
}

# Untagged clean tree. The UTC day is the day after the committer's offset.
clean_repo=$tmp/untagged-clean
base_commit "$clean_repo"
clean_hash=$(short_of "$clean_repo")
clean_epoch=$(epoch_of "$clean_repo")
clean_utc=$(utc_of "$clean_epoch")
[ "$clean_utc" = "20261209" ] || fail "fixture UTC date is $clean_utc, want 20261209"
assert_lines "untagged clean" "$clean_repo" \
    "powerpc-vle-llvm~git${clean_utc}.${clean_hash}.deb" \
    "0~git${clean_utc}.${clean_hash}" \
    "$clean_epoch" \
    env -u DEB_TAG "$script"

# Untagged, untracked file.
dirty_repo=$tmp/untagged-dirty
base_commit "$dirty_repo"
printf 'extra\n' >"$dirty_repo/extra"
dirty_hash=$(short_of "$dirty_repo")
dirty_epoch=$(epoch_of "$dirty_repo")
dirty_utc=$(utc_of "$dirty_epoch")
assert_lines "untagged dirty" "$dirty_repo" \
    "powerpc-vle-llvm~git${dirty_utc}.${dirty_hash}.dirty.deb" \
    "0~git${dirty_utc}.${dirty_hash}.dirty" \
    "$dirty_epoch" \
    env -u DEB_TAG "$script"

# Tag v1.0.0 on a clean tree. The filename keeps the v. The version does not.
tagged_repo=$tmp/tagged-clean
base_commit "$tagged_repo"
git -C "$tagged_repo" tag v1.0.0
tagged_hash=$(short_of "$tagged_repo")
tagged_epoch=$(epoch_of "$tagged_repo")
tagged_utc=$(utc_of "$tagged_epoch")
assert_lines "tagged clean" "$tagged_repo" \
    "powerpc-vle-llvm-v1.0.0~git${tagged_utc}.${tagged_hash}.deb" \
    "1.0.0~git${tagged_utc}.${tagged_hash}" \
    "$tagged_epoch" \
    env -u DEB_TAG "$script"

# Tag v1.0.0 and an untracked file.
tagged_dirty=$tmp/tagged-dirty
base_commit "$tagged_dirty"
git -C "$tagged_dirty" tag v1.0.0
printf 'extra\n' >"$tagged_dirty/extra"
td_hash=$(short_of "$tagged_dirty")
td_epoch=$(epoch_of "$tagged_dirty")
td_utc=$(utc_of "$td_epoch")
assert_lines "tagged dirty" "$tagged_dirty" \
    "powerpc-vle-llvm-v1.0.0~git${td_utc}.${td_hash}.dirty.deb" \
    "1.0.0~git${td_utc}.${td_hash}.dirty" \
    "$td_epoch" \
    env -u DEB_TAG "$script"

# A tag on the parent commit is not a tag of HEAD.
ancestor=$tmp/ancestor
setup_repo "$ancestor"
commit_file "$ancestor" file first first "$author_date" "2020-01-01T00:00:00Z"
git -C "$ancestor" tag v1.0.0
commit_file "$ancestor" other second second "$author_date" "$committer_date"
anc_hash=$(short_of "$ancestor")
anc_epoch=$(epoch_of "$ancestor")
anc_utc=$(utc_of "$anc_epoch")
parent_hash=$(git -C "$ancestor" rev-parse HEAD~1 | cut -c1-12)
assert_lines "ancestor tag ignored" "$ancestor" \
    "powerpc-vle-llvm~git${anc_utc}.${anc_hash}.deb" \
    "0~git${anc_utc}.${anc_hash}" \
    "$anc_epoch" \
    env -u DEB_TAG "$script"
case $anc_hash in
    "$parent_hash")
        fail "ancestor fixture did not move HEAD"
        ;;
esac
assert_fail "ancestor tag is not selectable" "$ancestor" \
    env DEB_TAG=v1.0.0 "$script"

# Two tags on HEAD fail until one is selected.
multi=$tmp/multi
base_commit "$multi"
git -C "$multi" tag v1.0.0
git -C "$multi" tag v1.0.1
assert_fail "several tags" "$multi" env -u DEB_TAG "$script"
multi_hash=$(short_of "$multi")
multi_epoch=$(epoch_of "$multi")
multi_utc=$(utc_of "$multi_epoch")
assert_lines "DEB_TAG selects one tag" "$multi" \
    "powerpc-vle-llvm-v1.0.0~git${multi_utc}.${multi_hash}.deb" \
    "1.0.0~git${multi_utc}.${multi_hash}" \
    "$multi_epoch" \
    env DEB_TAG=v1.0.0 "$script"
assert_fail "DEB_TAG not on HEAD" "$multi" env DEB_TAG=v9.9.9 "$script"

# A tag that is not a Debian upstream version stays in the filename only.
plain=$tmp/plain-tag
base_commit "$plain"
git -C "$plain" tag release
plain_hash=$(short_of "$plain")
plain_epoch=$(epoch_of "$plain")
plain_utc=$(utc_of "$plain_epoch")
assert_lines "non-version tag" "$plain" \
    "powerpc-vle-llvm-release~git${plain_utc}.${plain_hash}.deb" \
    "0~git${plain_utc}.${plain_hash}" \
    "$plain_epoch" \
    env -u DEB_TAG "$script"

slash=$tmp/slash-tag
base_commit "$slash"
git -C "$slash" tag release/1
assert_fail "tag with a slash" "$slash" env -u DEB_TAG "$script"

# Missing Git metadata.
mkdir -p "$tmp/not-a-repo"
assert_fail "not a git work tree" "$tmp/not-a-repo" env -u DEB_TAG "$script"
empty=$tmp/empty
git init -q "$empty"
assert_fail "empty repository" "$empty" env -u DEB_TAG "$script"

# Staged, unstaged, and an ignored file.
staged=$tmp/staged
base_commit "$staged"
printf 'more\n' >>"$staged/file"
git -C "$staged" add -- file
st_hash=$(short_of "$staged")
st_epoch=$(epoch_of "$staged")
st_utc=$(utc_of "$st_epoch")
assert_lines "staged change" "$staged" \
    "powerpc-vle-llvm~git${st_utc}.${st_hash}.dirty.deb" \
    "0~git${st_utc}.${st_hash}.dirty" \
    "$st_epoch" \
    env -u DEB_TAG "$script"

unstaged=$tmp/unstaged
base_commit "$unstaged"
printf 'more\n' >>"$unstaged/file"
us_hash=$(short_of "$unstaged")
us_epoch=$(epoch_of "$unstaged")
us_utc=$(utc_of "$us_epoch")
assert_lines "unstaged change" "$unstaged" \
    "powerpc-vle-llvm~git${us_utc}.${us_hash}.dirty.deb" \
    "0~git${us_utc}.${us_hash}.dirty" \
    "$us_epoch" \
    env -u DEB_TAG "$script"

ignored=$tmp/ignored
base_commit "$ignored"
printf 'build\n' >"$ignored/.gitignore"
git -C "$ignored" add -- .gitignore
GIT_AUTHOR_DATE="$author_date" GIT_COMMITTER_DATE="$committer_date" \
    git -C "$ignored" -c core.hooksPath="$tmp/no-hooks" commit -q -m ignore
mkdir -p "$ignored/build"
printf 'out\n' >"$ignored/build/out"
ig_hash=$(short_of "$ignored")
ig_epoch=$(epoch_of "$ignored")
ig_utc=$(utc_of "$ig_epoch")
assert_lines "ignored file stays clean" "$ignored" \
    "powerpc-vle-llvm~git${ig_utc}.${ig_hash}.deb" \
    "0~git${ig_utc}.${ig_hash}" \
    "$ig_epoch" \
    env -u DEB_TAG "$script"

# A dirty submodule is a dirty work tree.
child=$tmp/sub-child
parent=$tmp/sub-parent
setup_repo "$child"
commit_file "$child" file hello child "$author_date" "$committer_date"
setup_repo "$parent"
git -C "$parent" config protocol.file.allow always
(
    cd "$parent"
    git -c protocol.file.allow=always submodule add -q "$child" nested
)
GIT_AUTHOR_DATE="$author_date" GIT_COMMITTER_DATE="$committer_date" \
    git -C "$parent" -c core.hooksPath="$tmp/no-hooks" commit -q -m parent
printf 'changed\n' >>"$parent/nested/file"
sub_hash=$(short_of "$parent")
sub_epoch=$(epoch_of "$parent")
sub_utc=$(utc_of "$sub_epoch")
assert_lines "dirty submodule" "$parent" \
    "powerpc-vle-llvm~git${sub_utc}.${sub_hash}.dirty.deb" \
    "0~git${sub_utc}.${sub_hash}.dirty" \
    "$sub_epoch" \
    env -u DEB_TAG "$script"

ok "all checks passed"
