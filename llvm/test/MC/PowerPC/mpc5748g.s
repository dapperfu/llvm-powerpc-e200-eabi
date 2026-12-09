# MPC5748G configurations. VLE integer mnemonics assemble. Scalar efs*
# assembles for the e200z4204n3. SPE, non-VLE Book E, and efsmax do not.
# Table 3 prints Book E No and Signal Processing No for both
# MPC5748G rows, Floating Point Scalar for the e200z4204n3, and
# Floating Point No for the e200z210n3. The page does not print
# efsmax. The checks stay as written.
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
#     MPC5748G revision 1.0, Core 2 e200z210n3, Book E No,
#     Signal Processing No, Floating Point No. Core e200z4204n3,
#     Book E No, Signal Processing No, Floating Point Scalar.
#
# Applicability:
#   Chip: MPC5748G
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
# The generic e200z4 model keeps the meaning the baseline of this tree gives it.
# Verifies: SRS203
# Verifies: SRS204
# Verifies: SRS207
# Verifies: SRS209
# Verifies: SRS211
# Verifies: SRS220
# Verifies: SRS221
# Verifies: IRS054
# Verifies: STD081
# Verifies: STD082
# Verifies: STD083
# Verifies: STD085
# Verifies: STD089
# Verifies: STD098
# Verifies: STD099
# Verifies: SRS223
# Verifies: STD101

# RUN: llc -mtriple=powerpc-unknown-eabi -mcpu=help < /dev/null 2>&1 \
# RUN:   | FileCheck %s --check-prefix=HELP
# HELP-DAG: e200z4204n3
# HELP-DAG: e200z210n3
# HELP-DAG: {{ e200z446n3 - Select the e200z446n3 processor}}

# A label is accepted. The object does not record the processor.
# The data sheet and the reference-manual cover name the
# device and its CPUs. Neither defines an object file or a
# processor record in one. The line stays as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Manufacturer not printed on the reference-manual cover:
#     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
#     Document: MPC5748G Reference Manual
#     Revision: Rev. 7.1
#     Date: 01/2019
#     Section: cover
#     Page: cover
#     PDF Page: 1
#     Supports MPC5747C, MPC5748C, MPC5746G, MPC5747G, and
#     MPC5748G. The cover does not define an object file.
#   NXP Semiconductors:
#     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
#     Document: MPC5748G Microcontroller Data Sheet
#     Revision: Rev. 6
#     Date: 11/2018
#     Section: Features
#     Page: not numbered on this page
#     PDF Page: 1
#     The features list names e200Z4 and e200Z2 CPUs. It does
#     not define an object file. Document Number MPC5748G.
#
# Applicability:
#   Chip: MPC5748G
#   Silicon: unavailable
#   Core: e200Z4 and e200Z2, as printed on the data sheet
#   Restrictions: The line stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The line was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj %s -o %t420.o
# RUN: llvm-readobj -S %t420.o | FileCheck %s --check-prefix=NOCPU
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj %s -o %t210.o
# RUN: llvm-readobj -S %t210.o | FileCheck %s --check-prefix=NOCPU
# NOCPU-NOT: .e200.cpu

# VLE integer instructions assemble and disassemble for both cores.
# Table 3 prints Book E No for both MPC5748G rows, and the
# page says most new MPC57xx devices support only the VLE
# instruction set. The checks stay as written.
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
#     Both MPC5748G rows print Book E No. Most of new MPC57xx
#     devices support only the VLE instruction set.
#
# Applicability:
#   Chip: MPC5748G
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
# RUN: llvm-objdump -d --mcpu=e200z4204n3 --no-show-raw-insn %t420.o | FileCheck %s --check-prefix=DIS
# RUN: llvm-objdump -d --mcpu=e200z210n3 --no-show-raw-insn %t210.o | FileCheck %s --check-prefix=DIS
# DIS: e_add16i 3, 3, 1
# DIS: se_blr

# Scalar embedded floating point assembles on the e200z4204n3 only.
# Table 3 prints Floating Point Scalar for the e200z4204n3 and
# Floating Point No for the e200z210n3. The checks stay as
# written.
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
#     MPC5748G e200z4204n3 Floating Point Scalar. MPC5748G
#     e200z210n3 Floating Point No.
#
# Applicability:
#   Chip: MPC5748G
#   Silicon: unavailable
#   Core: e200z4204n3 and e200z210n3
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
# RUN: echo 'efsadd 3, 3, 4' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -show-encoding | FileCheck %s --check-prefix=EFS
# EFS: efsadd 3, 3, 4
# RUN: echo 'efsadd 3, 3, 4' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.efs.o 2>&1 | FileCheck %s --check-prefix=NOOPT
# RUN: not test -f %t.efs.o

