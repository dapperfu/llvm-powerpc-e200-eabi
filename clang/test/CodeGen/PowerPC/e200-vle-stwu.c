// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle -O2 -c %s -o %t
// RUN: llvm-objdump -d %t | FileCheck %s

/*
 * Purpose: Check that a VLE frame update is one legal instruction in the object.
 * Rationale: e_stwu holds a signed 8-bit displacement. A larger r1 update is e_li or e_lis and e_or2i, then stwux, so the back chain and the stack pointer move together.
 * Assumptions: Each local array is passed to use(), so the optimizer keeps its full size. The 16-byte call frame fits e_stwu. A 1024-byte local plus the linkage area is 1040 bytes. A 40000-byte local is above 32 KB.
 * Constraints: Book E stwu is the halfword 94 21. stwux contains the letters stwu, so the rejected form is that mnemonic followed by a space. addi is absent from e_add16i. A space before li, lis, or ori rejects the Book E mnemonic and leaves the e_ form.
 * Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.3, Table 3-1, Table B-3
 */

extern int callee(void);
extern void use(volatile char *);

int caller(void) {
  // CHECK-LABEL: <caller>:
  // CHECK: 18 21 06 f0
  // CHECK-NOT: 94 21
  callee();
  return 1;
}

int frame1040(void) {
  // CHECK-LABEL: <frame1040>:
  // CHECK-NOT: {{stwu[[:space:]]}}
  // CHECK-NOT: addi
  // CHECK: stwux
  // CHECK: e_add16i 1, 1, 1040
  // CHECK-NOT: {{stwu[[:space:]]}}
  // CHECK-NOT: addi
  volatile char buf[1024];
  use(buf);
  return 1;
}

int framehuge(void) {
  // CHECK-LABEL: <framehuge>:
  // CHECK-NOT: {{[[:space:]]lis}}
  // CHECK-NOT: {{[[:space:]]ori}}
  // CHECK-NOT: {{[[:space:]]li[[:space:]]}}
  // CHECK-NOT: {{stwu[[:space:]]}}
  // CHECK: e_lis
  // CHECK: e_or2i
  // CHECK: stwux
  // CHECK-NOT: {{[[:space:]]lis}}
  // CHECK-NOT: {{[[:space:]]ori}}
  // CHECK-NOT: {{[[:space:]]li[[:space:]]}}
  // CHECK-NOT: {{stwu[[:space:]]}}
  volatile char buf[40000];
  use(buf);
  return 1;
}
