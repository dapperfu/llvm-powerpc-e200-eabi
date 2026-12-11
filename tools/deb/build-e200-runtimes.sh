#!/bin/bash
# Build the e200 runtime libraries with the build-tree Clang and install them
# into a staged /opt/e200-toolchain tree.
#
# Usage: tools/deb/build-e200-runtimes.sh CLANG PREFIX JOBS
#
#   CLANG   the clang of the LLVM build tree (build/llvm/bin/clang)
#   PREFIX  the staged install prefix (<stage>/opt/e200-toolchain)
#   JOBS    how many variants to build at once
#
# For every variant in VARIANTS below this builds the compiler-rt builtins and
# installs them as
#   PREFIX/lib/clang/<major>/lib/powerpc-unknown-unknown-eabi/<cpu>/<enc>/<fp>/libclang_rt.builtins.a
# and for every VLE hard-float variant it also builds EWL
# (third-party/e200_ewl2) into the same directory. The work trees are under
# build/e200-rt and are deleted before each variant is configured, so nothing
# from an earlier build is reused. The script fails if any variant fails and
# names each one that did.
#
# Implements: SRS285
# Implements: SRS288
set -eu
[ $# -eq 3 ] || { echo "usage: $0 CLANG PREFIX JOBS" >&2; exit 2; }
CLANG=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
PREFIX=$2
JOBS=$3
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
BIN=$(dirname "$CLANG")
LLVM_BUILD=$(dirname "$BIN")
EWL=$ROOT/third-party/e200_ewl2
WORK=$ROOT/build/e200-rt
TRIPLE=powerpc-unknown-unknown-eabi
MAJOR=$("$CLANG" -dumpversion | cut -d. -f1)
RESDIR=$PREFIX/lib/clang/$MAJOR/lib

# cpu  encoding  float ABI. The twelve CPUs the driver accepts with -mvle and
# -mhard-float get VLE in both float ABIs. Classic Book E is built only where
# the capability matrix requires both encodings: e200z446n3, e200z448n3,
# e200z759n3 and e200z760. Classic is Unknown for e200z710n3 and e200z425Bn3,
# so it is not built for them. 32 variants.
VARIANTS="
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
e200z448n3 vle hard
e200z448n3 vle soft
e200z710n3 vle hard
e200z710n3 vle soft
e200z7260n3 vle hard
e200z7260n3 vle soft
e200z759n3 vle hard
e200z759n3 vle soft
e200z760 vle hard
e200z760 vle soft
e200z446n3 booke hard
e200z446n3 booke soft
e200z448n3 booke hard
e200z448n3 booke soft
e200z759n3 booke hard
e200z759n3 booke soft
e200z760 booke hard
e200z760 booke soft
"

# run LOG COMMAND...: run COMMAND with its output in LOG; show the end of LOG
# if it fails.
run() {
  log=$1
  shift
  "$@" > "$log" 2>&1 || {
    tail -n 30 "$log" >&2
    echo "$0: failed; the full output is in $log" >&2
    return 1
  }
}

# build_variant CPU ENC FP: build and install one variant.
build_variant() {
  cpu=$1 enc=$2 fp=$3
  name=$cpu-$enc-$fp
  dir=$WORK/$name
  dest=$RESDIR/$TRIPLE/$cpu/$enc/$fp
  vleflag=-mno-vle; [ "$enc" = vle ] && vleflag=-mvle
  flags="-mcpu=$cpu -mbig-endian -mregnames $vleflag -m$fp-float -ffreestanding"
  rm -rf "$dir" "$dir-ewl"
  mkdir -p "$dir"
  # Freestanding: no unwind.h, so the C++ personality routine is left out.
  # Implements: SRS135
  # Implements: SRS133
  # The atomic helpers (atomic.c) are built in. ppc/savegpr.S and
  # ppc/restgpr.S are in powerpc_SOURCES.
  run "$dir.cmake.log" cmake -G Ninja -S "$ROOT/compiler-rt/lib/builtins" -B "$dir" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER="$CLANG" -DCMAKE_CXX_COMPILER="$CLANG" \
    -DCMAKE_ASM_COMPILER="$CLANG" \
    -DCMAKE_C_COMPILER_TARGET=$TRIPLE -DCMAKE_CXX_COMPILER_TARGET=$TRIPLE \
    -DCMAKE_ASM_COMPILER_TARGET=$TRIPLE \
    -DCMAKE_C_COMPILER_WORKS=ON -DCMAKE_CXX_COMPILER_WORKS=ON \
    -DCMAKE_ASM_COMPILER_WORKS=ON \
    -DCMAKE_C_FLAGS="$flags" -DCMAKE_CXX_FLAGS="$flags" \
    -DCMAKE_ASM_FLAGS="$flags" \
    -DCMAKE_AR="$BIN/llvm-ar" -DCMAKE_RANLIB="$BIN/llvm-ranlib" \
    -DCMAKE_NM="$BIN/llvm-nm" \
    -DCMAKE_SYSTEM_NAME=Generic -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY \
    -DCOMPILER_RT_BAREMETAL_BUILD=ON -DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON \
    -DCOMPILER_RT_BUILTINS_ENABLE_PIC=OFF -DCOMPILER_RT_INCLUDE_TESTS=OFF \
    -DHAVE_UNWIND_H=OFF -DCOMPILER_RT_EXCLUDE_ATOMIC_BUILTIN=OFF \
    -DLLVM_CMAKE_DIR="$LLVM_BUILD/lib/cmake/llvm" || return 1
  run "$dir.build.log" ninja -C "$dir" -j 2 || return 1
  mkdir -p "$dest"
  archive=$(find "$dir/lib" -name 'libclang_rt.builtins*.a' | head -n 1)
  [ -n "$archive" ] || { echo "$0: $name: no builtins archive" >&2; return 1; }
  cp "$archive" "$dest/libclang_rt.builtins.a"

  # EWL for the VLE hard-float variants. Its CMake checks the compiler before
  # it applies EWL_TARGET_FLAGS, hence the target and COMPILER_WORKS. Clang
  # does not predefine __VLE__; EWL then defines __PPC_VLE__. EWL's long
  # double is double, so -mlong-double-64: with Clang's 128-bit default,
  # printf needs __gcc_qtod, __gcc_dtoq and __gcc_qlt, which are not here.
  # Implements: SRS287
  if [ "$enc" = vle ] && [ "$fp" = hard ]; then
    run "$dir-ewl.cmake.log" cmake -G Ninja -S "$EWL" -B "$dir-ewl" \
      -DCMAKE_C_COMPILER="$CLANG" -DCMAKE_CXX_COMPILER="$CLANG" \
      -DCMAKE_ASM_COMPILER="$CLANG" \
      -DCMAKE_C_COMPILER_TARGET=$TRIPLE -DCMAKE_CXX_COMPILER_TARGET=$TRIPLE \
      -DCMAKE_ASM_COMPILER_TARGET=$TRIPLE \
      -DCMAKE_C_COMPILER_WORKS=ON -DCMAKE_CXX_COMPILER_WORKS=ON \
      -DCMAKE_ASM_COMPILER_WORKS=ON \
      -DEWL_LLVM_ROOT="$LLVM_BUILD" \
      "-DEWL_TARGET_FLAGS=--target=$TRIPLE;-mcpu=$cpu;-mvle;-mhard-float;-mbig-endian;-mlong-double-64;-D__VLE__=1" \
      -DEWL_LIB_OUT="$dir-ewl/lib" || return 1
    run "$dir-ewl.build.log" ninja -C "$dir-ewl" -j 2 \
      ewl_c99 ewl_m ewl_rt ewl_hosted ewl_uart_e200 || return 1
    cp "$dir-ewl"/lib/lib{c99,m,rt,hosted,uart_e200}.a "$dest/"
    # -lc: the C99, math and runtime libraries.
    # Implements: SRS231
    echo 'GROUP ( libc99.a libm.a librt.a )' > "$dest/libc.a"
  fi
  echo "built $name"
}

mkdir -p "$WORK" "$RESDIR/$TRIPLE"
FAILED=$WORK/failed
: > "$FAILED"
# No unsuffixed archive in the triple directory: it would be found for the
# wrong CPU.
rm -f "$RESDIR/$TRIPLE/libclang_rt.builtins.a"
rm -rf "$RESDIR/powerpc-unknown-eabi"
ln -s $TRIPLE "$RESDIR/powerpc-unknown-eabi"

# Implements: SRS286
running=0
while read -r cpu enc fp; do
  [ -n "$cpu" ] || continue
  if [ "$running" -ge "$JOBS" ]; then
    wait -n || true
    running=$((running - 1))
  fi
  ( build_variant "$cpu" "$enc" "$fp" || echo "$cpu-$enc-$fp" >> "$FAILED" ) &
  running=$((running + 1))
done <<< "$VARIANTS"
wait

mkdir -p "$PREFIX/lib/clang-runtimes/ewl"
rm -rf "$PREFIX/lib/clang-runtimes/ewl/include"
cp -R "$EWL/EWL_C/include" "$PREFIX/lib/clang-runtimes/ewl/include"

if [ -s "$FAILED" ]; then
  echo "$0: these variants failed:" >&2
  sed 's/^/  /' "$FAILED" >&2
  exit 1
fi
echo "built $(grep -c . <<< "$VARIANTS") runtime variants into $RESDIR/$TRIPLE"