# SPE, non-VLE Book E, and an EFPU2 mnemonic from e200z4RM are rejected.
# Table 3 prints Signal Processing No and Book E No for both
# MPC5748G rows. The page does not print efsmax. The checks
# stay as written.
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
#     Both MPC5748G rows print Signal Processing No and Book E No.
#
# Applicability:
#   Chip: MPC5748G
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
# RUN: echo 'evaddw 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.ev.o 2>&1 | FileCheck %s --check-prefix=NOOPT
# RUN: not test -f %t.ev.o
# RUN: echo 'evaddw 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.ev210.o 2>&1 | FileCheck %s --check-prefix=NOOPT
# RUN: not test -f %t.ev210.o
# RUN: echo 'addi 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.wr.o 2>&1 | FileCheck %s --check-prefix=NOVLE
# RUN: not test -f %t.wr.o
# RUN: echo 'addi 3, 3, 1' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.wr210.o 2>&1 | FileCheck %s --check-prefix=NOVLE
# RUN: not test -f %t.wr210.o
# RUN: echo 'efsmax 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4204n3 -filetype=obj -o %t.max.o 2>&1 | FileCheck %s --check-prefix=NOOPT
# RUN: not test -f %t.max.o
# RUN: echo 'efsmax 3, 4, 5' | not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z210n3 -filetype=obj -o %t.max210.o 2>&1 | FileCheck %s --check-prefix=NOOPT
# RUN: not test -f %t.max210.o
# NOOPT: instruction use requires an option to be enabled
# NOVLE: instruction is not available in VLE code

# Family names are not processors. The tools exit before writing a file.
# The reference-manual cover lists the parts that manual
# supports. The data sheet names e200Z4 and e200Z2 CPUs.
# Neither page says a family name is not a processor.
# The line stays as written.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Manufacturer not printed on the reference-manual cover:
#     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
#     Document: MPC5748G Reference Manual
#     Revision: Rev. 7.1
#     Date: 01/2019
#     Section: cover
#     Page: cover
#     PDF Page: 1
#     Supports MPC5747C, MPC5748C, MPC5746G, MPC5747G, and
#     MPC5748G. Document Number MPC5748GRM.
#   NXP Semiconductors:
#     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
#     Document: MPC5748G Microcontroller Data Sheet
#     Revision: Rev. 6
#     Date: 11/2018
#     Section: Features
#     Page: not numbered on this page
#     PDF Page: 1
#     2 x 160 MHz Power Architecture e200Z4 Dual issue,
#     32-bit CPU. 1 x 80 MHz Power Architecture e200Z2
#     Single issue, 32-bit CPU. Document Number MPC5748G.
#
# Applicability:
#   Chip: MPC5748G
#   Silicon: unavailable
#   Core: e200Z4 and e200Z2, as printed on the data sheet
#   Restrictions: The line stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The line was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# The baseline e200z4 name is not in this list.
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z2 -o %t.z2.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z2.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z420 -o %t.z420.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z420.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200z210 -o %t.z210.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.z210.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200Z4 -o %t.Z4.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.Z4.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=e200Z2 -o %t.Z2.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.Z2.s
# RUN: not llc -mtriple=powerpc-unknown-eabi -mcpu=mpc5748g -o %t.dev.s %S/../../CodeGen/PowerPC/mpc5748g-empty.ll
# RUN: not test -f %t.dev.s
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=mpc5748g -filetype=obj %s -o %t.dev.o
# RUN: not test -f %t.dev.o
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z2 -filetype=obj %s -o %t.mc.o
# RUN: not test -f %t.mc.o
# RUN: not llvm-objdump -d --mcpu=e200Z4 %t420.o
# RUN: not llvm-objdump -d --mcpu=hsm %t420.o
# RUN: not llvm-objdump -d --mcpu=MPC5746G %t420.o

# The baseline e200z4 model still assembles its Book E return. It is not
# rewritten to an MPC5748G configuration.
# Table 3 lists the MPC5748G cores as e200z210n3 and
# e200z4204n3. It does not list e200z446n3. The check stays
# as written.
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
#     The MPC5748G rows are Core 2 e200z210n3 and Core
#     e200z4204n3.
#
# Applicability:
#   Chip: MPC5748G
#   Silicon: unavailable
#   Core: e200z210n3 and e200z4204n3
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
# RUN: echo 'blr' | llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z446n3 -filetype=obj -o %t.z4.o
# RUN: llvm-objdump -d --mcpu=e200z446n3 %t.z4.o | FileCheck %s --check-prefix=BASE
# BASE: blr

	.text
	.globl _start
_start:
	e_add16i 3, 3, 1
	se_blr
