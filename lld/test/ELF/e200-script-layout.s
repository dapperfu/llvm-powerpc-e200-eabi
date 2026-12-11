# REQUIRES: ppc
## Verifies: SRS122
## A linker script defines memory regions, assigns sections to them, gives
## .data a run address in RAM and a load address in flash after .vectors, keeps a named
## section, defines symbols and sets the entry point.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds --gc-sections a.o -o out
# RUN: llvm-readelf -h -S -l -s out | FileCheck %s

# CHECK:     Entry point address: 0x8000
# CHECK:     .text   PROGBITS 00008000
# CHECK:     .rodata PROGBITS {{0000800[0-9a-f]}}
# CHECK:     .vectors PROGBITS 00009000
# CHECK:     .data   PROGBITS 40000000
## .data runs in RAM and is loaded in flash after .vectors.
# CHECK:     LOAD {{.*}} 0x40000000 0x0000900c
# CHECK-DAG: 40000000 {{.*}} __data_run
# CHECK-DAG: 0000900c {{.*}} __data_load
# CHECK-DAG: 00000004 {{.*}} __data_size
# CHECK-DAG: vector_table

#--- a.s
.text
.globl reset
reset:
  se_blr
.section .rodata,"a"
r:
.long 7
.section .vectors,"a"
.globl vector_table
vector_table:
  .long reset
  .long r
  .long d
.data
d:
.long 1

#--- lds
MEMORY {
  FLASH (rx) : ORIGIN = 0x8000, LENGTH = 0x2000
  RAM   (rw) : ORIGIN = 0x40000000, LENGTH = 0x1000
}
ENTRY(reset)
SECTIONS {
  .text : { *(.text*) } > FLASH
  .rodata : { *(.rodata*) } > FLASH
  .vectors 0x9000 : { KEEP(*(.vectors)) } > FLASH
  .data : {
    __data_run = .;
    *(.data*)
  } > RAM AT > FLASH
  __data_load = LOADADDR(.data);
  __data_size = SIZEOF(.data);
}
