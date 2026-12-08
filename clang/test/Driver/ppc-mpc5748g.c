// The MPC5748G is selected by the full core name. Family names and the
// device name are rejected. Hardware floating point is rejected on Core 2.
// The baseline e200z4 name is left as e200z4.
// Verifies: IRS052
// Verifies: IRS053
// Verifies: IRS054
// Verifies: SRS221
// Verifies: SRS207
// Verifies: STD085
// Verifies: STD089
// Verifies: STD097

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z4204n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z420
// Z420: "-target-cpu" "e200z4204n3"
// Z420: "-mfloat-abi" "hard"

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z210
// Z210: "-target-cpu" "e200z210n3"
// Z210: "-mfloat-abi" "soft"

// RUN: %clang -target powerpc-unknown-eabi -mcpu=e200z446n3 -### %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=BASE
// BASE: "-target-cpu" "e200z446n3"
// BASE-NOT: e200z4204n3

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 -mhard-float \
// RUN:   -c %s -o %t.hard.o 2>&1 | FileCheck %s --check-prefix=HARD
// RUN: not test -f %t.hard.o
// HARD: not allowed with '-mcpu=e200z210n3'

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z210n3 \
// RUN:   -mfloat-abi=hard -c %s -o %t.abi.o 2>&1 | FileCheck %s --check-prefix=ABI
// RUN: not test -f %t.abi.o
// ABI: not allowed with '-mcpu=e200z210n3'

// RUN: not %clang -target powerpc-unknown-eabi -mcpu=mpc5748g -c %s -o %t.dev.o
// RUN: not test -f %t.dev.o
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200z2 -c %s -o %t.z2.o
// RUN: not test -f %t.z2.o
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=e200Z4 -c %s -o %t.Z4.o
// RUN: not test -f %t.Z4.o
// RUN: not %clang -target powerpc-unknown-eabi -mcpu=MPC5748C -c %s -o %t.sis.o
// RUN: not test -f %t.sis.o
