# REQUIRES: ppc
## Verifies: SRS145
## llvm-objcopy converts an executable image to raw binary, Motorola S-record
## and Intel HEX using the load addresses of the image. .data runs at
## 0x40000000 and is loaded at 0x00F98008, after .text at 0x00F98000; every
## form places it at its load address. Each record is checked in full,
## including its checksum, so that each form decodes to the loadable contents.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds a.o -o image.elf

## Raw binary: .text then .data at its load address, with no gap.
# RUN: llvm-objcopy -O binary image.elf image.bin
# RUN: od -An -tx1 -v image.bin | FileCheck %s --check-prefix=BIN
# BIN: 70 00 00 00 00 04 00 00 11 22 33 44 55 66 77 88

## S-record: data records at the load addresses, then the termination.
## The image is below 16 MiB, so the records are S2/S8 (see IRS041).
# RUN: llvm-objcopy -O srec image.elf image.srec
# RUN: FileCheck %s --check-prefix=SREC < image.srec
# SREC:      S0
# SREC-NEXT: S20AF9800070000000000408
# SREC-NEXT: S20CF9800811223344556677880E
# SREC-NEXT: S804F9800082

## Intel HEX: extended linear address 0x00F9, data at 0x8000 and 0x8008.
# RUN: llvm-objcopy -O ihex image.elf image.hex
# RUN: FileCheck %s --check-prefix=IHEX < image.hex
# IHEX:      :0200000400F901
# IHEX-NEXT: :0680000070000000000406
# IHEX-NEXT: :0880080011223344556677880C
# IHEX-NEXT: :0400000500F980007E
# IHEX-NEXT: :00000001FF

#--- a.s
.text
.globl _start
_start:
  e_li 0, 0
  se_blr
.data
  .long 0x11223344, 0x55667788

#--- lds
ENTRY(_start)
SECTIONS {
  .text 0x00F98000 : { *(.text) }
  .data 0x40000000 : AT(0x00F98008) { *(.data) }
}
