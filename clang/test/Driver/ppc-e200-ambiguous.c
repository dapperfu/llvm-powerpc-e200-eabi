// Family and unsuffixed silicon names do not select one instruction set.
// e200z4RM Rev. 0 supports e200z446n3. The e200z7 names in this tree are
// e200z759n3 and e200z760. MPC5777C and MPC5777M are different parts.

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z4 -o %t.o
// RUN: not test -f %t.o
// Z4: error: CPU 'e200z4' is ambiguous
// Z4: note: specify an exact supported e200z4 processor variant
// Z4: note: supported variants: e200z4204n3, e200z4251n3, e200z4256n3, e200z425n3, e200z446n3, e200z448n3, e200z4d

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z7 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z7
// Z7: error: CPU 'e200z7' is ambiguous
// Z7: note: specify an exact supported e200z7 processor variant
// Z7: note: supported variants: e200z759n3, e200z760

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z759 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z759
// Z759: error: CPU 'e200z759' is ambiguous
// Z759: note: the exact name is e200z759n3
// Z759: note: supported variants: e200z759n3

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5777 \
// RUN:   2>&1 | FileCheck %s --check-prefix=C5777
// C5777: error: CPU 'mpc5777' is ambiguous
// C5777: note: MPC5777C and MPC5777M are different parts
// C5777: note: supported variants: mpc5777c (application cores are e200z759n3); mpc5777m does not name one instruction set

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5777m \
// RUN:   2>&1 | FileCheck %s --check-prefix=M5777
// M5777: error: CPU 'mpc5777m' is ambiguous
// M5777: note: microcontroller 'mpc5777m' contains multiple programmable CPU architectures
// M5777: note: documented exact names (AN4802 Table 2) are stubbed and rejected

// Stubbed MPC5777M exact names: known from AN4802, no core RM in tree.
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z710n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z710
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z710n3 -o %t.z710.o
// RUN: not test -f %t.z710.o
// Z710: error: CPU 'e200z710n3' is ambiguous
// Z710: no dedicated e200z710 core reference manual
// Z710: blocked until a core RM is added

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z720n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z720
// Z720: error: CPU 'e200z720n3' is ambiguous
// Z720: no dedicated e200z720 core reference manual

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425Bn3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425B
// Z425B: error: CPU 'e200z425Bn3' is ambiguous
// Z425B: no dedicated e200z425B core reference manual

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5748g \
// RUN:   2>&1 | FileCheck %s --check-prefix=G5748
// G5748: error: CPU 'mpc5748g' is ambiguous
// G5748: note: microcontroller 'mpc5748g' contains multiple programmable CPU architectures
// G5748: note: supported variants: e200z4204n3 (Core 0/1), e200z210n3 (Core 2)

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5746c \
// RUN:   2>&1 | FileCheck %s --check-prefix=C5746
// C5746: error: CPU 'mpc5746c' is ambiguous
// C5746: note: microcontroller 'mpc5746c' contains multiple programmable CPU architectures
// C5746: note: supported variants: e200z4204n3, e200z210n3

// The exact core from e200z4RM Rev. 0 is a processor.
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=EXACT
// EXACT: "-target-cpu" "e200z446n3"
