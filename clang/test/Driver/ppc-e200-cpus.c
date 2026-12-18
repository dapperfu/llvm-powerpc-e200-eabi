/*
 * Purpose: Check that an e200 alias becomes the core name and that a prohibited encoding is rejected.
 * Rationale: The driver rewrites the alias before it passes -target-cpu, and a prohibited -mvle must fail.
 * Assumptions: The test runs the driver with -### and does not need a built assembler.
 * Constraints: This does not execute generated code.
 * Reference: [Req: IRS083], plans/2026-12-10_open-code-requirements.md
 * Reference: [Req: IRS061], plans/2026-12-10_open-code-requirements.md
 * Reference: [Req: IRS098], plans/2026-12-10_open-code-requirements.md
 * Reference: [Req: SRS217], plans/2026-12-10_open-code-requirements.md
 * Reference: e200_references/chips/MPC5748G Research Note.md, section 1
 */

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5604p 2>&1 | FileCheck --check-prefix=ALIAS %s
// ALIAS: "-target-cpu" "e200z0h"

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z6 -mvle 2>&1 | FileCheck --check-prefix=NOVLE %s
// NOVLE: error:

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5746c 2>&1 | FileCheck --check-prefix=AMBIG %s
// AMBIG: e200z4204n3

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5607b 2>&1 | FileCheck --check-prefix=Z0H %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=spc560b50 2>&1 | FileCheck --check-prefix=Z0H %s
// Z0H: "-target-cpu" "e200z0h"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5534 2>&1 | FileCheck --check-prefix=Z3 %s
// Z3: "-target-cpu" "e200z3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5644a 2>&1 | FileCheck --check-prefix=Z448 %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=spc564a80 2>&1 | FileCheck --check-prefix=Z448 %s
// Z448: "-target-cpu" "e200z448n3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5744p 2>&1 | FileCheck --check-prefix=Z4251 %s
// Z4251: "-target-cpu" "e200z4251n3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5743r 2>&1 | FileCheck --check-prefix=Z425 %s
// Z425: "-target-cpu" "e200z425n3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=spc58nh92 2>&1 | FileCheck --check-prefix=Z4256 %s
// Z4256: "-target-cpu" "e200z4256n3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5553 2>&1 | FileCheck --check-prefix=Z6 %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5554 2>&1 | FileCheck --check-prefix=Z6 %s
// Z6: "-target-cpu" "e200z6"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5777c 2>&1 | FileCheck --check-prefix=Z759 %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5676r 2>&1 | FileCheck --check-prefix=Z759 %s
// Z759: "-target-cpu" "e200z759n3"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5674f 2>&1 | FileCheck --check-prefix=Z760 %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z760n3 2>&1 | FileCheck --check-prefix=Z760 %s
// Z760: "-target-cpu" "e200z760"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=spc56el60 2>&1 | FileCheck --check-prefix=Z4D %s
// Z4D: "-target-cpu" "e200z4d"
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5565 2>&1 | FileCheck --check-prefix=Z6VLE %s
// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5566 2>&1 | FileCheck --check-prefix=Z6VLE %s
// Z6VLE: "-target-cpu" "e200z6vle"

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4 2>&1 | FileCheck --check-prefix=FAM4 %s
// FAM4: error: unsupported option '-mcpu={{e200z4|e200z420}} (use the full core name, such as -mcpu=e200z4204n3)'
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z420 2>&1 | FileCheck --check-prefix=FAM4 %s
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z2 2>&1 | FileCheck --check-prefix=FAM2 %s
// FAM2: e200z210n3
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z210 2>&1 | FileCheck --check-prefix=FAM2 %s
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5748g 2>&1 | FileCheck --check-prefix=AMBIG %s
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z7 2>&1 | FileCheck --check-prefix=Z7 %s
// Z7: e200z760

// The name e200z4d covers the SPC56EL60 core, the MPC5744P e200z4251n3, and the SPC58 e200z420n3 and e200z425n3.
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z4d 2>&1 | FileCheck --check-prefix=Z4DNAME %s
// Z4DNAME: error: unsupported option '-mcpu=e200z4d (e200z4d names different cores; use -mcpu=spc56el60, -mcpu=e200z4251n3, or -mcpu=e200z425n3)'

// AN4802 Table 3 gives e200z710n3 and e200z425Bn3 no Book E.
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z710n3 -mno-vle 2>&1 | FileCheck --check-prefix=NOBOOKE %s
// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z425Bn3 -mno-vle 2>&1 | FileCheck --check-prefix=NOBOOKE %s
// NOBOOKE: error: unsupported option '-mno-vle'
