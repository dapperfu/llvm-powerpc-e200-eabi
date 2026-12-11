# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-readobj -S -r %t.o | FileCheck %s
#
# A relocatable object for e200 carries its relocations in SHT_RELA sections
# with explicit addends, and no SHT_REL section.
#
# Verifies: IRS023

# CHECK-NOT:  Type: SHT_REL (0x9)
# CHECK:      Name: .rela.text
# CHECK-NEXT: Type: SHT_RELA (0x4)
# CHECK:      Name: .rela.data
# CHECK-NEXT: Type: SHT_RELA (0x4)
# CHECK-NOT:  Type: SHT_REL (0x9)
# CHECK:      Relocations [
# CHECK:        Section ({{[0-9]+}}) .rela.text {
# CHECK-NEXT:     0x0 R_PPC_VLE_REL24 g 0x0
# CHECK:        Section ({{[0-9]+}}) .rela.data {
# CHECK-NEXT:     0x0 R_PPC_ADDR32 g 0x4

  .text
  .globl f
f:
  e_bl g
  se_blr

  .data
  .long g+4
