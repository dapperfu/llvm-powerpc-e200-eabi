# Verifies: SRS039
# In VLE code a branch written without a size (b, bl, beq ...) takes the
# shortest form whose range reaches the target: the BD8 form (se_b, se_bl,
# se_bc) for -256..254 bytes, else the BD24 form (e_b, e_bl) or the BD15 form
# (e_bc). Targets just inside and just outside each BD8 limit, a target in
# another section and an undefined target are checked. A conditional on
# another CR field uses e_bc. An explicitly sized se_b keeps its size and
# reports a target out of range.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-objdump -d -r --mcpu=e200z4251n3 --no-show-raw-insn %t.o | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj \
# RUN:   --defsym=ERR=1 %s -o /dev/null 2>&1 | FileCheck %s --check-prefix=ERR

# CHECK:      0: se_b 0xfe <a>
# CHECK:      4: e_b 0x104 <b>
# CHECK:      8: se_bl 0xfe <a>
# CHECK:      c: se_beq 0xfe <a>
# CHECK:      10: e_beq 0x110 <c>
# CHECK:      14: e_bne 1, 0xfe <a>
# CHECK:      18: e_bltl 0xfe <a>
# CHECK:      1c: e_b 0x1c
# CHECK-NEXT: R_PPC_VLE_REL24 .text.other
# CHECK:      20: e_bl 0x20
# CHECK-NEXT: R_PPC_VLE_REL24 ext
# CHECK:      300: se_b 0x200 <d>
# CHECK:      304: e_b 0x200 <d>

## a is 254 bytes after the first branch, b and c 256 bytes after theirs;
## d is 256 bytes before the branch at 0x300 and 260 before the one at 0x304.
  .org 0x0
  b    a
  .org 0x4
  b    b
  .org 0x8
  bl   a
  .org 0xc
  beq  a
  .org 0x10
  beq  c
  .org 0x14
  bne  cr1, a
  .org 0x18
  bltl a
  .org 0x1c
  b    other
  .org 0x20
  bl   ext
  .org 0xfe
a: se_nop
  .org 0x104
b: se_nop
  .org 0x110
c: se_nop
  .org 0x200
d: se_nop
  .org 0x300
  b    d
  .org 0x304
  b    d

.ifdef ERR
# ERR: error: branch target out of range (1000 not between -256 and 254)
  se_b far
  .space 998
far:
.endif

  .section .text.other,"ax",@progbits
other:
  se_blr
