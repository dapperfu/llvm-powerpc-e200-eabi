# Decorated storage (Power ISA 2.07B Book II ch. 8; EREF 2.0 4.6.1.2.9) and
# the cache-bypass forms of the MPC57xx e200z4 cores (MPC5744P RM, Rev. 6,
# Table 34-1). The decoration is rA and the address rB. The words are X-form
# primary opcode 31 and keep their encoding in VLE code (Power ISA 2.07B Book
# VLE ch. 7); the e200z4251n3 is VLE only. dsn is extended opcode 483 as in
# Power ISA 2.07B (EREF 2.0 gives 473).
# Section 34.1 says rA is the decoration and rB is the address,
# and Table 34-1 lists lbdx and lbdcbx. The table does not list
# dsn. The checks stay as written.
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
#     Section: 34.1 Introduction, Table 34-1
#     Page: 945 and 946
#     PDF Page: 1307 and 1308
#     rB is the effective address and rA is the decoration.
#     Table 34-1 lists lbdx and lbdcbx.
#
# Applicability:
#   Chip: MPC5744P
#   Silicon: unavailable
#   Core: the e200zX cores named in section 34.1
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
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 \
# RUN:   -mattr=+decorated-cache-bypass -show-encoding %s | FileCheck %s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 \
# RUN:   -mattr=+vle,+decorated-storage %s -o /dev/null 2>&1 | \
# RUN:   FileCheck %s --check-prefix=NOCB --implicit-check-not=error:
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 %s -o /dev/null \
# RUN:   2>&1 | FileCheck %s --check-prefix=NODS
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj \
# RUN:   %s | llvm-objdump -d --no-show-raw-insn --mcpu=e200z4251n3 - | \
# RUN:   FileCheck %s --check-prefix=DIS

# CHECK: lbdx 5, 3, 4     # encoding: [0x7c,0xa3,0x24,0x06]
# CHECK: lhdx 5, 3, 4     # encoding: [0x7c,0xa3,0x24,0x46]
# CHECK: lwdx 5, 3, 4     # encoding: [0x7c,0xa3,0x24,0x86]
# CHECK: stbdx 5, 3, 4    # encoding: [0x7c,0xa3,0x25,0x06]
# CHECK: sthdx 5, 3, 4    # encoding: [0x7c,0xa3,0x25,0x46]
# CHECK: stwdx 5, 3, 4    # encoding: [0x7c,0xa3,0x25,0x86]
# CHECK: dsn 3, 4         # encoding: [0x7c,0x03,0x23,0xc6]
# CHECK: lbdcbx 5, 3, 4   # encoding: [0x7c,0xa3,0x24,0x04]
# CHECK: lhdcbx 5, 3, 4   # encoding: [0x7c,0xa3,0x24,0x44]
# CHECK: lwdcbx 5, 3, 4   # encoding: [0x7c,0xa3,0x24,0x84]
# CHECK: stbdcbx 5, 3, 4  # encoding: [0x7c,0xa3,0x25,0x04]
# CHECK: sthdcbx 5, 3, 4  # encoding: [0x7c,0xa3,0x25,0x44]
# CHECK: stwdcbx 5, 3, 4  # encoding: [0x7c,0xa3,0x25,0x84]

# Without decorated-cache-bypass only the cache-bypass forms are rejected.
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: lbdcbx 5, 3, 4
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: lhdcbx 5, 3, 4
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: lwdcbx 5, 3, 4
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: stbdcbx 5, 3, 4
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: sthdcbx 5, 3, 4
# NOCB:      error: instruction use requires an option to be enabled
# NOCB-NEXT: stwdcbx 5, 3, 4

# NODS-COUNT-13: error: instruction use requires an option to be enabled

# DIS:      lbdx 5, 3, 4
# DIS-NEXT: lhdx 5, 3, 4
# DIS-NEXT: lwdx 5, 3, 4
# DIS-NEXT: stbdx 5, 3, 4
# DIS-NEXT: sthdx 5, 3, 4
# DIS-NEXT: stwdx 5, 3, 4
# DIS-NEXT: dsn 3, 4
# DIS-NEXT: lbdcbx 5, 3, 4
# DIS-NEXT: lhdcbx 5, 3, 4
# DIS-NEXT: lwdcbx 5, 3, 4
# DIS-NEXT: stbdcbx 5, 3, 4
# DIS-NEXT: sthdcbx 5, 3, 4
# DIS-NEXT: stwdcbx 5, 3, 4

lbdx 5, 3, 4
lhdx 5, 3, 4
lwdx 5, 3, 4
stbdx 5, 3, 4
sthdx 5, 3, 4
stwdx 5, 3, 4
dsn 3, 4
lbdcbx 5, 3, 4
lhdcbx 5, 3, 4
lwdcbx 5, 3, 4
stbdcbx 5, 3, 4
sthdcbx 5, 3, 4
stwdcbx 5, 3, 4
# Records the e200 behavior covered by e200-decorated.
# [Req: SRS023]
