# REQUIRES: ppc
## Verifies: SRS132
## The linker relocates and keeps the debug sections; with --strip-debug it
## removes them and leaves every loaded section unchanged.

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 a.s -o a.o
# RUN: ld.lld -m elf32ppc -T lds a.o -o full
# RUN: ld.lld -m elf32ppc -T lds --strip-debug a.o -o stripped
# RUN: llvm-readelf -S full | FileCheck %s --check-prefix=FULL
# RUN: llvm-objdump -s -j .debug_info -j .debug_line full | FileCheck %s --check-prefix=RELOC
# RUN: llvm-readelf -S stripped | FileCheck %s --check-prefix=STRIP
# RUN: llvm-readobj --program-headers full | grep -v File: > full.l
# RUN: llvm-readobj --program-headers stripped | grep -v File: > stripped.l
# RUN: diff full.l stripped.l
# RUN: llvm-objcopy -O binary full full.bin
# RUN: llvm-objcopy -O binary stripped stripped.bin
# RUN: cmp full.bin stripped.bin

# FULL: .debug_info
# FULL: .debug_line

## The relocations against func (0x2000) and var (0x3000) are applied.
# RELOC:      Contents of section .debug_info:
# RELOC-NEXT: 0000 00002000 00003000
# RELOC:      Contents of section .debug_line:
# RELOC-NEXT: 0000 00002000

# STRIP-NOT: .debug_

#--- a.s
.text
.globl func
func:
  se_blr
.data
.globl var
var:
  .long 5
.section .debug_info,"",@progbits
  .long func
  .long var
.section .debug_line,"",@progbits
  .long func

#--- lds
SECTIONS {
  .text 0x2000 : { *(.text) }
  .data 0x3000 : { *(.data) }
}
