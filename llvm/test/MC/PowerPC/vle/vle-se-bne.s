# Verifies: SRS290
# se_bne is se_bc 0, 2 (branch if CR0[EQ] is clear, VLEPIM Table A-15). A
# core with VLE accepts it and prints se_bc 0, 2 as se_bne. e200z6 has no VLE
# and rejects it.

# RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z4251n3 -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj %s \
# RUN:   | llvm-objdump -d --no-show-raw-insn --mcpu=e200z4251n3 - \
# RUN:   | FileCheck --check-prefix=DIS %s
# RUN: not llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z6 %s 2>&1 \
# RUN:   | FileCheck --check-prefix=Z6 %s

# CHECK: se_bne target  # encoding: [0xe2,A]
# CHECK: se_bne target  # encoding: [0xe2,A]
# DIS: 0: se_bne 0x4
# DIS: 2: se_bne 0x4
# Z6: error: instruction use requires an option to be enabled
# Z6: error: instruction use requires an option to be enabled

  se_bne target
  se_bc 0, 2, target
target:
  se_blr
