# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s -o %t.o
# RUN: llvm-readobj -r %t.o | FileCheck %s --check-prefix=RELOC
# RUN: llvm-objdump -d %t.o | FileCheck %s --check-prefix=DIS

# A branch to a label in the same section is resolved at assembly time; a
# branch to an undefined symbol or to another section gets a relocation.

	.text
start:
	e_b local
	se_b local
	e_bl extern_fn
	e_b other
	se_nop
local:
	se_blr

	.section .text.other,"ax",@progbits
other:
	se_blr

# DIS:      e_b 0x10 <local>
# DIS-NEXT: se_b 0x10 <local>

# RELOC:      Section ({{[0-9]+}}) .rela.text {
# RELOC-NEXT:   0x6 R_PPC_VLE_REL24 extern_fn 0x0
# RELOC-NEXT:   0xA R_PPC_VLE_REL24 .text.other 0x0
# RELOC-NEXT: }

# Records the e200 behavior covered by req-local-refs.
# [Req: SRS038]
