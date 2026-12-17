# VLE stwu reference sweep

Every PDF under `e200_references/` was extracted with `pdftotext -layout` and searched for `stwu`, `e_stwu`, `stwux`, `D8`, `back chain`, `VLEMI`, and primary opcode 37. Page numbers are 1-based indexes of that extract. 116 files, 0 unreadable.

No PDF defines a 16-bit immediate VLE store-with-update. No PDF says `stwux` with `rS = rA = r1` is invalid. The store-with-update form is invalid only when `rA = 0`. The load-with-update form is also invalid when `rA = rD`. `e_stwu` is the D8 form, displacement -128..127. `e_li` holds a signed 20-bit immediate, which covers every signed 16-bit Book E displacement. `stwux` (opcode 31, XO 183, encoding `7C00016E`) is a Book E instruction VLE keeps. The word at `r1` is the back chain and is updated by one store-with-update. The indexed expansion is the form these pages describe.

The e200z3 core manual and UM0434 print `e_stwu` in a column headed "VLE (16-bit opcodes)". The e200z6 errata and its addendum list the same mnemonic as "VLE (32-bit opcodes)" and list `stwu`/`stwux` as Book E. That column is not a 16-bit encoding, and it is not a reason to stop.

Errata read for this behavior: e200z6RMAD and e200z6RMAD1. Neither changes the D8 width or the `stwux` invalid form. Errata result: NONE_IDENTIFIED.

