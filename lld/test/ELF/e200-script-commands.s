# REQUIRES: ppc
## Verifies: IRS039
## The linker accepts the script commands MEMORY, SECTIONS, ENTRY, PROVIDE,
## KEEP, ASSERT, AT, ALIGN, FILL, SORT, symbol assignment and the location
## counter.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds --gc-sections a.o -o out
# RUN: llvm-readelf -h -S -l -s out | FileCheck %s
# RUN: llvm-objdump -s -j .text out | FileCheck %s --check-prefix=FILL
# RUN: llvm-nm out | FileCheck %s --check-prefix=NM
# RUN: not ld.lld -m elf32ppc -T bad.lds a.o -o bad 2>&1 | FileCheck %s --check-prefix=ASSERT

## ENTRY sets the entry point.
# CHECK:      Entry point address: 0x1000
## MEMORY and ALIGN: .data starts at the RAM origin, aligned to 16.
# CHECK:      .text PROGBITS 00001000
# CHECK:      .data PROGBITS 00002000
## AT: .data is loaded in ROM after .text.
# CHECK:      LOAD {{.*}} 0x00002000 0x00001020
## Assignment, the location counter and PROVIDE (used, so defined).
# CHECK-DAG:  00001010 {{.*}} __text_end
# CHECK-DAG:  00002000 {{.*}} __data_start
# CHECK-DAG:  00000040 {{.*}} __stack_size
## KEEP retains .keep_me under --gc-sections.
# CHECK-DAG:  keep_me
## SORT orders .text.a before .text.b.
# CHECK-DAG:  00001000 {{.*}} fa
# CHECK-DAG:  00001002 {{.*}} fb

## FILL pads the gap in .text with 0x5a5a.
# FILL: 1000 00040004 5a5a5a5a

## PROVIDE does not define an unreferenced symbol.
# NM-NOT: __unused

# ASSERT: error: {{.*}}too big

#--- a.s
.section .text.b,"ax"
.globl fb
fb:
  se_blr
.section .text.a,"ax"
.globl fa
fa:
  se_blr
.section .keep_me,"a"
.globl keep_me
keep_me:
  .long __stack_size
  .long fb
  .long d
.data
d:
.long 1

#--- lds
MEMORY {
  ROM (rx) : ORIGIN = 0x1000, LENGTH = 0x1000
  RAM (rw) : ORIGIN = 0x2000, LENGTH = 0x1000
}
ENTRY(fa)
PROVIDE(__stack_size = 0x40);
PROVIDE(__unused = 0x99);
SECTIONS {
  .text : {
    *(SORT(.text.*))
    . = ALIGN(8);
    FILL(0x5a5a5a5a);
    . += 8;
    __text_end = .;
  } > ROM
  .keep_me : { KEEP(*(.keep_me)) } > ROM
  .data : ALIGN(16) { __data_start = .; *(.data) } > RAM AT > ROM
  ASSERT(SIZEOF(.text) < 0x100, "text too big")
}

#--- bad.lds
__stack_size = 0x40;
SECTIONS {
  .text : { *(.text*) }
  ASSERT(SIZEOF(.text) < 2, "text too big")
}
