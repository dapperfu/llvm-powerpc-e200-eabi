#!/bin/bash
# Build the runtimes of the e200 cores, VLE and Book E, with the just-built
# clang, and install them as multilib variants (plan M6): the compiler-rt
# builtins for every variant, and the EWL C library (third-party/e200_ewl2)
# for every VLE variant with hardware floating point.
#
# Usage: plans/tools/build_e200_runtimes.sh [BUILD_DIR] [WORK_DIR]
#   BUILD_DIR  LLVM build with clang, lld and the LLVM binutils
#              (default: build-e200)
#   WORK_DIR   where the runtimes are configured and built
#              (default: build-e200-rt)
#
# Each variant goes to BUILD_DIR/lib/clang-runtimes/<variant>/lib, and
# BUILD_DIR/lib/clang-runtimes/multilib.yaml selects it from the multilib
# flags (-mcpu, -mvle or -mno-vle, float ABI). EWL is compiled with the
# options of the builtins of its variant. Its headers, the same for every
# variant, go to BUILD_DIR/lib/clang-runtimes/ewl/include, which the
# configuration file plans/tools/e200_ewl.cfg puts on the search path once it
# is installed beside clang. No start-up code (crt0.o) is built.
set -eu
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
BUILD=$(cd "${1:-$ROOT/build-e200}" && pwd)
WORK=${2:-$ROOT/build-e200-rt}
BIN=$BUILD/bin
RUNTIMES=$BUILD/lib/clang-runtimes
TRIPLE=powerpc-unknown-eabi
EWL=$ROOT/third-party/e200_ewl2

[ -f "$EWL/CMakeLists.txt" ] || {
  echo "$0: $EWL is not checked out;" \
    "run: git submodule update --init third-party/e200_ewl2" >&2
  exit 1
}

# variant  cpu  vle  float ABI (the core's default: e200z1 has no FPU). The
# e200z4251n3 (MPC5744P) and the e200z425n3 (MPC5743R) are VLE only, so
# -mcpu implies -mvle for each. The e200z760 and the e200z759n3 implement
# the VLE category (e200z760RM printed
# page 1-2, PDF page 45; e200z759n3CRM printed pages 23-24, PDF pages 21-22),
# so -mcpu implies -mvle. The name e200z7 is not a variant.
# e200z4201n3 and e200z7260n3 are the S32R274 programmable cores. Both are
# VLE only (S32R274RM Rev. 4, Table 13-1). e200z7260n3 is also the S32R372
# computation core. The lockstep checker e200z419 is not a variant.
VARIANTS="
e200z0      e200z0 yes soft
e200z0h     e200z0h yes soft
e200z1      e200z1 no  soft
e200z1-vle  e200z1 yes soft
e200z3      e200z3 no  hard
e200z3-vle  e200z3 yes hard
e200z446n3      e200z446n3 no  hard
e200z446n3-vle  e200z446n3 yes hard
e200z448n3      e200z448n3 no  hard
e200z448n3-vle  e200z448n3 yes hard
e200z4251n3 e200z4251n3 yes hard
e200z425n3  e200z425n3 yes hard
e200z4256n3 e200z4256n3 yes hard
e200z4204n3 e200z4204n3 yes hard
e200z4201n3 e200z4201n3 yes hard
e200z210n3  e200z210n3 yes soft
e200z6      e200z6 no  hard
e200z759n3  e200z759n3 yes hard
e200z760    e200z760 yes hard
e200z7260n3 e200z7260n3 yes hard
"

# run LOG COMMAND...: run COMMAND with its output in LOG, and show the end of
# LOG if it fails.
# Defines run for the e200 target.
run() {
  log=$1
  shift
  "$@" > "$log" 2>&1 || {
    tail -n 30 "$log" >&2
    echo "$0: failed; the full output is in $log" >&2
    return 1
  }
}

# Everything below RUNTIMES is written here, so a variant dropped from the
# table does not stay behind. The multilib.yaml is written last: while it
# exists, clang reports the compiler checks of the builds below as having no
# matching multilib.
rm -rf "$RUNTIMES"
mkdir -p "$WORK" "$RUNTIMES"
YAML=$RUNTIMES/multilib.yaml
ENTRIES=$WORK/multilib-variants.yaml
: > "$ENTRIES"

