# REQUIRES: ppc
## Verifies: IRS040
## A linker script and source attributes alone place the MPC5744P boot header
## at its flash address, followed by the address of the entry point.
## MPC5744PRM Rev. 6, 56.4.5.2: the boot sector holds at offset 0x0 the reset
## configuration half-word (RCHW: bit 7 VLE, bits 8-15 BOOT_ID = 0x5A) and at
## offset 0x4 the application start address. Table 5-4: boot location 0 is
## the low flash block at 0x00F98000. The header is kept under --gc-sections
## although nothing refers to it.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 boot.s -o boot.o
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 start.s -o start.o
# RUN: ld.lld -m elf32ppc -T lds --gc-sections boot.o start.o -o image.elf
# RUN: llvm-objdump -s -j .boot_header image.elf | FileCheck %s --check-prefix=HDR
# RUN: llvm-nm image.elf | FileCheck %s --check-prefix=NM
# RUN: llvm-readelf -h image.elf | FileCheck %s --check-prefix=ENTRY

## RCHW 0x015A (VLE set, BOOT_ID 0x5A), reserved half-word, then _start.
# HDR:      Contents of section .boot_header:
# HDR-NEXT: f98000 015a0000 00f98100

# NM: 00f98100 T _start

# ENTRY: Entry point address: 0xf98100

#--- boot.s
.section .boot_header,"a",@progbits
.globl boot_header
boot_header:
  .short 0x015A
  .short 0
  .long _start

#--- start.s
.section .text.startup,"axv",@progbits
.globl _start
_start:
  se_b _start

#--- lds
ENTRY(_start)
MEMORY {
  BOOT  (rx) : ORIGIN = 0x00F98000, LENGTH = 0x100
  FLASH (rx) : ORIGIN = 0x00F98100, LENGTH = 0x3F00
}
SECTIONS {
  .boot_header : { KEEP(*(.boot_header)) } > BOOT
  .text : { *(.text.startup) *(.text*) } > FLASH
}
