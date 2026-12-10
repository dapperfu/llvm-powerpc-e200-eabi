# e200z710n3 has no SPE (AN4802 Table 3; MPC5777MRM Rev. 4.3 ch. 15).
# Table 3 prints Signal Processing No for this core. Section 15.1
# does not print no SPE. The page footer of the manual is Rev. 4.
# The check stays as written.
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
#     MPC5777M revision 2.0, Core 0/1, e200z710n3, Signal
#     Processing No.
#
# Applicability:
#   Chip: MPC5777M
#   Silicon: unavailable
#   Core: e200z710n3
#   Restrictions: The check stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The check was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# Records the e200 behavior covered by e200z710n3-nospe.
# [Req: SRS233]
# [Req: STD112]

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z710n3 %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: error:

        evaddw 2, 3, 4
