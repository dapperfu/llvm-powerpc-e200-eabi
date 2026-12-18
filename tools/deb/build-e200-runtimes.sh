#!/bin/bash
# Purpose: Build compiler-rt and the EWL C library for every working e200 target and install them into the staged toolchain.
# Rationale: The driver prints libclang_rt.builtins.a under lib/clang/<major>/lib/powerpc-unknown-unknown-eabi/<cpu>/<encoding>/<float>, and one unsuffixed archive cannot satisfy that lookup.
# Assumptions: The first argument is an LLVM build whose bin/clang already accepts these processors. The second argument is the staged install prefix.
# Constraints: Every e200 processor model, with each encoding and float mode its reference manual allows. e200z0, e200z0h, e200z1, and e200z210n3 have no floating point, e200z6 has no VLE, and the AN4802 Table 3 cores without Book E are VLE only. EWL is built for VLE hard float only. e200z4d is compiled through its spc56el60 alias because the driver rejects -mcpu=e200z4d.
# Reference: [Req: SRS108], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: SRS133], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: SRS229], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: SRS230], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: SRS231], plans/20261211_111737_working-target-runtimes.md
# Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
# Reference: e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf, Section 3.3.4

set -eu

if [ "$#" -lt 2 ]; then
    echo "usage: $0 BUILD_DIR PREFIX [JOBS]" >&2
    exit 2
fi

ROOT=$(CDPATH= cd -- "$(dirname "$0")/../.." && pwd)
BUILD=$(CDPATH= cd -- "$1" && pwd)
PREFIX=$2
JOBS=${3:-$(nproc)}
CLANG=$BUILD/bin/clang
EWL_SRC=$ROOT/third-party/e200_ewl2
TRIPLE=powerpc-unknown-unknown-eabi

[ -x "$CLANG" ] || {
    echo "$0: no clang at $CLANG" >&2
    exit 1
}
[ -f "$EWL_SRC/CMakeLists.txt" ] || {
    echo "$0: $EWL_SRC is not checked out" >&2
    exit 1
}

MAJOR=$("$CLANG" -dumpversion | cut -d. -f1)
LIBDIR=$PREFIX/lib/clang/$MAJOR/lib
DEST=$LIBDIR/$TRIPLE
WORK=$BUILD/e200-runtimes
mkdir -p "$DEST" "$WORK"
rm -rf "$WORK/failed.d"
mkdir -p "$WORK/failed.d"

# cpu encoding float. encoding is vle or booke. float is hard or soft.
VARIANTS='
e200z0 vle soft
e200z0h vle soft
e200z1 vle soft
e200z1 booke soft
e200z210n3 vle soft
e200z3 vle hard
e200z3 vle soft
e200z3 booke hard
e200z3 booke soft
e200z4201n3 vle hard
e200z4201n3 vle soft
e200z4204n3 vle hard
e200z4204n3 vle soft
e200z4251n3 vle hard
e200z4251n3 vle soft
e200z4256n3 vle hard
e200z4256n3 vle soft
e200z425Bn3 vle hard
e200z425Bn3 vle soft
e200z425n3 vle hard
e200z425n3 vle soft
e200z446n3 vle hard
e200z446n3 vle soft
e200z446n3 booke hard
e200z446n3 booke soft
e200z448n3 vle hard
e200z448n3 vle soft
e200z448n3 booke hard
e200z448n3 booke soft
e200z4d vle hard
e200z4d vle soft
e200z4d booke hard
e200z4d booke soft
e200z6 booke hard
e200z6 booke soft
e200z6vle vle hard
e200z6vle vle soft
e200z6vle booke hard
e200z6vle booke soft
e200z710n3 vle hard
e200z710n3 vle soft
e200z7260n3 vle hard
e200z7260n3 vle soft
e200z759n3 vle hard
e200z759n3 vle soft
e200z759n3 booke hard
e200z759n3 booke soft
e200z760 vle hard
e200z760 vle soft
e200z760 booke hard
e200z760 booke soft
'

# Runs a command and keeps its output for the failure report.
run_log() {
    local log=$1
    shift
    if ! "$@" >"$log" 2>&1; then
        echo "$0: failed; see $log" >&2
        tail -n 40 "$log" >&2
        return 1
    fi
}

