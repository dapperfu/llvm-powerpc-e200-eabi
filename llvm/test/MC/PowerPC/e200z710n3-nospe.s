# e200z710n3 has no SPE (AN4802 Table 3; MPC5777MRM Rev. 4.3 ch. 15).
# Verifies: SRS233
# Verifies: STD112

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z710n3 %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: error:

        evaddw 2, 3, 4
