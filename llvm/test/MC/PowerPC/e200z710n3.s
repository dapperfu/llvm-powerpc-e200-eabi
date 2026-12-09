# Production MPC5777M rev 2.0 application core (MPC5777MRM Rev. 4.3 ch. 15).
# Verifies: SRS233
# Verifies: STD112

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z710n3 -show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: efsadd 2, 3, 4
        efsadd 2, 3, 4
# CHECK: se_blr
        se_blr
