// REQUIRES: powerpc-registered-target
// -mvle -Os compiles an external call to e_bl and R_PPC_VLE_REL24. That
// relocation addresses a callee at 2 modulo 4. Book E bl is R_PPC_REL24,
// whose displacement must be a multiple of 4 (VLE Programming Environments
// Manual, e_bl; the BD24 field holds a halfword count).

// RUN: rm -rf %t && split-file %s %t
// RUN: %clang -c -Os --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle \
// RUN:   -ffunction-sections %t/caller.c -o %t/caller.o
// RUN: %clang -c --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle \
// RUN:   %t/callee.s -o %t/callee.o
// RUN: llvm-objdump -dr --mattr=+vle %t/caller.o | FileCheck %s --check-prefix=RELOC \
// RUN:   --implicit-check-not=R_PPC_REL24
// RUN: ld.lld -e caller -T %t/link.ld %t/caller.o %t/callee.o -o %t/out
// RUN: llvm-objdump -d --mattr=+vle %t/out | FileCheck %s --check-prefix=LINK

// RELOC: <caller>:
// RELOC: e_bl
// RELOC-NEXT: R_PPC_VLE_REL24 callee
// LINK: <caller>:
// LINK: e_bl 0x1001002 <callee>
// LINK: <callee>:

// Records the e200 behavior covered by ppc-vle-rel24.
// [Req: SRS116]

//--- caller.c
extern void callee(void);

/*
 * Purpose: Call an external function and then return a value.
 * Rationale: The call is not in tail position, so the compiler emits e_bl
 *   rather than e_b. The callee is not defined here, so the call survives.
 * Reference: vle_rel24_alignment plan, -mvle -Os emits R_PPC_VLE_REL24
 */
/* Verifies: SRS116 */
int caller(void) {
  callee();
  return 1;
}

//--- callee.s
.section .text.callee,"axv",@progbits
.p2align 1
.globl callee
callee:
  se_blr

//--- link.ld
SECTIONS {
  .text.caller 0x1000000 : { *(.text.caller) }
  .text.callee 0x1001002 : { *(.text.callee) }
}
