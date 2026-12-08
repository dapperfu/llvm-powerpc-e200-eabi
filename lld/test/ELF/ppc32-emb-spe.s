# REQUIRES: ppc
## R_PPC_EMB_SPE_* mid5/mid10 and remaining R_PPC_EMB_* forms from the Power
## Architecture 32-bit ABI Supplement 1.0 Embedded, 4.13.5.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc spe.s -o spe.o
# RUN: llvm-mc -filetype=obj -triple=powerpc data.s -o data.o
# RUN: ld.lld -T lds spe.o data.o -o out
# RUN: llvm-objdump -s -j .text out | FileCheck %s

## .sdata/.sdata2 each begin 0x8000 before their bases so a and c sit on
## _SDA_BASE_ / _SDA2_BASE_ (offset 0). z0 is at address 8.
##
## SPE_*_SDAREL / SDA2REL mid5 fields are 0.
## SPE_WORD z0: (#lo(8))>>2 = 2 → mid5 bits 16-20 = 2 (0x1000).
## SPE_WORD_SDA a: Y=13, scaled 0 → mid10 = 0x000d0000.
## SDA2REL c / RELSDA a: half16 0.
## NADDR16_LO z0: #lo(0 - 8) = 0xfff8.
## RELSEC16 s0: V = 0.
## RELST_LO s0: #lo(.sdata) = #lo(0x30000) = 0.
# CHECK: Contents of section .text:
# CHECK-NEXT: 10000 10600001 10800001 10a00001 10c00001
# CHECK-NEXT: 10010 10e01001 106d0001 00000000 fff80000
# CHECK-NEXT: 10020 0000

# RUN: llvm-mc -filetype=obj -triple=powerpc bad.s -o bad.o
# RUN: not ld.lld -T lds bad.o data.o -o /dev/null 2>&1 | \
# RUN:   FileCheck %s --check-prefix=ERR
# ERR: relocation R_PPC_EMB_SDAI16 is not supported

#--- spe.s
.globl _start
_start:
  .reloc ., R_PPC_EMB_SPE_WORD_SDAREL, a
  .long 0x10600001
  .reloc ., R_PPC_EMB_SPE_HALF_SDAREL, a
  .long 0x10800001
  .reloc ., R_PPC_EMB_SPE_DOUBLE_SDAREL, a
  .long 0x10a00001
  .reloc ., R_PPC_EMB_SPE_DOUBLE_SDA2REL, c
  .long 0x10c00001
  .reloc ., R_PPC_EMB_SPE_WORD, z0
  .long 0x10e00001
  .reloc ., R_PPC_EMB_SPE_WORD_SDA, a
  .long 0x10600001
  .reloc ., R_PPC_EMB_SDA2REL, c
  .short 0
  .reloc ., R_PPC_EMB_RELSDA, a
  .short 0
  .reloc ., R_PPC_EMB_NADDR16_LO, z0
  .short 0
  .reloc ., R_PPC_EMB_RELSEC16, s0
  .short 0
  .reloc ., R_PPC_EMB_RELST_LO, s0
  .short 0

#--- data.s
.section .sdata,"aw",@progbits
.globl s0
s0:
.space 0x8000
.globl a
a: .long 1
.section .sdata2,"a",@progbits
.space 0x8000
.globl c
c: .long 2
.section .PPC.EMB.sdata0,"aw",@progbits
.globl z0
z0: .long 3

#--- bad.s
  .reloc ., R_PPC_EMB_SDAI16, a
  .short 0

#--- lds
SECTIONS {
  . = 0x8;
  .PPC.EMB.sdata0 : { *(.PPC.EMB.sdata0) }
  . = 0x10000;
  .text : { *(.text) }
  . = 0x20000;
  .sdata2 : { *(.sdata2) }
  . = 0x30000;
  .sdata : { *(.sdata) }
}
