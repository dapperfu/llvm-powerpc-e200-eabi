## Registers of the e200z4251n3 beyond Table 2-15 of the e200z4 RM (MPC5744P
## RM, Rev. 6, Figures 15-1 to 15-3, 15.9.7, 15.9.8), with the mt<spr>/mf<spr>
## mnemonics of VLEPIM A.8, and the thread management register instructions
## mftmr and mttmr (Power ISA 2.07B Book III-E 3.7.2; extended opcodes 366
## and 494) for TMCFG0, TMR 16. Read-only registers have no mt form.
## Figure 15-2 prints TMCFG0, TMR 16, and section 15.9.7
## says MPU0CFG is read-only, SPR 692. These pages do not
## print mftmr or mttmr. The checks stay as written.
##
## Requirements:
##   MISSING - Derived device-specific requirement requires formal
##   allocation.
##
## References:
##   NXP Semiconductors:
##     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
##     Document: MPC5744P Reference Manual
##     Revision: Rev. 6
##     Date: 06/2016
##     Section: Figures 15-1 to 15-3, 15.9.7, and 15.9.8
##     Page: 367, 368, 369, 420, and 421
##     PDF Page: 729, 730, 731, 782, and 783
##     Figure 15-2 prints TMCFG0, TMR 16. MPU0CFG is a
##     32-bit read-only register, SPR 692. MPU0CSR0 is SPR 1014.
##
## Applicability:
##   Chip: MPC5744P
##   Silicon: unavailable
##   Core: e200z4251n3
##   Restrictions: The checks stay as written.
##
## Errata:
##   UNAVAILABLE. No mask-set errata file was opened.
##
## Reference Assessment:
##   SINGLE_PARTIAL
##
## Verification:
##   The checks were not changed. This commit did not run a test.
##
## Functional Safety:
##   Objective: ASIL-D / SIL 4 tool qualification support.
##   Evidence: Device-to-core configuration traceability.
##   Review: AI-assisted reference check only. Independent human
##   review is outstanding.

# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -show-encoding \
# RUN:   %s | FileCheck %s
# RUN: llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 -filetype=obj \
# RUN:   %s | llvm-objdump -d --no-show-raw-insn --mcpu=e200z4251n3 - | \
# RUN:   FileCheck %s --check-prefix=DIS
# RUN: not llvm-mc -triple=powerpc-unknown-eabi -mcpu=e200z4251n3 \
# RUN:   --defsym ERR=1 %s 2>&1 | FileCheck %s --check-prefix=ERR

# CHECK: mftmr 3, 16     # encoding: [0x7c,0x70,0x02,0xdc]
# CHECK: mttmr 16, 3     # encoding: [0x7c,0x70,0x03,0xdc]
# DIS:      mftmr 3, 16
# DIS-NEXT: mttmr 16, 3
mftmr 3, 16
mttmr 16, 3

# CHECK: mfspr 3, 446    # encoding: [0x7c,0x7e,0x6a,0xa6]
mftir 3
# CHECK: mfspr 3, 517
mfnpidr 3
# CHECK: mtspr 517, 3
mtnpidr 3
# CHECK: mfspr 3, 592
mfdac3 3
# CHECK: mtspr 593, 3
mtdac4 3
# CHECK: mfspr 3, 596
mfdbcr7 3
# CHECK: mtspr 597, 3
mtdbcr8 3
# CHECK: mfspr 3, 600
mfddear 3
# CHECK: mfspr 3, 601
mfdvc1u 3
# CHECK: mtspr 602, 3
mtdvc2u 3
# CHECK: mfspr 3, 638
mfedbrac0 3
# CHECK: mfspr 3, 692    # encoding: [0x7c,0x74,0xaa,0xa6]
mfmpu0cfg 3
# CHECK: mfspr 3, 694
mfdmemcfg0 3
# CHECK: mfspr 3, 992
mfsir 3
# CHECK: mfspr 3, 1014
mfmpu0csr0 3
# CHECK: mtspr 1014, 3   # encoding: [0x7c,0x76,0xfb,0xa6]
mtmpu0csr0 3

.ifdef ERR
# ERR: :[[#@LINE+1]]:1: error: invalid instruction
mtmpu0cfg 3
# ERR: :[[#@LINE+1]]:1: error: invalid instruction
mtsir 3
.endif
# Records the e200 behavior covered by e200z4251n3-registers.
# [Req: SRS014]
