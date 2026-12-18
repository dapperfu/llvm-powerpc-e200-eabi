# Purpose: Check the e200 opcodes against e200_references: wait, evfscfui, mcrxr,
#   data cache locking, and rejection of instructions no e200 manual defines.
# Reference: e200_references/cores/e200z760n3.pdf, section 3.12, Table 3-2, Table 5-15, Table 5-16
# Reference: e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf, Table B-1

# RUN: llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z6 -show-encoding %s 2>&1 | FileCheck --check-prefix=E200 %s
# RUN: llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z759n3 -mattr=-vle -show-encoding %s 2>&1 | FileCheck --check-prefix=E200 %s
# RUN: not llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z759n3 -mattr=-vle --defsym=BAD=1 %s 2>&1 | FileCheck --check-prefix=BAD %s
# RUN: not llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 -mattr=-vle --defsym=NOSPE=1 %s 2>&1 | FileCheck --check-prefix=NOSPE %s
# RUN: llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e500 -show-encoding --defsym=E500=1 %s 2>&1 | FileCheck --check-prefix=E500 %s

.ifndef BAD
.ifndef NOSPE
.ifndef E500
# E200: wait          # encoding: [0x7c,0x00,0x00,0x7c]
wait
# E200: evfscfui 3, 4 # encoding: [0x10,0x60,0x22,0x90]
evfscfui 3, 4
# E200: mcrxr 2       # encoding: [0x7d,0x00,0x04,0x00]
mcrxr 2
# E200: dcbtls 0, 3, 4   # encoding: [0x7c,0x03,0x21,0x4c]
dcbtls 0, 3, 4
# E200: dcbtstls 0, 3, 4 # encoding: [0x7c,0x03,0x21,0x0c]
dcbtstls 0, 3, 4
# E200: dcblc 0, 3, 4    # encoding: [0x7c,0x03,0x23,0x0c]
dcblc 0, 3, 4
.endif
.endif
.endif

.ifdef BAD
# BAD: [[@LINE+1]]:1: error:
vaddubm 0, 0, 0
# BAD: [[@LINE+1]]:1: error:
fadds 0, 0, 0
# BAD: [[@LINE+1]]:1: error:
efdadd 0, 0, 0
# BAD: [[@LINE+1]]:1: error:
efscfd 0, 0
# BAD: [[@LINE+1]]:1: error:
maddld 0, 0, 0, 0
# BAD: [[@LINE+1]]:1: error:
waitrsv
.endif

.ifdef NOSPE
# NOSPE: [[@LINE+1]]:1: error:
evfscfui 0, 0
# NOSPE: [[@LINE+1]]:1: error:
evaddw 0, 0, 0
# NOSPE-NOT: error
efsadd 0, 0, 0
.endif

.ifdef E500
# E500: wait          # encoding: [0x7c,0x00,0x00,0x3c]
wait
# E500: efdadd 0, 0, 0 # encoding: [0x10,0x00,0x02,0xe0]
efdadd 0, 0, 0
# E500: mcrxr 0       # encoding: [0x7c,0x00,0x04,0x00]
mcrxr 0
.endif
