# Reference:
#   Document: SPC56EL60 Reference Manual
#   Document ID: RM0032
#   File: e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf
#   Expected behavior: e200z4d has SPE 1.1, not SPE2.
# Section 2.5.1 prints APU-SPE 1.1 for the e200z4d. This page
# does not print not SPE2. The check stays as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   STMicroelectronics:
#     chips/SPC56EL60 Reference Manual [RM0032].pdf
#     Document: RM0032, SPC56EL60 32-bit MCU family
#     Revision: DocID15265 Rev 13
#     Date: February 2014
#     Section: 2.5.1 High-performance e200z4d core
#     Page: 72
#     PDF Page: 72
#     Signal processing support: APU-SPE 1.1.
#
# Applicability:
#   Chip: SPC56EL60
#   Silicon: unavailable
#   Core: e200z4d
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

# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4d %s 2>&1 \
# RUN:   | FileCheck %s

# CHECK: instruction use requires an option to be enabled

        evaddd 2, 3, 4
