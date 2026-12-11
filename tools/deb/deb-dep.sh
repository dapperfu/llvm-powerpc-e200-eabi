#!/bin/sh
# Install the Debian packages required to build the toolchain.
# CMake in this tree requires 3.31.0. When the distro package is older,
# the latest Kitware Linux binary is installed under /usr/local.

set -eu

minimum=3.31.0

die() {
    echo "deb-dep: $*" >&2
    exit 1
}

cmake_version() {
    cmake --version | awk 'NR==1 { print $3; exit }'
}

version_at_least() {
    printf '%s\n%s\n' "$1" "$2" | sort -C -V
}

cmake_is_new_enough() {
    command -v cmake >/dev/null 2>&1 || return 1
    ver=$(cmake_version) || return 1
    [ -n "$ver" ] || return 1
    version_at_least "$minimum" "$ver"
}

run_priv() {
    if [ -n "$priv" ]; then
        sudo "$@"
    else
        "$@"
    fi
}

install_kitware_cmake() {
    machine=$(uname -m)
    case $machine in
        x86_64)
            plat=linux-x86_64
            ;;
        aarch64)
            plat=linux-aarch64
            ;;
        *)
            die "no Kitware CMake binary for $machine; install cmake >= $minimum"
            ;;
    esac

    work=$(mktemp -d)
    trap 'rm -rf "$work"' EXIT

    tag=$(curl -fsSL https://api.github.com/repos/Kitware/CMake/releases/latest \
        | python3 -c 'import json,sys; print(json.load(sys.stdin)["tag_name"])')
    case $tag in
        v*)
            ver=${tag#v}
            ;;
        *)
            die "unexpected CMake release tag '$tag'"
            ;;
    esac
    if ! version_at_least "$minimum" "$ver"; then
        die "latest Kitware CMake $ver is older than $minimum"
    fi

    name=cmake-${ver}-${plat}.tar.gz
    base=https://github.com/Kitware/CMake/releases/download/${tag}
    curl -fsSL -o "$work/SHA-256.txt" "$base/cmake-${ver}-SHA-256.txt"
    curl -fsSL -o "$work/$name" "$base/$name"
    tr -d '\r' <"$work/SHA-256.txt" >"$work/sums.txt"
    grep -E "^[0-9a-fA-F]{64}[[:space:]]+${name}\$" "$work/sums.txt" >"$work/check.txt"
    if [ ! -s "$work/check.txt" ]; then
        die "checksum for $name is missing from the Kitware release"
    fi
    (
        cd "$work"
        sha256sum -c check.txt
    )

    tar -xzf "$work/$name" -C "$work"
    src=$work/cmake-${ver}-${plat}
    if [ ! -x "$src/bin/cmake" ]; then
        die "CMake binary is missing from $name"
    fi
    run_priv mkdir -p /usr/local/bin /usr/local/share
    run_priv cp -a "$src/bin/." /usr/local/bin/
    run_priv cp -a "$src/share/." /usr/local/share/
    hash -r 2>/dev/null || true
}

if ! command -v apt-get >/dev/null 2>&1; then
    die "apt-get is required on a Debian system"
fi

if [ "$(id -u)" -eq 0 ]; then
    priv=
else
    command -v sudo >/dev/null 2>&1 || die "sudo is required when not root"
    priv=sudo
fi

run_priv apt-get update
run_priv env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    cmake \
    curl \
    dpkg-dev \
    git \
    libzstd-dev \
    ninja-build \
    pkg-config \
    python3 \
    zlib1g-dev

if cmake_is_new_enough; then
    exit 0
fi

install_kitware_cmake

if ! cmake_is_new_enough; then
    where=$(command -v cmake || true)
    die "cmake at ${where:-missing} is still older than $minimum"
fi
