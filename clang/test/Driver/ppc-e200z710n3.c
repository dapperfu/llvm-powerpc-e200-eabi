// Production MPC5777M revision 2.0 application core.
// Authority: MPC5777MRM Rev. 4.3 Chapter 15; AN4802 Rev. 0 Table 2/3.
// Verifies: SRS232
// Verifies: SRS235
// Verifies: STD111

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z710n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z710
// Z710: "-target-cpu" "e200z710n3"
// Z710-NOT: "-target-cpu" "e200z720n3"
// Z710-NOT: "-target-cpu" "e200z759n3"
// Z710: "-mfloat-abi" "hard"
