# Purpose: Check that the gas letter v sets and prints SHF_PPC_VLE.
# Rationale: IRS021 requires that flag on a section that contains VLE instructions.
# Reference: Req: IRS021, plans/20261211_123813_vle-section-flag.md

# RUN: llvm-mc -triple powerpc-unknown-eabi -filetype=obj %s -o - \
# RUN:   | llvm-readobj -S - | FileCheck %s
# RUN: llvm-mc -triple powerpc-unknown-eabi -filetype=asm %s \
# RUN:   | FileCheck %s --check-prefix=ASM
# RUN: not llvm-mc -triple powerpc64-unknown-linux-gnu %s -o /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=PPC64

.section .core_exceptions_table,"axv"

# CHECK: Name: .core_exceptions_table
# CHECK: Flags [ (0x10000006)
# CHECK-NEXT: SHF_ALLOC (0x2)
# CHECK-NEXT: SHF_EXECINSTR (0x4)
# CHECK-NEXT: SHF_PPC_VLE (0x10000000)

# ASM: .section .core_exceptions_table,"axv",@progbits

# PPC64: error: unknown flag
