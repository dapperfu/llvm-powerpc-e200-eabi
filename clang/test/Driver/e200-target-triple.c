// REQUIRES: powerpc-registered-target
// The driver selects the 32-bit big-endian PowerPC embedded target for
// powerpc-unknown-eabi and for any powerpc triple with environment eabi.
/* Verifies: IRS001 */

// RUN: %clang --target=powerpc-unknown-eabi --no-default-config -### -c %s 2>&1 | FileCheck %s --check-prefix=TRIPLE -DT=powerpc-unknown-unknown-eabi
// RUN: %clang --target=powerpc-none-eabi --no-default-config -### -c %s 2>&1 | FileCheck %s --check-prefix=TRIPLE -DT=powerpc-unknown-none-eabi
// RUN: %clang --target=powerpc-unknown-eabi --no-default-config -dM -E %s | FileCheck %s --check-prefix=MACRO
// RUN: %clang --target=powerpc-none-eabi --no-default-config -dM -E %s | FileCheck %s --check-prefix=MACRO
// RUN: %clang --target=powerpc-unknown-eabi --no-default-config -S -emit-llvm -o - %s | FileCheck %s --check-prefix=IR

// TRIPLE: "-triple" "[[T]]"
// MACRO-DAG: #define __BIG_ENDIAN__ 1
// MACRO-DAG: #define __PPC__ 1
// MACRO-DAG: #define __SIZEOF_POINTER__ 4
// MACRO-NOT: #define __powerpc64__
// IR: target datalayout = "E-m:e-p:32:32
// IR: target triple = "powerpc-unknown-unknown-eabi"
int x;
