// The e200z425n3 is the MPC5743R core. -mcpu=mpc5743r selects that core.
// It is a different processor from the e200z4251n3 and from the e200z4
// family model. AN4658, as recorded in SSS001: VLE only, no SPE.
// Verifies: IRS047
// Verifies: IRS048
// Verifies: SRS180
// Verifies: SRS182

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5743r \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z425
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4251n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4251
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z446n3 \
// RUN:   2>&1 | FileCheck %s --check-prefix=Z4

// Z425: "-target-cpu" "e200z425n3"
// Z425-NOT: "-target-cpu" "e200z4251n3"
// Z425-NOT: "-target-cpu" "e200z446n3"
// Z425: "-mfloat-abi" "hard"
// Z4251: "-target-cpu" "e200z4251n3"
// Z4251-NOT: "-target-cpu" "e200z425n3"
// Z4: "-target-cpu" "e200z446n3"
// Z4-NOT: "-target-cpu" "e200z425n3"

// Both spellings produce the same assembly.
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=e200z425n3 %s \
// RUN:   -o %t425.s
// RUN: %clang -S -O2 --target=powerpc-unknown-eabi -mcpu=mpc5743r %s \
// RUN:   -o %t5743.s
// RUN: diff %t425.s %t5743.s

// -mvle is accepted. -mno-vle is rejected, as is a feature this core lacks.
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   -mvle 2>&1 | FileCheck %s --check-prefix=Z425
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=e200z425n3 \
// RUN:   -mno-vle -o %t.novle.o 2>&1 | FileCheck %s --check-prefix=NOVLE
// RUN: not test -f %t.novle.o
// RUN: not %clang -c --target=powerpc-unknown-eabi %s -mcpu=mpc5743r \
// RUN:   -mspe2 -o %t.spe.o 2>&1 | FileCheck %s --check-prefix=SPE
// RUN: not test -f %t.spe.o
// NOVLE: error: option '-mno-vle' cannot be specified with '-mcpu=e200z425n3'
// SPE: error: option '-mspe2' cannot be specified with '-mcpu=e200z425n3'
