// Verifies: IRS012
// The compiler driver prints its version identification for --version.
// The other tools are checked in lld/test/ELF/e200-tool-version.test.

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 --version | FileCheck %s

// CHECK: clang version {{[0-9]+\.[0-9]+\.[0-9]+}}
// CHECK: Target: powerpc-unknown-unknown-eabi
