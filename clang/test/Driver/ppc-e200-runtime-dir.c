// Verifies: SRS284
// For 32-bit PowerPC with an e200 -mcpu, the runtime path gets
// <cpu>/<vle|booke>/<hard|soft>. mpc5744p is looked up as e200z4251n3.

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=mpc5744p -rtlib=compiler-rt \
// RUN:   -resource-dir=%S/Inputs/resource_dir_ppc_e200 -print-libgcc-file-name \
// RUN:   | FileCheck --check-prefix=Z4251-HARD %s
// RUN: %clang --target=powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z4251-HARD %s
// Z4251-HARD: resource_dir_ppc_e200{{/|\\\\}}lib{{/|\\\\}}powerpc-unknown-unknown-eabi{{/|\\\\}}e200z4251n3{{/|\\\\}}vle{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a

// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -msoft-float \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z4251-SOFT %s
// Z4251-SOFT: e200z4251n3{{/|\\\\}}vle{{/|\\\\}}soft{{/|\\\\}}libclang_rt.builtins.a

// The e200z4251n3 has no classic encoding, so -mno-vle stays vle.
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -mno-vle \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z4251-HARD %s

// e200z446n3 defaults to classic; -mvle selects vle.
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z446n3 \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z446-BOOKE %s
// Z446-BOOKE: e200z446n3{{/|\\\\}}booke{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z446n3 -mvle \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z446-VLE %s
// Z446-VLE: e200z446n3{{/|\\\\}}vle{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a

// e200z760 defaults to VLE; -mno-vle selects booke.
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z760 \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z760-VLE %s
// Z760-VLE: e200z760{{/|\\\\}}vle{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z760 -mno-vle \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z760-BOOKE %s
// Z760-BOOKE: e200z760{{/|\\\\}}booke{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a

// e200z6 has no VLE, so -mvle stays booke.
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z6 -mvle \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=Z6 %s
// Z6: e200z6{{/|\\\\}}booke{{/|\\\\}}hard{{/|\\\\}}libclang_rt.builtins.a

// Any other CPU keeps the bare-metal path.
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e500 \
// RUN:   -rtlib=compiler-rt -resource-dir=%S/Inputs/resource_dir_ppc_e200 \
// RUN:   -print-libgcc-file-name | FileCheck --check-prefix=OTHER %s
// OTHER: powerpc-unknown-unknown-eabi{{/|\\\\}}libclang_rt.builtins{{(-powerpc)?}}.a