# Compiles one builtins archive and, for VLE hard float, the EWL libraries.
build_variant() {
    local cpu=$1 enc=$2 float=$3
    local id=${cpu}_${enc}_${float}
    # The driver rejects the ambiguous name e200z4d, and spc56el60 resolves to that model.
    local mcpu=$cpu
    [ "$cpu" = e200z4d ] && mcpu=spc56el60
    local flags="-mcpu=${mcpu} -mbig-endian -mregnames -ffreestanding"
    local dir=$WORK/builtins/$id
    local out=$DEST/$cpu/$enc/$float
    if [ "$enc" = vle ]; then
        flags="$flags -mvle"
    else
        flags="$flags -mno-vle"
    fi
    if [ "$float" = hard ]; then
        flags="$flags -mhard-float"
    else
        flags="$flags -msoft-float"
    fi
    rm -rf "$dir"
    mkdir -p "$dir" "$out"
    run_log "$dir.cmake.log" cmake -G Ninja -S "$ROOT/compiler-rt/lib/builtins" -B "$dir" \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_C_COMPILER="$CLANG" \
        -DCMAKE_CXX_COMPILER="$BUILD/bin/clang++" \
        -DCMAKE_ASM_COMPILER="$CLANG" \
        -DCMAKE_AR="$BUILD/bin/llvm-ar" \
        -DCMAKE_RANLIB="$BUILD/bin/llvm-ranlib" \
        -DCMAKE_NM="$BUILD/bin/llvm-nm" \
        -DCMAKE_C_COMPILER_TARGET="$TRIPLE" \
        -DCMAKE_CXX_COMPILER_TARGET="$TRIPLE" \
        -DCMAKE_ASM_COMPILER_TARGET="$TRIPLE" \
        -DCMAKE_C_COMPILER_WORKS=ON \
        -DCMAKE_CXX_COMPILER_WORKS=ON \
        -DCMAKE_ASM_COMPILER_WORKS=ON \
        -DCMAKE_C_FLAGS="$flags" \
        -DCMAKE_CXX_FLAGS="$flags" \
        -DCMAKE_ASM_FLAGS="$flags" \
        -DCMAKE_SYSTEM_NAME=Generic \
        -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY \
        -DCOMPILER_RT_BAREMETAL_BUILD=ON \
        -DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON \
        -DCOMPILER_RT_BUILTINS_ENABLE_PIC=OFF \
        -DCOMPILER_RT_INCLUDE_TESTS=OFF \
        -DLLVM_CMAKE_DIR="$BUILD/lib/cmake/llvm" || return 1
    # The caller runs this with set +e, so every step returns its own failure.
    run_log "$dir.build.log" ninja -C "$dir" || return 1
    local archive
    archive=$(find "$dir" -name 'libclang_rt.builtins*.a' -print -quit)
    if [ -z "$archive" ]; then
        echo "$0: $id produced no builtins archive" >&2
        return 1
    fi
    cp "$archive" "$out/libclang_rt.builtins.a" || return 1

    if [ "$enc" = vle ] && [ "$float" = hard ]; then
        local ewl=$WORK/ewl/$cpu
        rm -rf "$ewl"
        mkdir -p "$ewl"
        # The build-tree clang has no default triple, does not predefine __VLE__, and uses 128-bit long double. EWL expects 64-bit long double and checks the compiler before the variant flags, so the triple, -D__VLE__=1, and -mlong-double-64 are set here.
        #
        # [Req: SRS229]
        # [Reference: plans/20261211_111737_working-target-runtimes.md]
        # [Reference: third-party/e200_ewl2/EWL_C/include/pa/ansi_prefix.PA_EABI.bare.h, lines 386-387]
        run_log "$ewl.cmake.log" cmake -G Ninja -S "$EWL_SRC" -B "$ewl" \
            -DEWL_LLVM_ROOT="$BUILD" \
            -DCMAKE_C_COMPILER_TARGET="$TRIPLE" \
            -DCMAKE_CXX_COMPILER_TARGET="$TRIPLE" \
            -DCMAKE_ASM_COMPILER_TARGET="$TRIPLE" \
            -DCMAKE_C_COMPILER_WORKS=ON \
            -DCMAKE_CXX_COMPILER_WORKS=ON \
            -DCMAKE_ASM_COMPILER_WORKS=ON \
            -DEWL_TARGET_FLAGS="--target=${TRIPLE};-mcpu=${mcpu};-mvle;-mhard-float;-mbig-endian;-mlong-double-64;-D__VLE__=1" \
            -DEWL_LIB_OUT="$ewl/lib" || return 1
        run_log "$ewl.build.log" ninja -C "$ewl" ewl_c99 ewl_m ewl_rt ewl_hosted ewl_uart_e200 || return 1
        cp "$ewl/lib/libc99.a" "$ewl/lib/libm.a" "$ewl/lib/librt.a" \
            "$ewl/lib/libhosted.a" "$ewl/lib/libuart_e200.a" "$out/" || return 1
        printf 'GROUP ( libc99.a libm.a librt.a )\n' >"$out/libc.a" || return 1
    fi
}

slots=0
while read -r cpu enc float; do
    [ -n "${cpu:-}" ] || continue
    (
        set +e
        build_variant "$cpu" "$enc" "$float"
        status=$?
        if [ "$status" -ne 0 ]; then
            printf '%s %s %s\n' "$cpu" "$enc" "$float" >"$WORK/failed.d/${cpu}_${enc}_${float}"
        fi
        exit "$status"
    ) &
    slots=$((slots + 1))
    if [ "$slots" -ge "$JOBS" ]; then
        wait -n || true
        slots=$((slots - 1))
    fi
done <<EOF
$VARIANTS
EOF
wait || true

if [ -n "$(ls -A "$WORK/failed.d")" ]; then
    echo "$0: variants failed:" >&2
    cat "$WORK/failed.d"/* >&2
    exit 1
fi

ln -sfn "$TRIPLE" "$LIBDIR/powerpc-unknown-eabi"

include=$PREFIX/lib/clang-runtimes/ewl/include
rm -rf "$include"
mkdir -p "$include"
cp -a "$EWL_SRC/EWL_C/include/." "$include/"

# The normalized triple is what --target=powerpc-unknown-eabi becomes. The
# three-component name is what the prefixed driver looks up before that.
for name in "$TRIPLE" powerpc-unknown-eabi; do
    cat >"$PREFIX/bin/${name}.cfg" <<'EOF'
-isystem <CFGDIR>/../lib/clang-runtimes/ewl/include
-D__PPC_EABI__=1
-include lib_c99.prefix
EOF
done
