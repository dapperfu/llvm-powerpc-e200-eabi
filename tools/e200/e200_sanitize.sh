#!/bin/sh
# Purpose: Configure the host tools with address and undefined-behaviour sanitizers.
# Rationale: LLVM's build already accepts both sanitizers through LLVM_USE_SANITIZER.
# Assumptions: cmake and a host compiler are on PATH. The build directory is empty or reusable.
# Constraints: This configures the build. It does not run the test suite and does not hide a sanitizer report.
# Reference: [Req: SRS201], plans/2026-12-10_open-code-requirements.md
set -e
if [ $# -ne 2 ]; then
  echo "usage: e200_sanitize.sh SOURCE BUILD" >&2
  exit 2
fi
cmake -S "$1" -B "$2" -G Ninja \
  -DLLVM_ENABLE_PROJECTS="clang;lld" \
  -DLLVM_TARGETS_TO_BUILD=PowerPC \
  -DLLVM_USE_SANITIZER="Address;Undefined" \
  -DCMAKE_BUILD_TYPE=Debug