| PDF | Class | What it says |
| --- | --- | --- |
| `e200_references/abi/Power Architecture 32-bit Application Binary Interface Supplement 1.0 Embedded.pdf` | defines | The word at r1 is the back chain. The stack pointer is updated atomically with one store-with-update (PDF p.34, p.64, example stwu 1,-32(1)). This is the ABI rule, not the VLE encoding. |
| `e200_references/abi/PowerPC Embedded Application Binary Interface 32-Bit Implementation [PPCEABI].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/abi/PowerPC e500 Application Binary Interface User's Guide [E500ABIUG].pdf` | defines | Names stwu, stwux, and the back chain. It does not define a 16-bit VLE stwu. |
| `e200_references/boards/DEVKIT-MPC5744P Schematic Rev E1 [SCH-29333].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/boards/DEVKIT-MPC5748G Quick Start Guide.pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/boards/DEVKIT-MPC5748G Schematic Rev B [SCH-29030].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/boards/DEVKIT-MPC5748G Schematic Rev D [SCH-29030].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/A Guide to Transitioning from the MPC556x to the MPC5644A [AN4113].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5534 Microcontroller Reference Manual [MPC5534RM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5553 Microcontroller Data Sheet [MPC5553].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5553 and MPC5554 Microcontroller Reference Manual [MPC5553_MPC5554_RM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5554 Microcontroller Data Sheet [MPC5554].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5565 Microcontroller Data Sheet [MPC5565].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5565 Microcontroller Reference Manual [MPC5565RM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5566 Microcontroller Data Sheet [MPC5566].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5566 Microcontroller Reference Manual [MPC5566RM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5566 Rev 0 Chip Errata [MPC5566_REV0].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5566 to MPC5674F Migration Guide [AN3903].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5604P Microcontroller Data Sheet [MPC5604P].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5604P Microcontroller Reference Manual [MPC560XPRM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5607B Microcontroller Data Sheet [MPC5607B].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5607B Microcontroller Reference Manual [MPC5607BRM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5644A Microcontroller Data Sheet [MPC5644A].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5644A Microcontroller Reference Manual [MPC5644ARM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5674F ECC Initialization and Application Information [AN4513].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5674F Microcontroller Data Sheet [MPC5674F].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 6 [MPC5674FRM].pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5674F Microcontroller Reference Manual Rev 7 [MPC5674FRM].pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5674F Software Initialization and Optimization [AN4097].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5674F to MPC5676R Migration Guide [AN4175].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5676R Microcontroller Reference Manual [MPC5676RRM].pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC567xF and MPC5676R Hardware Requirements and Example Circuits [AN3971].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5743R Single-Core Initialization [AN5234].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5744P Reference Manual [MPC5744PRM].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/MPC5746C Microcontroller Data Sheet [MPC5746C].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5746C Reference Manual [MPC5746CRM].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/MPC5746RRM.pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5748G Reference Manual [MPC5748GRM].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/MPC574xG and MPC574xC Clock Calculator Guide [AN5392].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5777C Mask Set Errata 2N45H [MPC5777C_2N45H].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5777C Mask Set Errata 3N45H [MPC5777C_3N45H].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5777C Microcontroller Data Sheet [MPC5777C].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/MPC5777C Reference Manual [MPC5777CRM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5777M Microcontroller Data Sheet [MPC5777M].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/MPC5777M Reference Manual Rev 4.2 [MPC5777MRM].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/MPC5777M Reference Manual Rev 4.3 [MPC5777MRM].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/S32R274RM.pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/S32R372RM.pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Data Sheet [SPC560B50].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC560B40x SPC560B50x SPC560C40x SPC560C50x Reference Manual [RM0017].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC560B54x SPC560B60x and SPC560B64x Reference Manual [RM0037].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC560D30 and SPC560D40 Reference Manual [RM0045].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC560P34 and SPC560P40 Reference Manual [RM0046].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC560P44Lx and SPC560P50Lx Reference Manual [RM0022].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC563Mxx Reference Manual [RM0015].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564A70B4 and SPC564A70L7 Data Sheet [SPC564A70].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564A70B4 and SPC564A70L7 Reference Manual [RM0068].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564A74xx and SPC564A80xx Data Sheet [SPC564A80].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564A74xx and SPC564A80xx Reference Manual [RM0029].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564Bxx and SPC56ECxx Data Sheet [SPC564B].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC564Bxx and SPC56ECxx Reference Manual [RM0070].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC56AP60x SPC56AP54x SPC560P60x SPC560P54x Data Sheet [SPC56AP54L3].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/SPC56EL60 Reference Manual [RM0032].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC56EL60x SPC56EL54x SPC564L60x SPC564L54x Data Sheet [SPC56EL60].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC56xP60x and SPC56xP54x Reference Manual [RM0083].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/chips/SPC570Sx Reference Manual [RM0349].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC572Lx Reference Manual [RM0400].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC574Kx Reference Manual [RM0408].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC574Sx Reference Manual [RM0387].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58 2B Line Reference Manual [RM0403].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58 4B Line Reference Manual [RM0449].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58 C Line Reference Manual [RM0407].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58 E and G Line Reference Manual [RM0391].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58 H Line Reference Manual [RM0452].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/chips/SPC58xNx Reference Manual [RM0421].pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/chips/rm0349-spc570sx-32bit-power-architecture-microcontroller-for-automotive-asild-applications-stmicroelectronics.pdf` | defers | Names e_stwu and/or stwux in a cycle-count or instruction-list table. The encoding is in VLEPEM and EREF. No 16-bit VLE store-with-update. |
| `e200_references/cores/Addendum to the e200z6 PowerPC Core Reference Manual [e200z6RMAD1].pdf` | defines | Addendum lists e_stwu as VLE (32-bit opcodes) and stwu/stwux as Book E (PDF p.17, p.21). No functional change to the D8 width or to stwux rS=rA. |
| `e200_references/cores/E200Z0.pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/cores/Errata to the e200z6 PowerPC Core Reference Manual [e200z6RMAD].pdf` | defines | Errata lists e_stwu under VLE (32-bit opcodes) (PDF p.16) and stwux as Book E (PDF p.21). It does not forbid stwux r1, r1, rB and it does not add a 16-bit VLE stwu. |
| `e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/cores/Using the Performance Monitor Unit on the e200z760n3 Power Architecture Core [AN4341].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/cores/e200z1 Power Architecture Core Reference Manual [e200z1RM].pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf` | defines | Lists Book E stwu and stwux, and lists e_stwu. PDF p.181 (e200z3coreRM) / PDF p.153 (UM0434) places the whole e_* block, including e_stwu, under a column titled VLE (16-bit opcodes). That column is the instruction source, not a 16-bit encoding: the same mnemonics are relabeled VLE (32-bit opcodes) by e200z6RMAD. D8 width is not defined here. |
| `e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf` | defines | Lists Book E stwu and stwux, and lists e_stwu. PDF p.181 (e200z3coreRM) / PDF p.153 (UM0434) places the whole e_* block, including e_stwu, under a column titled VLE (16-bit opcodes). That column is the instruction source, not a 16-bit encoding: the same mnemonics are relabeled VLE (32-bit opcodes) by e200z6RMAD. D8 width is not defined here. |
| `e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/cores/e200z760n3.pdf` | defines | Lists Book E stwu (D-form) and stwux (X-form) as standard instructions. It does not define a VLE immediate wider than D8. |
| `e200_references/instructions/AN4802.pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/Additional SPE Instructions for Devices that Support VLE [EB689].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf` | defines | stwux update form is invalid only if RA=0 (PDF p.365). No VLE D8 encoding in this book. |
| `e200_references/instructions/Creating VLE Applications for the MPC5500 Family [EB687].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf` | defines | stwux rS,rA,rB stores (rS) and writes EA into rA; invalid form is rA=0 (PDF p.614). ESR[VLEMI] is bit 58 (PDF p.120). |
| `e200_references/instructions/Enhanced SPE and Embedded Floating-Point Version 2 APU Programming Interface Manual [SPE2PIM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/instructions/LSPAPURM.pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/instructions/New VLE Instructions for Improving Interrupt Handler Efficiency [EB696].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/instructions/Power ISA Version 2.07 B.pdf` | defines | stwu is D-form opcode 37 and stwux is X-form XO 183; both invalid only if RA=0 (PDF p.87). e_stwu is D8-form, invalid only if RA=0 (PDF p.1322). IVOR6 program interrupt posts PIL and VLEMI (PDF p.1193). |
| `e200_references/instructions/PowerPC Microprocessor Family Programming Environments Manual for 64 and 32-Bit Microprocessors Version 2.0.pdf` | defines | PEM defines stwu and stwux (opcode 37). It does not define e_stwu. |
| `e200_references/instructions/PowerPC Operating Environment Architecture Book III Version 2.01.pdf` | defines | Book III names stwu and stwux. It does not define a VLE displacement. |
| `e200_references/instructions/PowerPC User Instruction Set Architecture Book I Version 2.01.pdf` | defines | Book I defines stwu (opcode 37) and stwux (XO 183). It does not define a VLE form. |
| `e200_references/instructions/PowerPC Virtual Environment Architecture Book II Version 2.01.pdf` | silent | Does not mention stwu, e_stwu, or stwux. rA=0 hits are other instructions. |
| `e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf` | defines | Same Book E / VLE text as RM0004: e_stwu D8, invalid if rA=0 (PDF p.652, p.775); stwux is the indexed update. The ST PDF is the same manual. |
| `e200_references/instructions/Signal Processing Engine APU Programming Interface Manual [PM0045].pdf` | silent | Does not mention stwu, e_stwu, or stwux. D8 or rA=0 hits are other text. |
| `e200_references/instructions/Signal Processing Engine Programming Environments Manual [SPEPEM].pdf` | silent | VLEMI hits only. Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [VLEPIM].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf` | defines | e_stwu is D8 (PDF p.37, p.102, p.118, p.159); e_li is LI20 (PDF p.37, p.74); stwux is Book E shared X-form 7C00016E (PDF p.36, p.136). Load-with-update is invalid if rA=0 or rA=rD (PDF p.76). Store-with-update is invalid if rA=0, not if rS=rA. ESR[VLEMI] (PDF p.23). |
| `e200_references/instructions/rm0004-programmers-reference-manual-for-book-e-processors-stmicroelectronics.pdf` | defines | Same Book E / VLE text as RM0004: e_stwu D8, invalid if rA=0 (PDF p.652, p.775); stwux is the indexed update. The ST PDF is the same manual. |
| `e200_references/peripherals/Generic Timer Module Specification Revision 1.5.5.1 [RM0361].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/peripherals/MPC5500 and MPC5600 Nexus Support Overview [AN4088].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/peripherals/The Clock Monitor Unit (CMU) [AN12080].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |
| `e200_references/peripherals/eTPU2 Time Base Running at Full Speed [AN4756].pdf` | silent | Does not mention stwu, e_stwu, or stwux. |

Counts: 21 define the instruction or the back-chain rule, 19 defer the encoding, 76 are silent, 0 unreadable.
