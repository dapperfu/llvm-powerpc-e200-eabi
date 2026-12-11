# REQUIRES: ppc
## Verifies: SRS127
## A VLE call or branch whose target is outside the range of the instruction
## is reported as an error; no range-extension sequence is inserted. Targets
## at the limit of each range link. Limits (bytes, from the branch):
##   R_PPC_VLE_REL24 (e_b, e_bl):  [-16777216, 16777214]
##   R_PPC_VLE_REL15 (e_bc):       [-32768, 32766]
##   R_PPC_VLE_REL8  (se_b, se_bl): [-256, 254]

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T in.lds a.o -o in
# RUN: llvm-objdump -d --no-show-raw-insn in | FileCheck %s --check-prefix=IN
# RUN: not ld.lld -m elf32ppc -T out.lds a.o -o out 2>&1 | FileCheck %s --check-prefix=OUT

# IN:      1000: e_bl 0x1000ffe
# IN:      1004: e_beq 0x9002
# IN:      1008: se_b 0x1106

# OUT:     error: a.o:(.text.a+0x0): relocation R_PPC_VLE_REL24 out of range: 16777216 is not in [-16777216, 16777215]; references 'f24'
# OUT:     error: a.o:(.text.a+0x4): relocation R_PPC_VLE_REL15 out of range: 32768 is not in [-32768, 32767]; references 'f15'
# OUT:     error: a.o:(.text.a+0x8): relocation R_PPC_VLE_REL8 out of range: 256 is not in [-256, 255]; references 'f8'

#--- a.s
.section .text.a,"axv"
.globl _start
_start:
  e_bl f24
  e_beq f15
  se_b f8
.section .text.f8,"axv"
.globl f8
f8: se_blr
.section .text.f15,"axv"
.globl f15
f15: se_blr
.section .text.f24,"axv"
.globl f24
f24: se_blr

#--- in.lds
SECTIONS {
  .a 0x1000 : { *(.text.a) }
  .f8 0x1106 : { *(.text.f8) }
  .f15 0x9002 : { *(.text.f15) }
  .f24 0x1000ffe : { *(.text.f24) }
}

#--- out.lds
SECTIONS {
  .a 0x1000 : { *(.text.a) }
  .f8 0x1108 : { *(.text.f8) }
  .f15 0x9004 : { *(.text.f15) }
  .f24 0x1001000 : { *(.text.f24) }
}
