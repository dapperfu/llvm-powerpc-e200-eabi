// REQUIRES: powerpc-registered-target
// Code and data are identical with and without debug information. The driver
// always emits .debug_frame for the e200z4251n3, so -g adds no call frame
// instruction that could change scheduling regions; other processors keep
// the baseline default.

// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=FORCE
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -fno-force-dwarf-frame %s 2>&1 | FileCheck %s --check-prefix=NOFORCE
// RUN: %clang -### -c --target=powerpc-unknown-eabi -mcpu=e500 %s 2>&1 \
// RUN:   | FileCheck %s --check-prefix=NOFORCE
// FORCE: "-fforce-dwarf-frame"
// NOFORCE-NOT: "-fforce-dwarf-frame"

// RUN: %clang -c -O0 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %t0.o
// RUN: %clang -c -O0 -g --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %t0g.o
// RUN: llvm-objcopy -O binary --only-section=.text --only-section=.data \
// RUN:   --only-section=.rodata %t0.o %t0.bin
// RUN: llvm-objcopy -O binary --only-section=.text --only-section=.data \
// RUN:   --only-section=.rodata %t0g.o %t0g.bin
// RUN: cmp %t0.bin %t0g.bin

// RUN: %clang -c -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %t2.o
// RUN: %clang -c -O2 -g --target=powerpc-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   %S/ppc-e200-no-privileged.c -o %t2g.o
// RUN: llvm-objdump -d --no-show-raw-insn --no-addresses %t2.o \
// RUN:   | grep -v 'file format' > %t2.dis
// RUN: llvm-objdump -d --no-show-raw-insn --no-addresses %t2g.o \
// RUN:   | grep -v 'file format' > %t2g.dis
// RUN: diff %t2.dis %t2g.dis

// Records the e200 behavior covered by ppc-e200-debug-same-code.
// [Req: SRS150]
