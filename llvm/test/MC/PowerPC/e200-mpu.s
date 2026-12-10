# The core MPU instructions of the MPC57xx e200z4 cores (MPC5744P RM, Rev. 6,
# 15.9.3 to 15.9.5): tlbre, tlbwe and tlbsync with bit 6 set and no operands.
# The e200z4251n3 is VLE only, and the three keep this encoding in VLE code.
# Sections 15.9.3 to 15.9.5 name mpure, mpuwe, and mpusync.
# The sentence above names tlbre, tlbwe, and tlbsync. The checks
# stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   NXP Semiconductors:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual
#     Revision: Rev. 6
#     Date: 06/2016
#     Section: 15.9.3, 15.9.4, and 15.9.5
#     Page: 418 and 419
#     PDF Page: 780 and 781
#     The sections are titled mpure, mpuwe, and mpusync.
#
# Applicability:
#   Chip: MPC5744P
#   Silicon: unavailable
#   Core: e200z4251n3, as named in chapter 15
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

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -show-encoding \
# RUN:   %s | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 -mattr=+mpu \
# RUN:   -show-encoding %s | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 %s 2>&1 | \
# RUN:   FileCheck %s --check-prefix=NOMPU --implicit-check-not=error:
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj \
# RUN:   %s | llvm-objdump -d --no-show-raw-insn --mcpu=e200z4251n3 - | \
# RUN:   FileCheck %s --check-prefix=DIS

# CHECK: mpure    # encoding: [0x7e,0x00,0x07,0x64]
# CHECK: mpuwe    # encoding: [0x7e,0x00,0x07,0xa4]
# CHECK: mpusync  # encoding: [0x7e,0x00,0x04,0x6c]
# NOMPU: error: instruction use requires an option to be enabled
# NOMPU: error: instruction use requires an option to be enabled
# NOMPU: error: instruction use requires an option to be enabled
# DIS: mpure
# DIS-NEXT: mpuwe
# DIS-NEXT: mpusync
mpure
mpuwe
mpusync
# Records the e200 behavior covered by e200-mpu.
# [Req: SRS023]
