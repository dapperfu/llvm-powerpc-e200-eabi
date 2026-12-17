// REQUIRES: powerpc-registered-target
// A non-tail call uses e_stwu for a 16-byte frame. A frame larger than the
// D8 displacement uses stwux. Neither function contains Book E stwu
// (halfword 94 21, primary opcode 37).

// RUN: %clang -c -O2 --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mvle \
// RUN:   %s -o %t
// RUN: llvm-objdump -d --mattr=+vle %t | FileCheck %s

extern void other(void);
extern void use(char *);

// CHECK-LABEL: <call_frame>:
// CHECK: 18 21 06 f0
// CHECK-NOT: 94 21
int call_frame(void) {
  other();
  return 1;
}

// CHECK-LABEL: <wide_frame>:
// CHECK: stwux
// CHECK-NOT: 94 21
void wide_frame(void) {
  volatile char buf[256];
  use((char *)buf);
}

// Records the e200 behavior covered by ppc-vle-stwu.
// [Req: SRS093]
