# Purpose: Check that e200z0 accepts msync and rejects a time-base read and lwsync.
# Rationale: Section 3.4 names msync, and Table 3-3 says TBU and TBL are not implemented.
# Assumptions: e200z0h uses the same instruction set.
# Constraints: Each case is a separate assembly so one diagnostic does not hide the next.
# Reference: e200_references/cores/E200Z0.pdf, section 3.4 and Table 3-3
# Reference: Req: SRS255, plans/2026-12-10_e200z0-core.md
# Reference: Req: SRS074, plans/2026-12-10_e200z0-core.md
# RUN: split-file %s %t
# RUN: llvm-mc -triple powerpc -mcpu=e200z0 -show-encoding %t/ok.s | FileCheck %s --check-prefix=OK
# RUN: llvm-mc -triple powerpc -mcpu=e200z0h -show-encoding %t/ok.s | FileCheck %s --check-prefix=OK
# RUN: not llvm-mc -triple powerpc -mcpu=e200z0 %t/mftb.s 2>&1 | FileCheck %s --check-prefix=TB
# RUN: not llvm-mc -triple powerpc -mcpu=e200z0h %t/mftb.s 2>&1 | FileCheck %s --check-prefix=TB
# RUN: not llvm-mc -triple powerpc -mcpu=e200z0 %t/lwsync.s 2>&1 | FileCheck %s --check-prefix=LW
# RUN: not llvm-mc -triple powerpc -mcpu=e200z0h %t/lwsync.s 2>&1 | FileCheck %s --check-prefix=LW

#--- ok.s
msync
# OK: msync

#--- mftb.s
mftb 3
# TB: error: time base is not implemented on this processor

#--- lwsync.s
lwsync
# LW: error:
