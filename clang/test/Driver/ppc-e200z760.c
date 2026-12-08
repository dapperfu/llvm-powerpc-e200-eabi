// The driver selects one e200z760 processor for both spellings, and a
// different processor for the e200z759n3. e200z760RM, Rev. 2, cover (PDF
// page 1). e200z759n3CRM, Rev. 2, chapter 1 (printed page 23, PDF page 21).
// Verifies: IRS057
// Verifies: IRS058
// Verifies: SRS213
// Verifies: SRS214
// Verifies: STD091
// Verifies: STD092

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z760 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z760n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z760
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z759n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z759
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 2>&1 \
// RUN:   | FileCheck %s --check-prefix=Z4

// Z760: "-target-cpu" "e200z760"
// Z760-NOT: "-target-cpu" "e200z760n3"
// Z760-NOT: "-target-cpu" "e200z759n3"
// Z760: "-mfloat-abi" "hard"
// Z759: "-target-cpu" "e200z759n3"
// Z759-NOT: "-target-cpu" "e200z760"
// Z759: "-mfloat-abi" "hard"
// Z4: "-target-cpu" "e200z446n3"
// Z4-NOT: "-target-cpu" "e200z760"
// Z4-NOT: "-target-cpu" "e200z759n3"

// A shorter spelling is not the e200z759n3, and the family name is not the
// e200z760. Neither request may leave an output file.
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z759 -o %t759.o
// RUN: not test -f %t759.o
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z7 -o %t7.o
// RUN: not test -f %t7.o
