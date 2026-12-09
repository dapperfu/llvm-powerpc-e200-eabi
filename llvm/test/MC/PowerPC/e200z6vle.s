# MPC5566RM, Rev. 2, Table 1-1 names the core e200z6 and sets VLE to yes.
# Table 1-1 prints e200z6 and VLE Y for the MPC5566 column.
# It does not print the spelling e200z6vle. The checks stay as
# written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor:
#     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
#     Document: MPC5566 Microcontroller Reference Manual
#     Revision: Rev. 2
#     Date: not printed on this page
#     Section: 1.4 Table 1-1, MPC5554 and MPC5566 Comparison
#     Page: 1-11
#     PDF Page: 68
#     The MPC5566 column is PowerPC core e200z6 and Variable
#     Length Encoding (VLE) Y.
#
# Applicability:
#   Chip: MPC5566
#   Silicon: unavailable
#   Core: e200z6 with VLE. The check expects e200z6vle.
#   Restrictions: The checks stay as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened for this sentence.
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
# The addendum title is "e200z6 with VLE" (e200z6RMAD1). e200z6vle is that
# compiler spelling. mpc5566 selects it.
# The addendum cover prints e200z6 with VLE and document
# number e200z6RMAD1. It does not print e200z6vle or
# MPC5566. The checks stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor:
#     cores/Addendum to the e200z6 PowerPC Core Reference Manual [e200z6RMAD1].pdf
#     Document: Addendum to the e200z6 PowerPC Core Reference Manual
#     Revision: Rev. 1
#     Date: 10/2006
#     Section: cover
#     Page: cover
#     PDF Page: 1
#     The title line is e200z6 with VLE. Document Number
#     e200z6RMAD1.
#
# Applicability:
#   Chip: not named on this cover
#   Silicon: unavailable
#   Core: e200z6 with VLE
#   Restrictions: The checks stay as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened for this sentence.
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
# Book E is the default instruction
# set. Erratum e779 (MPC55660CE) adds the eight EB689 multiply-adds.
# Erratum e779 lists eight SPE instructions. The page does not
# print EB689. The checks stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor, Inc.:
#     chips/MPC5566 Rev 0 Chip Errata [MPC5566_REV0].pdf
#     Document: MPC55660CE, Mask Set Errata for Mask REV0
#     Revision: Rev. 30 APR 2013
#     Date: 30 APR 2013
#     Section: e779, e200z6: New SPE Instructions Added
#     Page: 22
#     PDF Page: 22
#     e200z6 cores that support VLE also have additional
#     instructions. The page lists eight SPE instructions.
#
# Applicability:
#   Chip: MPC5566
#   Silicon: mask REV0, as printed on the cover
#   Core: e200z6 cores that support VLE
#   Restrictions: The checks stay as written.
#
# Errata:
#   e779 was opened. It is typed Information. No other mask-set
#   file was opened.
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
# SPE2
# is absent (MPC5566RM 3.3.6).
# Section 3.3.6 is titled Signal Processing Extension APU. It
# does not print SPE2. The checks stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor:
#     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
#     Document: MPC5566 Microcontroller Reference Manual
#     Revision: Rev. 2
#     Date: not printed on this page
#     Section: 3.3.6 Signal Processing Extension APU (SPE APU)
#     Page: 3-33
#     PDF Page: 168
#     The section describes the SPE APU. It does not print SPE2.
#
# Applicability:
#   Chip: MPC5566
#   Silicon: unavailable
#   Core: e200z6
#   Restrictions: The checks stay as written.
#
# Errata:
#   UNAVAILABLE for this sentence. The e779 page was opened in
#   another commit and does not discuss section 3.3.6.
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
# The Rev. 0 e200z6 model has no multiply-add.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z6vle -show-encoding %s \
# RUN:   | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=mpc5566 -show-encoding %s \
# RUN:   | FileCheck %s

# CHECK: efsadd 3, 4, 5
efsadd 3, 4, 5
# CHECK: efsmadd 5, 3, 4
efsmadd 5, 3, 4
# CHECK: evfsnmsub 5, 3, 4
evfsnmsub 5, 3, 4

# VLE stays off until -mvle. SPE2, EFPU2, and double precision stay off.
# Section 3.3.6 describes the SPE APU and scalar
# single-precision on the lower half of the GPRs. It does not
# say those features stay off. The checks stay as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Freescale Semiconductor:
#     chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf
#     Document: MPC5566 Microcontroller Reference Manual
#     Revision: Rev. 2
#     Date: not printed on this page
#     Section: 3.3.6 Signal Processing Extension APU (SPE APU)
#     Page: 3-33
#     PDF Page: 168
#     Scalar floating-point instructions operate on the lower
#     half of the GPRs. Vector floating-point instructions
#     operate on two 32-bit single-precision values.
#
# Applicability:
#   Chip: MPC5566
#   Silicon: unavailable
#   Core: e200z6
#   Restrictions: The checks stay as written.
#
# Errata:
#   UNAVAILABLE for this sentence. The e779 page does not
#   discuss this compiler default.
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
# RUN: echo 'e_add16i 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'e_add16i 3, 3, 1' | llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=mpc5566 -mattr=+vle -show-encoding 2>&1 \
# RUN:   | FileCheck %s --check-prefix=VLE
# RUN: echo 'evcmpeqd %cr0, %r3, %r4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=mpc5566 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efsmax 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efdadd 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6vle 2>&1 | FileCheck %s --check-prefix=OFF
# RUN: echo 'efsmadd 5, 3, 4' | not llvm-mc -triple=powerpc-unknown-eabi \
# RUN:   -mcpu=e200z6 2>&1 | FileCheck %s --check-prefix=OFF
# OFF: instruction use requires an option to be enabled
# VLE: e_add16i 3, 3, 1

# One processor. The device name is not a second entry.
# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP \
# RUN:       --implicit-check-not=mpc5566 --implicit-check-not=mpc5674f
# HELP-DAG: e200z6vle
# HELP-DAG: e200z6
