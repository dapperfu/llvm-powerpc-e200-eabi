/*
 * Purpose: Check that -print-libgcc-file-name names the e200 variant directory.
 * Rationale: The example build accepts the archive only when this path exists, so the driver has to print the directory for that CPU, encoding, and float ABI.
 * Assumptions: No matching archive is installed in the test resource directory, so the printed path is the first library path.
 * Constraints: The checks cover the MPC5744P flags, a chip alias, soft float, and a classic Book E core. They do not build the archives.
 * Reference: [Req: SRS108], plans/20261211_111737_working-target-runtimes.md
 * Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
 * Reference: [Req: STD200], plans/20261211_111737_working-target-runtimes.md
 */

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mbig-endian -mvle -mregnames -mhard-float -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z4251 %s
// RUN: %clang --target=powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 -mvle -mhard-float -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z4251 %s
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=mpc5744p -mhard-float -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z4251 %s
// Z4251: powerpc-unknown-unknown-eabi{{/|\\}}e200z4251n3{{/|\\}}vle{{/|\\}}hard{{/|\\}}libclang_rt.builtins.a

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -msoft-float -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z4251SOFT %s
// Z4251SOFT: powerpc-unknown-unknown-eabi{{/|\\}}e200z4251n3{{/|\\}}vle{{/|\\}}soft{{/|\\}}libclang_rt.builtins.a

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z760 -mno-vle -mhard-float -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z760BOOK %s
// Z760BOOK: powerpc-unknown-unknown-eabi{{/|\\}}e200z760{{/|\\}}booke{{/|\\}}hard{{/|\\}}libclang_rt.builtins.a

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z446n3 -rtlib=compiler-rt -print-libgcc-file-name 2>&1 | FileCheck --check-prefix=Z446 %s
// Z446: powerpc-unknown-unknown-eabi{{/|\\}}e200z446n3{{/|\\}}vle{{/|\\}}hard{{/|\\}}libclang_rt.builtins.a
