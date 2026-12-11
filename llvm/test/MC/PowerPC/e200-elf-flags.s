# Verifies: SRS044
# Verifies: IRS020
# The assembler writes a 32-bit big-endian EM_PPC relocatable object with
# EF_PPC_EMB (0x80000000) for the embedded ABI triples, and leaves the flag
# off for other 32-bit and 64-bit PowerPC triples.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-readobj -h %t.o | FileCheck %s --check-prefix=EMB
# RUN: llvm-mc -triple=powerpc-unknown-eabihf -mcpu=e200z4251n3 -filetype=obj %s -o %t.hf.o
# RUN: llvm-readobj -h %t.hf.o | FileCheck %s --check-prefix=EMB
# RUN: llvm-mc -triple=powerpc-unknown-linux-gnu -filetype=obj %s -o %t.l.o
# RUN: llvm-readobj -h %t.l.o | FileCheck %s --check-prefix=NOEMB
# RUN: llvm-mc -triple=powerpc64-unknown-linux-gnu -filetype=obj %s -o %t.64.o
# RUN: llvm-readobj -h %t.64.o | FileCheck %s --check-prefix=NOEMB

# EMB:      Class: 32-bit
# EMB:      DataEncoding: BigEndian
# EMB:      Type: Relocatable
# EMB-NEXT: Machine: EM_PPC
# EMB:      Flags [ (0x80000000)
# NOEMB:    Flags [ (0x0)

  .text
  nop
