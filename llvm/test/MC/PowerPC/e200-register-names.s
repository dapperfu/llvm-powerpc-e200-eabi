# Verifies: IRS014
# General-purpose registers are accepted as r0-r31, %r0-%r31 and plain
# numbers, condition register fields as cr0-cr7, and special-purpose
# registers by number; all spellings encode the same instruction. A
# register-like identifier inside an expression stays a symbol.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -show-encoding %s | FileCheck %s

# CHECK: se_add 3, 4      # encoding: [0x04,0x43]
# CHECK: se_add 3, 4      # encoding: [0x04,0x43]
# CHECK: se_add 3, 4      # encoding: [0x04,0x43]
se_add r3, r4
se_add %r3, %r4
se_add 3, 4
# CHECK: e_lwz 31, 8(1)   # encoding: [0x53,0xe1,0x00,0x08]
# CHECK: e_lwz 31, 8(1)   # encoding: [0x53,0xe1,0x00,0x08]
# CHECK: e_lwz 31, 8(1)   # encoding: [0x53,0xe1,0x00,0x08]
e_lwz R31, 8(r1)
e_lwz %r31, 8(%r1)
e_lwz 31, 8(1)
# CHECK: e_cmp16i 3, 5     # encoding: [0x70,0x03,0x98,0x05]
# CHECK: cmpw 7, 3, 4     # encoding: [0x7f,0x83,0x20,0x00]
# CHECK: cmpw 7, 3, 4     # encoding: [0x7f,0x83,0x20,0x00]
e_cmp16i r3, 5
cmpw cr7, r3, r4
cmpw 7, 3, 4
# CHECK: mtspr 256, 3     # encoding: [0x7c,0x60,0x43,0xa6]
mtspr 256, r3
# CHECK: e_add16i 3, 4, r3+4
# CHECK-NEXT: fixup A - offset: 2, value: r3+4, kind: fixup_ppc_half16
e_add16i r3, r4, r3+4
