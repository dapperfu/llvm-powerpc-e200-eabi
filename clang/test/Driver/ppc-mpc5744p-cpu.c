// The device name -mcpu=mpc5744p selects the e200z4251n3 core, the same as
// -mcpu=e200z4251n3.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s 2>&1 \
// RUN:   | FileCheck %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=mpc5744p %s 2>&1 \
// RUN:   | FileCheck %s
// CHECK: "-target-cpu" "e200z4251n3"

// RUN: %clang -E -dM --target=powerpc-unknown-eabi -mcpu=mpc5744p %s \
// RUN:   | FileCheck %s --check-prefix=MACRO
// MACRO: #define __PPCE200Z4__ 1
// MACRO: #define __VLE__ 1

// Verifies: IRS002
