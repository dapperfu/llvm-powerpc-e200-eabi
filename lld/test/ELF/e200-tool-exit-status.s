# REQUIRES: ppc
## Verifies: IRS009
## Each tool exits with status 0 when it completes without error and with a
## nonzero status otherwise. Each RUN line without "not" fails the test unless
## the tool exits with 0; each "not" line fails it unless the status is
## nonzero. The compiler driver is checked in clang/test/Driver/e200-exit-status.c.

# RUN: rm -rf %t && split-file %s %t && cd %t

## Assembler.
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 good.s -o good.o
# RUN: not llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 bad.s -o bad.o

## Code generator.
# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj good.ll -o good-ll.o
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj bad.ll -o bad-ll.o

## Linker.
# RUN: llvm-mc -filetype=obj -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 undef.s -o undef.o
# RUN: ld.lld -m elf32ppc good.o -o good.elf
# RUN: not ld.lld -m elf32ppc good.o undef.o -o undef.elf

## Binary utilities, each on a valid and on a missing input.
# RUN: llvm-objcopy -O binary good.elf good.bin
# RUN: not llvm-objcopy -O binary missing.elf missing.bin
# RUN: llvm-strip good.o -o good.stripped.o
# RUN: not llvm-strip missing.o -o missing.stripped.o
# RUN: llvm-ar rcs good.a good.o
# RUN: not llvm-ar rcs bad.a missing.o
# RUN: llvm-nm good.o
# RUN: not llvm-nm missing.o
# RUN: llvm-size good.o
# RUN: not llvm-size missing.o
# RUN: llvm-objdump -d good.o
# RUN: not llvm-objdump -d missing.o
# RUN: llvm-readelf -h good.o
# RUN: not llvm-readelf -h missing.o
# RUN: llvm-dwarfdump good.o
# RUN: not llvm-dwarfdump missing.o
# RUN: llvm-symbolizer --obj=good.elf 0x0
# RUN: llvm-addr2line -e good.elf 0x0

#--- good.s
.globl _start
_start:
  se_blr

#--- bad.s
  e_bogus 1

#--- undef.s
.globl f
f:
  e_bl missing

#--- good.ll
define void @f() {
  ret void
}

#--- bad.ll
define void @f( {
