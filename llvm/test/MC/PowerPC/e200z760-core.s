# Purpose: Check the e200z760 encodings the core manual publishes and the mnemonics it leaves out.
# Rationale: Table 3-2 publishes add, Table 5-17 publishes efsadd, and classic floating point, lwsync, efscfd, and evabsb are not implemented.
# Assumptions: e200z760n3 is the same processor. e200z759n3 still has the shared SPE encoding of evfsadd. Its manual marks efscfd optional and not implemented, so it rejects efscfd too.
# Constraints: evabsb has no published opcode, so the assembler rejects it instead of inventing one.
# Reference: e200_references/cores/e200z760n3.pdf, Table 3-2, section 3.5, Table 5-16, and Table 5-17
# Reference: Req: SRS277, plans/2026-12-10_e200z760n3-core.md
# RUN: split-file %s %t
# RUN: llvm-mc -triple powerpc-unknown-unknown -mcpu=e200z760 -show-encoding %t/ok.s | FileCheck %s --check-prefix=OK
# RUN: llvm-mc -triple powerpc-unknown-unknown -mcpu=e200z760n3 -show-encoding %t/ok.s | FileCheck %s --check-prefix=OK
# RUN: llvm-mc --disassemble -triple powerpc-unknown-unknown -mcpu=e200z760 %t/bytes.txt | FileCheck %s --check-prefix=DIS
# RUN: not llvm-mc -triple powerpc-unknown-unknown -mcpu=e200z760 %t/bad.s 2>&1 | FileCheck %s --check-prefix=BAD
# RUN: llvm-mc -triple powerpc-unknown-unknown -mcpu=e200z759n3 -show-encoding %t/other.s | FileCheck %s --check-prefix=Z759
# RUN: not llvm-mc -triple powerpc-unknown-unknown -mcpu=e200z759n3 %t/other-bad.s 2>&1 | FileCheck %s --check-prefix=Z759BAD

#--- ok.s
# Table 3-2: add is primary 011111, extended 01000 01010 0.
add 3, 4, 5
# OK: add 3, 4, 5 # encoding: [0x7c,0x64,0x2a,0x14]
# Table 5-17: efsadd is primary 4, extended opcode 704.
efsadd 3, 4, 5
# OK: efsadd 3, 4, 5 # encoding: [0x10,0x64,0x2a,0xc0]
# Table 5-16: evfscfui is extended opcode 656 on this core, not 650.
evfscfui 3, 5
# OK: evfscfui 3, 5 # encoding: [0x10,0x60,0x2a,0x90]

#--- bytes.txt
# DIS: add 3, 4, 5
0x7c 0x64 0x2a 0x14
# DIS: efsadd 3, 4, 5
0x10 0x64 0x2a 0xc0

#--- bad.s
fadd 3, 4, 5
# BAD: error:
lwsync
# BAD: error:
efscfd 3, 4
# BAD: error:
evabsb 3, 4
# BAD: error:
efdadd 3, 4, 5
# BAD: error:
zvaddih 3, 4, 1
# BAD: error:

#--- other.s
evfsadd 3, 4, 5
# Z759: evfsadd 3, 4, 5

#--- other-bad.s
efscfd 3, 4
# Z759BAD: error:
