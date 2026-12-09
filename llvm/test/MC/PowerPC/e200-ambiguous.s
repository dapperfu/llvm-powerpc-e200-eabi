# Family names are rejected by llvm-mc, llc and llvm-objdump with the same note.
# e200z4RM Rev. 0 supports e200z446n3.
# Verifies: SRS238
# Verifies: STD113

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4 %s 2>&1 | \
# RUN:   FileCheck %s --check-prefix=Z4
# RUN: echo 'define void @f() { ret void }' | not llc \
# RUN:   -mtriple=powerpc-unknown-eabi -mcpu=e200z4 -o /dev/null 2>&1 | \
# RUN:   FileCheck %s --check-prefix=Z4
# Z4: error: CPU 'e200z4' is ambiguous
# Z4: note: specify an exact supported e200z4 processor variant
# Z4: note: supported variants: e200z4201n3, e200z4204n3, e200z4251n3, e200z4256n3, e200z425n3, e200z446n3, e200z448n3, e200z4d

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 -filetype=obj %s \
# RUN:   -o %t.o
# RUN: not llvm-objdump -d --mcpu=e200z4 %t.o 2>&1 | FileCheck %s --check-prefix=Z4
# RUN: not llvm-objdump -d --mcpu=e200z7 %t.o 2>&1 | FileCheck %s --check-prefix=Z7
# RUN: not llvm-objdump -d --mcpu=mpc5777 %t.o 2>&1 | FileCheck %s --check-prefix=C5777
# RUN: not llvm-objdump -d --mcpu=mpc5777m %t.o 2>&1 | FileCheck %s --check-prefix=M5777
# RUN: echo 'se_blr' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z425Bn3 \
# RUN:   2>&1 | FileCheck %s --check-prefix=Z425B
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z720n3 %s 2>&1 | \
# RUN:   FileCheck %s --check-prefix=Z720
# Z7: error: CPU 'e200z7' is ambiguous
# Z7: note: supported variants: e200z710n3, e200z7260n3, e200z759n3, e200z760
# C5777: error: CPU 'mpc5777' is ambiguous
# M5777: error: CPU 'mpc5777m' is ambiguous
# M5777: note: supported production cores: e200z710n3 (application), e200z425Bn3
# Z425B-NOT: error:
# Z425B: se_blr
# Z720: error: CPU 'e200z720n3' is ambiguous
# Appendix A of the revision 4 notes adds the core name
# e200z720n3, then changes that name to e200z710n3. These
# pages do not say preproduction or device revision 1.0.
# The line stays as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   NXP Semiconductors:
#     chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf
#     Document: MPC5777M Reference Manual
#     Revision: Rev. 4, as printed on these pages
#     Date: 04/2015
#     Section: Appendix A, Release Notes for Revision 4
#     Page: 4645 and 4649
#     PDF Page: 4701 and 4705
#     PDF page 4701, section A.1, added the name of the core
#     (e200z720n3). PDF page 4705, section A.13, changed the
#     e200z720n3 core name to e200z710n3.
#
# Applicability:
#   Chip: MPC5777M
#   Silicon: unavailable
#   Core: e200z720n3, later named e200z710n3 in these notes
#   Restrictions: The line stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   IMPLEMENTATION_MISMATCH
#
# Verification:
#   The line was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# Z720: preproduction MPC5777M revision 1.0
# Z720: out of scope

blr
