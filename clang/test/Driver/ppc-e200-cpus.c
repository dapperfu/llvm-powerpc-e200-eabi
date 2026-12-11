/*
 * Purpose: Check that an e200 alias becomes the core name and that a prohibited encoding is rejected.
 * Rationale: The driver rewrites the alias before it passes -target-cpu, and a prohibited -mvle must fail.
 * Assumptions: The test runs the driver with -### and does not need a built assembler.
 * Constraints: This does not execute generated code.
 * Reference: [Req: IRS083], plans/2026-12-10_open-code-requirements.md
 * Reference: [Req: IRS061], plans/2026-12-10_open-code-requirements.md
 * Reference: [Req: IRS098], plans/2026-12-10_open-code-requirements.md
 */

// RUN: %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5604p 2>&1 | FileCheck --check-prefix=ALIAS %s
// ALIAS: "-target-cpu" "e200z0h"

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=e200z6 -mvle 2>&1 | FileCheck --check-prefix=NOVLE %s
// NOVLE: error:

// RUN: not %clang -### -c --target=powerpc-unknown-eabi %s -mcpu=mpc5746c 2>&1 | FileCheck --check-prefix=AMBIG %s
// AMBIG: e200z4204n3
