# Purpose: Check that se_bne assembles as se_bc 0, 2 on a VLE core.
# Rationale: The EWL setjmp source uses that simplified mnemonic, and VLEPIM defines the expansion.
# Assumptions: A branch to its own label has a zero displacement.
# Constraints: e200z6 has no VLE, so the mnemonic is rejected there.
# Reference: [Req: SRS025], plans/20261211_111737_working-target-runtimes.md
# Reference: e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf, p. 40, section A.5.3

# RUN: llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z4251n3 -show-encoding %s | FileCheck %s
# RUN: not llvm-mc -triple powerpc-unknown-unknown-eabi -mcpu=e200z6 -show-encoding %s 2>&1 | FileCheck %s --check-prefix=Z6

lab:
se_bne lab
se_bc 0, 2, lab

# CHECK: se_bne lab
# CHECK: encoding: [0xe2,A]
# CHECK: se_bne lab
# CHECK: encoding: [0xe2,A]
# Z6: instruction use requires an option to be enabled