echo "$VARIANTS" | while read -r name cpu vle float; do
  [ -n "$name" ] || continue
  flags="-mcpu=$cpu"
  [ "$vle" = yes ] && flags="$flags -mvle"
  [ "$float" = soft ] && flags="$flags -msoft-float"
  dir=$WORK/$name
  # The library is freestanding: compiler-rt's abort hook then traps instead
  # of calling abort(), and the C++ personality routine (gcc_personality_v0.c,
  # which needs the _Unwind_* functions) is left out by not looking for
  # unwind.h. The atomic helpers (atomic.c), which the code generator calls
  # for 8-byte atomics and for some 1- and 2-byte forms, are built in.
  # Implements: SRS135
  # Implements: SRS133
  run "$dir.cmake.log" cmake -G Ninja -S "$ROOT/compiler-rt/lib/builtins" -B "$dir" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER="$BIN/clang" -DCMAKE_ASM_COMPILER="$BIN/clang" \
    -DCMAKE_AR="$BIN/llvm-ar" -DCMAKE_RANLIB="$BIN/llvm-ranlib" \
    -DCMAKE_NM="$BIN/llvm-nm" \
    -DCMAKE_C_COMPILER_TARGET=$TRIPLE -DCMAKE_ASM_COMPILER_TARGET=$TRIPLE \
    -DCMAKE_C_FLAGS="$flags -ffreestanding" -DCMAKE_ASM_FLAGS="$flags" \
    -DHAVE_UNWIND_H=OFF -DCOMPILER_RT_EXCLUDE_ATOMIC_BUILTIN=OFF \
    -DCMAKE_SYSTEM_NAME=Generic -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY \
    -DCOMPILER_RT_BAREMETAL_BUILD=ON -DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON \
    -DCOMPILER_RT_BUILTINS_ENABLE_PIC=OFF \
    -DLLVM_CMAKE_DIR="$BUILD/lib/cmake/llvm"
  run "$dir.build.log" ninja -C "$dir"
  mkdir -p "$RUNTIMES/$name/lib"
  cp "$dir/lib/generic/libclang_rt.builtins-powerpc.a" \
    "$RUNTIMES/$name/lib/libclang_rt.builtins.a"

  # EWL as NXP built it is VLE code only: setjmp.S is written in VLE
  # instructions, and config.PA-GCC.mak builds no Book E target. EWL is also
  # written for a long double that is double (_EWL_LONG_DOUBLE_SIZE 64). On a
  # core without SPE, clang's long double is the 128-bit IBM format, and EWL's
  # printf then calls __gcc_qtod, __gcc_dtoq and __gcc_qlt, which compiler-rt
  # does not have, so the soft-float variants get no EWL until IRS029 settles
  # the format. The C++ libraries are left out, as EWL has no sources for the
  # C++ ABI library they need.
  # Implements: SRS229

  if [ "$vle" = yes ] && [ "$float" = hard ]; then
    run "$dir-ewl.cmake.log" cmake -G Ninja -S "$EWL" -B "$dir-ewl" \
      -DEWL_LLVM_ROOT="$BUILD" \
      "-DEWL_TARGET_FLAGS=--target=$TRIPLE;${flags// /;}" \
      -DEWL_LIB_OUT="$dir-ewl/lib"
    run "$dir-ewl.build.log" ninja -C "$dir-ewl" \
      ewl_c99 ewl_m ewl_rt ewl_hosted ewl_uart_e200
    cp "$dir-ewl"/lib/lib{c99,m,rt,hosted,uart_e200}.a "$RUNTIMES/$name/lib/"
    # The -lc of the driver: the C99 library with the math and runtime
    # libraries, as ewl_c9x.specs of the GCC toolchain links them. lld looks
    # for the names in a linker script in the directory of the script first.
    # Implements: SRS231

    echo 'GROUP ( libc99.a libm.a librt.a )' > "$RUNTIMES/$name/lib/libc.a"
  fi

  vleflag=-mno-vle; [ "$vle" = yes ] && vleflag=-mvle
  {
    echo "- Dir: $name"
    echo "  Flags: [--target=powerpc-unknown-unknown-eabi, -mcpu=$cpu, $vleflag, -m$float-float]"
  } >> "$ENTRIES"
  echo "built $name ($flags)"
done
mkdir -p "$RUNTIMES/ewl"
cp -R "$EWL/EWL_C/include" "$RUNTIMES/ewl/"
{
  echo "# Generated by plans/tools/build_e200_runtimes.sh."
  echo "MultilibVersion: 1.0"
  echo "Variants:"
  cat "$ENTRIES"
} > "$YAML"
echo "wrote $YAML"
