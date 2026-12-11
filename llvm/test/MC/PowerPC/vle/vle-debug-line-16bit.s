# Line and CFA rows must land on 2-byte VLE instruction boundaries. With a
# minimum instruction length of 4, each 2-byte advance was truncated and every
# row after a 16-bit se_* instruction was placed 2 bytes early.
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mattr=+vle -filetype=obj %s -o %t
# RUN: llvm-dwarfdump --debug-line %t | FileCheck %s --check-prefix=LINE
# RUN: llvm-dwarfdump --eh-frame %t | FileCheck %s --check-prefix=FRAME

# LINE:      min_inst_length: 2
# LINE:      0x0000000000000000 1 0 1 0 0 0 is_stmt
# LINE-NEXT: 0x000000000000000e 2 0 1 0 0 0 is_stmt prologue_end
# LINE-NEXT: 0x000000000000001e 3 0 1 0 0 0 is_stmt
# LINE-NEXT: 0x0000000000000028 3 0 1 0 0 0 is_stmt end_sequence

# FRAME: Code alignment factor: 2
# FRAME: DW_CFA_advance_loc: 10 to 0xa
# FRAME: DW_CFA_def_cfa_offset: +16
# FRAME: DW_CFA_advance_loc: 2 to 0xc
# FRAME: DW_CFA_def_cfa_register: R31

        .file   1 "t.c"
        .text
f:
        .loc    1 1 0
        .cfi_startproc
        se_mflr 0
        e_stwu  1, -16(1)
        se_stw  31, 12(1)
        se_stw  0, 20(1)
        .cfi_def_cfa_offset 16
        se_mr   31, 1
        .cfi_def_cfa_register r31
        se_stw  3, 8(31)
.Lloop:
        .loc    1 2 0 prologue_end
        e_lis   4, 0
        e_lbz   3, 0(4)
        e_xori  3, 3, 1
        e_stb   3, 0(4)
        .loc    1 3 0
        e_li    3, 1000
        e_bl    f
        se_b    .Lloop
        .cfi_endproc
# Records the e200 behavior covered by vle-debug-line-16bit.
# Verifies: SRS149
# Verifies: SRS095
