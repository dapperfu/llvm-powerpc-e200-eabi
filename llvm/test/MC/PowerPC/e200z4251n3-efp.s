# The e200z4251n3 has 32-bit GPRs and the scalar part of EFPU2 only: no SPE
# APU, no vector floating point and no efd* (AN4802, Rev. 0, Table 3; MPC5744P
# RM, Rev. 6, 14.3 and Table 15-6). The same instructions are accepted for the
# e200z4 (e200z446n3), which has SPE 1.1 and the vector EFPU2 instructions.
# Table 3 prints 32x32, LSP, and Scalar, and Table 15-6 is
# titled single-precision scalar. These pages do not print no
# SPE or no efd. The checks stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor, Inc.:
#     cores/MPC57xx e200zx Core Differences [AN4802].pdf
#     Document: Qorivva MPC57xx e200zx Core Differences
#     Revision: Rev 0
#     Date: 10/2013
#     Section: 2.1 Table 3
#     Page: 4
#     PDF Page: 4
#     MPC5744P revision 2.0, Core 0, e200z4251n3, 32x32,
#     Signal Processing LSP, Floating Point Scalar.
#   NXP Semiconductors:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual
#     Revision: Rev. 6
#     Date: 06/2016
#     Section: 14.3 Features and Table 15-6
#     Page: 356 and 379
#     PDF Page: 718 and 741
#     Section 14.3 lists a 32-bit GPR file, EFPU2 single-precision,
#     and an LSP APU. Table 15-6 is titled EFPU single-precision
#     scalar floating-point instruction timing.
#
# Applicability:
#   Chip: MPC5744P
#   Silicon: unavailable
#   Core: e200z4251n3
#   Restrictions: The checks stay as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The checks were not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 %s \
# RUN:   2>&1 >/dev/null | FileCheck %s --check-prefix=ERR \
# RUN:     --implicit-check-not=error:
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 %s \
# RUN:   2>/dev/null | FileCheck %s --check-prefix=OK
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 -mattr=+vle %s \
# RUN:   2>&1 >/dev/null | FileCheck %s --check-prefix=Z4ERR \
# RUN:     --implicit-check-not=error:

# The scalar instructions of Table 15-6, EFPU2 additions and multiply-add
# included.
# OK: efsadd 3, 4, 5
efsadd %r3, %r4, %r5
# OK: efsmadd 3, 4, 5
efsmadd %r3, %r4, %r5
# OK: efsmax 3, 4, 5
efsmax %r3, %r4, %r5
# OK: efssqrt 3, 4
efssqrt %r3, %r4
# OK: efscfh 3, 5
efscfh %r3, %r5
# OK: efststlt 1, 4, 5
efststlt %cr1, %r4, %r5

# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
brinc %r3, %r4, %r5
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evaddw %r3, %r4, %r5
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evldd %r3, 8(%r4)
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evmra %r3, %r4
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evfsadd %r3, %r4, %r5
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evfsmadd %r3, %r4, %r5
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evfsmax %r3, %r4, %r5
# ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
evfscfh %r3, %r5
# ERR: :[[@LINE+2]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
# Z4ERR: :[[@LINE+1]]:{{[0-9]+}}: error: instruction use requires an option to be enabled
efdadd %r3, %r4, %r5
# Records the e200 behavior covered by e200z4251n3-efp.
# [Req: SRS022]
