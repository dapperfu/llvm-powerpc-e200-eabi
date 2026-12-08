# Reference:
#   Document: Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual
#   Document ID: SPE2PIM Rev. 1.0-2
#   File: e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf
#   Page: 3-743
#   Expected behavior: evrnd and evrndwh parse as aliases of evrndw on SPE2.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z760 --show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: evrndw 3, 4 # encoding: [0x10,0x64,0x02,0x0c]
        evrndw 3, 4
# CHECK: evrndw 5, 6 # encoding: [0x10,0xa6,0x02,0x0c]
        evrndwh 5, 6
# CHECK: evrndw 7, 8 # encoding: [0x10,0xe8,0x02,0x0c]
        evrnd 7, 8
