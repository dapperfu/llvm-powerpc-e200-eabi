# REQUIRES: ppc
## Verifies: SRS130
## Verifies: IRS020
## The linker writes a 32-bit big-endian EM_PPC executable with the entry
## address and EF_PPC_EMB when an input object carries EF_PPC_EMB, and flags 0
## when no input carries it.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-mc -triple=powerpc-unknown-linux-gnu -filetype=obj %s -o %t.l.o
# RUN: ld.lld %t.o -o %t --image-base=0x01000000 --Ttext=0x01000000
# RUN: llvm-readobj -h %t | FileCheck %s --check-prefix=EMB
# RUN: ld.lld %t.l.o -o %t.l --image-base=0x01000000 --Ttext=0x01000000
# RUN: llvm-readobj -h %t.l | FileCheck %s --check-prefix=NOEMB

# EMB:      Class: 32-bit
# EMB:      DataEncoding: BigEndian
# EMB:      Type: Executable
# EMB-NEXT: Machine: EM_PPC
# EMB:      Entry: 0x1000000
# EMB:      Flags [ (0x80000000)
# NOEMB:    Flags [ (0x0)

  .globl _start
_start:
  nop
