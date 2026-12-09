# Reference:
#   Document: Qorivva MPC57xx e200zx Core Differences
#   Document ID: AN4802 Rev. 0
#   File: e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf
#   Table: Table 3
#   Expected behavior: VLE-only MPC5748G/MPC5746C cores reject SPE2.
# Table 3 prints Book E No and Signal Processing No for the
# MPC5748G e200z210n3 and e200z4204n3 rows. MPC5746C is not
# in this document. The checks stay as written.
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
#     Page: 3 and 4
#     PDF Page: 3 and 4
#     MPC5748G revision 1.0, Core 2 e200z210n3 and Core
#     e200z4204n3, Book E No, Signal Processing No.
#
# Applicability:
#   Chip: MPC5748G. MPC5746C is not in this document.
#   Silicon: unavailable
#   Core: e200z210n3 and e200z4204n3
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
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 %s 2>&1 \
# RUN:   | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z0h %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: instruction use requires an option to be enabled

        evaddd 2, 3, 4
