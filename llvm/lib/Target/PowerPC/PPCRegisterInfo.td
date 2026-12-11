//===-- PPCRegisterInfo.td - The PowerPC Register File -----*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// HwModes
//===----------------------------------------------------------------------===//

// Names the 32-bit hardware mode used by later register definitions in this file. File: none. No architecture PDF defines this object.
// The name is the TableGen default mode. It does not describe a processor File: none. No architecture PDF defines this object.
// register or an e200 core. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. Book E and the PowerPC architecture books do not define TableGen File: none. No architecture PDF defines this object.
//     hardware modes. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define TableGen hardware modes. File: none. No architecture PDF defines this object.
//     SSS 2.1 has not admitted Book E 1.0, PowerPC Books I-III 2.01, or RM0004. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM PowerPC TableGen. Not an e200 core, a silicon revision, or a Book E File: none. No architecture PDF defines this object.
//   register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   No test names PPC32. Verification gap. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
defvar PPC32 = DefaultMode;
// PPC64 is the 64-bit hardware mode. It is a TableGen mode, not a processor register and not an e200 core. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM PowerPC TableGen. A 32-bit e200 core does not select this mode. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A File: none. No architecture PDF defines this object.
def PPC64 : HwMode<[IsPPC64]>;

include "PPCOperands.td"
include "PPCRegisterClasses.td"

let Namespace = "PPC" in {
  // sub_lt is the first one-bit lane of a condition-register field. The manuals call that bit LT. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register. The lane is a compiler subregister, and its position matches LT. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  def sub_lt : SubRegIndex<1>;
  // sub_gt is the second one-bit lane of a condition-register field. The manuals call that bit GT. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register. The lane is a compiler subregister, and its position matches GT. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  def sub_gt : SubRegIndex<1, 1>;
  // sub_eq is the third one-bit lane of a condition-register field. The manuals call that bit EQ. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register. The lane is a compiler subregister, and its position matches EQ. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  def sub_eq : SubRegIndex<1, 2>;
  // sub_un is the fourth one-bit lane of a condition-register field. The manuals call that bit summary overflow (SO). The compiler name is UN. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register. The bit position matches SO. The name UN is the compiler's name for that lane. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  def sub_un : SubRegIndex<1, 3>;
  // sub_32 is the compiler lane for the low 32 bits of a wider register. A 32-bit Book E implementation uses 32-bit GPRs. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   N/A - The lane object is a compiler subregister. The cited pages describe GPR width. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     PDF p. 70, printed p. 3-14, section 3.3.1. A 32-bit implementation defines 32-bit GPRs. Category SPE widens them to 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     PDF p. 48, printed p. 48. In a 32-bit implementation, only bits 32 through 63 of a 64-bit Book E register are required, except for the 64-bit floating-point registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Compiler subregister used when a 64-bit register is also viewed as 32 bits. Not a named architectural register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   IMPLEMENTATION_DERIVED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Defines the sub 32 definition used by the e200 PowerPC target.
  def sub_32 : SubRegIndex<32>;
  // sub_32_hi_phony is a compiler lane for the high 32 bits. The SPE manuals describe a real high half. This lane is marked phony so the compiler can cover a 64-bit register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   N/A - The phony lane is a compiler device. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE treats a 64-bit GPR as two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     PDF p. 57, printed p. 57, Figure 4. SPE uses both halves of the 64-bit GPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   Compiler coverage lane for the SPE high half. The high half in the manuals is a real part of the GPR, not a separate register name. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   IMPLEMENTATION_DERIVED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
  // Defines the sub 32 hi phony definition used by the e200 PowerPC target.
  def sub_32_hi_phony : SubRegIndex<32,32>;
  // sub_64 is a 64-bit lane inside a wider compiler register. It is used to split a 128-bit vector register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler subregister for Altivec and VSX views. This pass did not read an AltiVec manual page for this lane. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_64 : SubRegIndex<64>;
  // sub_64_hi_phony is the high 64-bit lane of a 128-bit compiler register. The name says the lane is phony. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler coverage lane. This pass did not read an AltiVec manual page for this lane. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_64_hi_phony : SubRegIndex<64,64>;
  // sub_vsx0 is the first 128-bit lane of a VSX pair in the compiler. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   VSX register pairing in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_vsx0 : SubRegIndex<128>;
  // sub_vsx1 is the second 128-bit lane of a VSX pair in the compiler. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   VSX register pairing in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_vsx1 : SubRegIndex<128, 128>;
  // sub_gp8_x0 is the first 64-bit lane of a paired general-purpose register in the compiler. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler pair of 64-bit GPRs. The manuals do not define an even-odd GPR pair as one register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_gp8_x0 : SubRegIndex<64>;
  // sub_gp8_x1 is the second 64-bit lane of a paired general-purpose register in the compiler. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler pair of 64-bit GPRs. The manuals do not define an even-odd GPR pair as one register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_gp8_x1 : SubRegIndex<64, 64>;
  // sub_fp0 is the first floating-point register in a compiler pair. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler floating-point pair. Not an e200 SPE register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  def sub_fp0 : SubRegIndex<64>;
  // sub_fp1 is the second floating-point register in a compiler pair. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler floating-point pair. Not an e200 SPE register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def sub_fp1 : SubRegIndex<64, 64>;
}

// PPCReg is the common TableGen base for PowerPC registers. It sets the register namespace to PPC. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM TableGen base class. It does not name an architectural register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class PPCReg<string n> : Register<n> {
  let Namespace = "PPC";
}

// We identify all our registers with a 5-bit ID, for consistency's sake.

// GPR - One of the 32 32-bit general-purpose registers
// GPR is the class for one 32-bit general-purpose register. The encoding field is 5 bits, which can name GPR0 through GPR31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   SRS012: The software SHALL define the 32 general-purpose registers of the core as 32-bit registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. Freescale wrote this manual. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     PDF p. 70, printed p. 3-14, section 3.3.1. There are 32 GPRs. A field that names one is 5 bits wide. A 32-bit implementation uses 32-bit GPRs. Category SPE widens each GPR to 64 bits and treats that value as two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     Book E: Enhanced PowerPC Architecture, Version 1.0, 7 May 2002. IBM wrote this book. It is not an NXP or Freescale book. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows GPR 0 through GPR 31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     RM0004, DocID13694 Rev 2, May 2015. The PDF information author is STMICROELECTRONICS. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     PDF p. 56, printed p. 56, section 3.3.1. The implementation provides GPR0 through GPR31. Instruction formats use 5-bit fields. SPE and some floating-point units widen the GPRs to 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   32-bit Book E general-purpose registers. Category SPE widens the same registers. This class is the 32-bit view. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS012]

class GPR<bits<5> num, string n> : PPCReg<n> {
  let HWEncoding{4-0} = num;
}

// GP8 - One of the 32 64-bit general-purpose registers
// GP8 is the compiler's 64-bit view of a general-purpose register. It uses the same 5-bit number as the 32-bit register inside it. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   N/A - This class is the 64-bit compiler view. SRS012 requires 32-bit registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 70, printed p. 3-14, section 3.3.1. GPRs are 32 bits in a 32-bit implementation, and 64 bits for a 64-bit implementation or for category SPE. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 48, printed p. 48. A 32-bit Book E implementation is not required to implement the high half of a GPR, except where an APU uses that half. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   64-bit PowerPC general-purpose registers, and the SPE 64-bit view is a different class. A 32-bit e200 core uses the GPR class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
class GP8<GPR SubReg, string n> : PPCReg<n> {
  let HWEncoding = SubReg.HWEncoding;
  let SubRegs = [SubReg];
  let SubRegIndices = [sub_32];
}

// SPE is the compiler class for one 64-bit signal-processing register. It has the same 5-bit number as a GPR and is split into a low half and a high half. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   N/A - SRS012 requires the 32-bit GPR view. This class is the 64-bit SPE view of those registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE widens each GPR to 64 bits and treats the value as two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     PDF p. 56, printed p. 56, section 3.3.1. SPE uses 64-bit GPRs made of two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     PDF p. 57, printed p. 57, Figure 4. The figure shows both halves. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   e200 cores that implement SPE. The high-half subregister is a compiler split of the upper word. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
class SPE<string n, bits<5> Enc, list<Register> subregs = []> : PPCReg<n> {
  let HWEncoding{4-0} = Enc;
  let SubRegs = subregs;
  let SubRegIndices = [sub_32, sub_32_hi_phony];
  let CoveredBySubRegs = 1;
}
// SPR - One of the 32-bit special-purpose registers
// SPR is the class for a special-purpose register. The encoding field is 10 bits. The EREF says there are 1024 SPRs. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   N/A - This class is the encoding shape. Each named SPR is documented on its own definition. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     PDF p. 48, printed p. 1-13. The register table says SPR, 1024 registers, 32 or 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     The count 1024 is on that page. The mfspr and mtspr names are on the ST page cited below. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     PDF p. 46, printed p. 46, section 3.1. SPRs are read and written with mfspr and mtspr. This cited page does not state the count 1024. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   Book E special-purpose registers. The 1024 count is cited from the EREF only. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46
class SPR<bits<10> num, string n> : PPCReg<n> {
  let HWEncoding{9-0} = num;
}

// FPR - One of the 32 64-bit floating-point registers
// FPR is the class for one classic floating-point register. Book E draws 32 of them. Both manufacturer manuals say the embedded floating-point units use GPRs instead. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Requirements: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   N/A - Embedded e200 floating point does not use this class. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// References: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NXP/Freescale: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     Book E version 1.0, 7 May 2002. IBM wrote this book. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows FPR 0 through FPR 31. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE and the embedded scalar floating-point instructions use GPRs, not a separate FPR file. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   STMicroelectronics: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 47, printed p. 47, section 3.2. Book E defines 32 floating-point registers. The embedded floating-point APUs do not implement FPRs. They use GPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Applicability: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Classic Book E floating-point register file. Not the e200 embedded floating-point path, which uses GPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Errata: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NOT_ASSESSED File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Reference Assessment: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   DUAL_PARTIAL File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Verification: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Functional Safety: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Review: Independent review not performed. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
class FPR<bits<5> num, string n> : PPCReg<n> {
  let HWEncoding{4-0} = num;
}

// FPPair - A pair of 64-bit floating-point registers.
// FPPair is a compiler pair of two floating-point registers. The index has to be even. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler pair. The nearby comment says the LLVM type used here is not a decimal floating-point type. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class FPPair<string n, bits<5> EvenIndex> : PPCReg<n> {
  assert !eq(EvenIndex{0}, 0), "Index should be even.";
  let HWEncoding{4-0} = EvenIndex;
  let SubRegs = [!cast<FPR>("F"#EvenIndex), !cast<FPR>("F"#!add(EvenIndex, 1))];
  let DwarfNumbers = [-1, -1];
  let SubRegIndices = [sub_fp0, sub_fp1];
}

// VF - One of the 32 64-bit floating-point subregisters of the vector
// registers (used by VSX).
// VF is a 64-bit lane of a vector register in the compiler. The encoding sets an extra bit so it can be told apart from a full vector register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler view of an Altivec register. This pass did not read an AltiVec manual page for this lane. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class VF<bits<5> num, string n> : PPCReg<n> {
  let HWEncoding{4-0} = num;
  let HWEncoding{5} = 1;
}

// VR - One of the 32 128-bit vector registers
// VR is the compiler class for a 128-bit vector register. The EREF points that register category at the AltiVec manual. This pass did not read the AltiVec manual. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   N/A - This is not an e200 Book E GPR or CR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     PDF p. 48, printed p. 1-13. The register table tells the reader to see the AltiVec PEM for the vector registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     N/A. The RM0004 pages read for the general register model do not describe an AltiVec vector file. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     No ST PDF path is cited for this class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Altivec vector registers in the PowerPC backend. Not the e200 general-purpose register file. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   SINGLE_NXP File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
class VR<VF SubReg, VF SubRegH, string n> : PPCReg<n> {
  let HWEncoding{4-0} = SubReg.HWEncoding{4-0};
  let HWEncoding{5} = 0;
  let SubRegs = [SubReg, SubRegH];
  let SubRegIndices = [sub_64, sub_64_hi_phony];
}

// VSRL - One of the 32 128-bit VSX registers that overlap with the scalar
// floating-point registers.
// VSRL is the compiler view of a VSX register that overlaps a floating-point register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class VSRL<FPR SubReg, FPR SubRegH, string n> : PPCReg<n> {
  let HWEncoding = SubReg.HWEncoding;
  let SubRegs = [SubReg, SubRegH];
  let SubRegIndices = [sub_64, sub_64_hi_phony];
}

// VSXReg - One of the VSX registers in the range vs32-vs63 with numbering
// and encoding to match.
// VSXReg is the compiler name for VSX registers vs32 through vs63. The encoding is 6 bits. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class VSXReg<bits<6> num, string n> : PPCReg<n> {
  let HWEncoding{5-0} = num;
}

// CR - One of the 8 4-bit condition registers
// CR is one 4-bit condition-register field. The field number is 3 bits, which covers CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Book E condition register. Each field is four bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

class CR<bits<3> num, string n, list<Register> subregs> : PPCReg<n> {
  let HWEncoding{2-0} = num;
  let SubRegs = subregs;
}

// CRBIT - One of the 32 1-bit condition register fields
// CRBIT is one bit of the condition register. The encoding is 5 bits, which covers 32 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Book E condition register. Eight fields of four bits are 32 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

class CRBIT<bits<5> num> : PPCReg<!cast<string>(num)> {
  let HWEncoding{4-0} = num;
}

// VSR Pairs - One of the 32 paired even-odd consecutive VSRs.
// VSRPair is a compiler pair of two VSX registers. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class VSRPair<bits<5> num, string n, list<Register> subregs> : PPCReg<n> {
  let HWEncoding{4-0} = num;
  let SubRegs = subregs;
}

// GP8Pair - Consecutive even-odd paired GP8.
// GP8Pair is a compiler pair of two 64-bit general-purpose registers. The index has to be even. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler pair. The manuals do not define an even-odd GPR pair as one architectural register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
class GP8Pair<string n, bits<5> EvenIndex> : PPCReg<n> {
  assert !eq(EvenIndex{0}, 0), "Index should be even.";
  let HWEncoding{4-0} = EvenIndex;
  let SubRegs = [!cast<GP8>("X"#EvenIndex), !cast<GP8>("X"#!add(EvenIndex, 1))];
  let DwarfNumbers = [-1, -1];
  let SubRegIndices = [sub_gp8_x0, sub_gp8_x1];
}

// General-purpose registers
foreach Index = 0-31 in {
  // This definition builds r0 through r31. Each one is a 32-bit general-purpose register with a 5-bit number. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   SRS012: The software SHALL define the 32 general-purpose registers of the core as 32-bit registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. Freescale wrote this manual. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     PDF p. 70, printed p. 3-14, section 3.3.1. There are 32 GPRs. A field that names one is 5 bits wide. A 32-bit implementation uses 32-bit GPRs. Category SPE widens each GPR to 64 bits and treats that value as two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     Book E: Enhanced PowerPC Architecture, Version 1.0, 7 May 2002. IBM wrote this book. It is not an NXP or Freescale book. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     PDF p. 28, printed p. 14, Figure 1-1. The figure shows GPR 0 through GPR 31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     RM0004, DocID13694 Rev 2, May 2015. The PDF information author is STMICROELECTRONICS. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     PDF p. 56, printed p. 56, section 3.3.1. The implementation provides GPR0 through GPR31. Instruction formats use 5-bit fields. SPE and some floating-point units widen the GPRs to 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   32-bit Book E general-purpose registers on every core that implements that register file. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS012]

  def R#Index : GPR<Index, "r"#Index>, DwarfRegNum<[-2, Index, Index]>;
}

let isArtificial = 1 in {
  foreach Index = 0-31 in {
    // H0 through H31 are artificial high halves of the 64-bit SPE registers. The compiler marks them artificial so they are not allocated by themselves. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   N/A - These names are compiler halves, not architectural register names. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE uses two 32-bit elements in one 64-bit GPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     PDF p. 57, printed p. 57, Figure 4. SPE uses the upper and lower words of the GPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   High half of an SPE GPR. The architectural upper word is real. This definition is only the compiler's separate name for it. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   IMPLEMENTATION_DERIVED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 57
    def H#Index : GPR<-1,"">;
  }
}

// 64-bit General-purpose registers
foreach Index = 0-31 in {
  // X0 through X31 are the 64-bit compiler names for r0 through r31. They use the same 5-bit numbers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   N/A - SRS012 requires the 32-bit registers. These are the 64-bit names. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     PDF p. 70, printed p. 3-14, section 3.3.1. GPRs are 64 bits in a 64-bit implementation and when category SPE is implemented. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     PDF p. 48, printed p. 48. A 32-bit implementation keeps bits 32 through 63 of a GPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   64-bit PowerPC general-purpose registers. A 32-bit e200 core uses r0 through r31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
  def X#Index : GP8<!cast<GPR>("R"#Index), "r"#Index>,
                    DwarfRegNum<[Index, -2, -2]>;
}

// SPE registers
foreach Index = 0-31 in {
  // S0 through S31 are the 64-bit SPE names for r0 through r31. Each one covers a low GPR and an artificial high half. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   N/A - This is the SPE view of the general-purpose registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE widens each GPR to 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     PDF p. 56, printed p. 56, section 3.3.1. SPE uses 64-bit GPRs. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     PDF p. 57, printed p. 57, Figure 4. Both halves are used. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   SPE-capable e200 cores. The high half is a compiler subregister of the architectural upper word. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 57
  def S#Index : SPE<"r"#Index, Index, [!cast<GPR>("R"#Index), !cast<GPR>("H"#Index)]>,
                    DwarfRegNum<[!add(Index, 1200), !add(Index, 1200),
                                 !add(Index, 1200)]>;

}

// Floating-point registers
foreach Index = 0-31 in {
  // F0 through F31 are the classic floating-point registers. Embedded floating-point units on these cores use GPRs instead. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Requirements: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   N/A - e200 embedded floating point does not use this register file. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // References: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   NXP/Freescale: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     Book E version 1.0, 7 May 2002. IBM wrote this book. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     PDF p. 28, printed p. 14, Figure 1-1. The figure shows FPR 0 through FPR 31. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     PDF p. 70, printed p. 3-14, section 3.3.1. Embedded floating-point instructions in category SPE use GPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   STMicroelectronics: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     PDF p. 47, printed p. 47, section 3.2. The embedded floating-point APUs do not implement FPRs. They use GPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Applicability: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   Classic Book E floating-point registers. Not the e200 embedded floating-point path. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Errata: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   NOT_ASSESSED File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Reference Assessment: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   DUAL_PARTIAL File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Verification: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  // Functional Safety: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  //   Review: Independent review not performed. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
  def F#Index : FPR<Index, "f"#Index>,
                DwarfRegNum<[!add(Index, 32), !add(Index, 32),
                               !add(Index, 32)]>;
}

// The FH and VFH registers have been marked as Artifical because there are no
// instructions on PowerPC that use those register classes. They only exist
// in order to ensure that the super registers (V and VSL) are covered by their
// subregisters and have correct subregister lane masks.
let isArtificial = 1 in {
  foreach Index = 0-31 in {
    // FH0 through FH31 are artificial high halves of vector registers that overlap the floating-point registers. The comment above them says no PowerPC instruction uses these names. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Requirements: File: none. No architecture PDF defines this object.
    //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // References: File: none. No architecture PDF defines this object.
    //   NXP/Freescale: File: none. No architecture PDF defines this object.
    //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //   STMicroelectronics: File: none. No architecture PDF defines this object.
    //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Applicability: File: none. No architecture PDF defines this object.
    //   Compiler coverage registers for VSX. Not architectural names. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Errata: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Reference Assessment: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Verification: File: none. No architecture PDF defines this object.
    //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Functional Safety: File: none. No architecture PDF defines this object.
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
    //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
    // FH0 through FH31 are artificial high halves of vector registers that overlap the floating-point registers. The comment above them says no PowerPC instruction uses these names. File: none. No architecture PDF defines this object.
    def FH#Index : FPR<-1, "">;
    // VFH0 through VFH31 are artificial high halves of the Altivec registers. The comment above them says no PowerPC instruction uses these names. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Requirements: File: none. No architecture PDF defines this object.
    //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // References: File: none. No architecture PDF defines this object.
    //   NXP/Freescale: File: none. No architecture PDF defines this object.
    //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //   STMicroelectronics: File: none. No architecture PDF defines this object.
    //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Applicability: File: none. No architecture PDF defines this object.
    //   Compiler coverage registers. Not architectural names. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Errata: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Reference Assessment: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Verification: File: none. No architecture PDF defines this object.
    //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Functional Safety: File: none. No architecture PDF defines this object.
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
    //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
    def VFH#Index : VF<-1, "">;
  }
}

let CopyCost = -1 in {
  // VFHRC is the register class that holds the artificial VFH registers. The class is not allocatable. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler coverage class. Not an architectural register class. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  // VFHRC is the register class that holds the artificial VFH registers. The class is not allocatable. File: none. No architecture PDF defines this object.
  def VFHRC : PPCNonAllocatableRegisterClass<[f64], 64, (sequence "VFH%u", 0, 31)>;
  // FHRC is the register class that holds the artificial FH registers. The class is not allocatable. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler coverage class. Not an architectural register class. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def FHRC : PPCNonAllocatableRegisterClass<[f64], 64, (sequence "FH%u", 0, 31)>;
}

// Floating-point pair registers
foreach Index = { 0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30 } in {
  // Fpair0 through Fpair30 are even-odd pairs of floating-point registers in the compiler. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler pairs. Not an e200 SPE register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def Fpair#Index : FPPair<"fp"#Index, Index>;
}

// 64-bit Floating-point subregisters of Altivec registers
// Note: the register names are v0-v31 or vs32-vs63 depending on the use.
//       Custom C++ code is used to produce the correct name and encoding.
foreach Index = 0-31 in {
  // VF0 through VF31 are 64-bit subregisters of the vector registers. The comment above them says custom C++ prints the name. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler Altivec or VSX lane. This pass did not read an AltiVec manual page for this name. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def VF#Index : VF<Index, "v" #Index>,
                 DwarfRegNum<[!add(Index, 77), !add(Index, 77),
                               !add(Index, 1124)]>;
}

let CoveredBySubRegs = 1 in {
  // Vector registers
  foreach Index = 0-31 in {
    // V0 through V31 are the 128-bit vector registers in the compiler. The EREF points that category at the AltiVec manual, which this pass did not read. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   N/A - These are not e200 general-purpose registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     PDF p. 48, printed p. 1-13. The register table tells the reader to see the AltiVec PEM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     N/A. The RM0004 register-model pages read for this pass do not describe these vector registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     No ST PDF path is cited. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   Altivec vector registers in the PowerPC backend. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   SINGLE_NXP File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
    // Defines the VF instruction.
    def V#Index : VR<!cast<VF>("VF"#Index), !cast<VF>("VFH"#Index), "v"#Index>,
                  DwarfRegNum<[!add(Index, 77), !add(Index, 77),
                               !add(Index, 1124)]>;
  }
  // VSX registers
  foreach Index = 0-31 in {
    // VSL0 through VSL31 are VSX registers that overlap the floating-point registers in the compiler. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Requirements: File: none. No architecture PDF defines this object.
    //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // References: File: none. No architecture PDF defines this object.
    //   NXP/Freescale: File: none. No architecture PDF defines this object.
    //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //   STMicroelectronics: File: none. No architecture PDF defines this object.
    //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Applicability: File: none. No architecture PDF defines this object.
    //   VSX in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Errata: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Reference Assessment: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Verification: File: none. No architecture PDF defines this object.
    //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Functional Safety: File: none. No architecture PDF defines this object.
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
    //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
    def VSL#Index : VSRL<!cast<FPR>("F"#Index), !cast<FPR>("FH"#Index), "vs"#Index>,
                    DwarfRegAlias<!cast<FPR>("F"#Index)>;
  }
}

// Dummy VSX registers, this defines string: "vs32"-"vs63", and is only used for
// asm printing.
foreach Index = 32-63 in {
  // VSX32 through VSX63 are dummy names used so the assembler printer can spell vs32 through vs63. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Assembler spelling for VSX. Not an e200 Book E register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def VSX#Index : VSXReg<Index, "vs"#Index>;
}

let SubRegIndices = [sub_vsx0, sub_vsx1] in {
  // VSR pairs 0 - 15 (corresponding to VSRs 0 - 30 paired with 1 - 31).
  foreach Index = { 0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30 } in {
    // These VSRp registers pair VSX registers 0 through 30 with the next odd register. They are compiler pairs. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Requirements: File: none. No architecture PDF defines this object.
    //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // References: File: none. No architecture PDF defines this object.
    //   NXP/Freescale: File: none. No architecture PDF defines this object.
    //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //   STMicroelectronics: File: none. No architecture PDF defines this object.
    //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Applicability: File: none. No architecture PDF defines this object.
    //   VSX pairs in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Errata: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Reference Assessment: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Verification: File: none. No architecture PDF defines this object.
    //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Functional Safety: File: none. No architecture PDF defines this object.
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
    //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
    // VSR pairs 0 - 15 (corresponding to VSRs 0 - 30 paired with 1 - 31).
    def VSRp#!srl(Index, 1) : VSRPair<!srl(Index, 1), "vsp"#Index,
                                      [!cast<VSRL>("VSL"#Index), !cast<VSRL>("VSL"#!add(Index, 1))]>,
                              DwarfRegNum<[-1, -1]>;
  }

  // VSR pairs 16 - 31 (corresponding to VSRs 32 - 62 paired with 33 - 63).
  foreach Index = { 0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30 } in {
    // These VSRp registers pair vector registers 32 through 62 with the next odd register. They are compiler pairs. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Requirements: File: none. No architecture PDF defines this object.
    //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // References: File: none. No architecture PDF defines this object.
    //   NXP/Freescale: File: none. No architecture PDF defines this object.
    //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //   STMicroelectronics: File: none. No architecture PDF defines this object.
    //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Applicability: File: none. No architecture PDF defines this object.
    //   VSX pairs in LLVM. Not an e200 Book E register. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Errata: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Reference Assessment: File: none. No architecture PDF defines this object.
    //   N/A File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Verification: File: none. No architecture PDF defines this object.
    //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
    // File: none. No architecture PDF defines this object.
    // Functional Safety: File: none. No architecture PDF defines this object.
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
    //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
    //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
    def VSRp#!add(!srl(Index, 1), 16) :
      VSRPair<!add(!srl(Index, 1), 16), "vsp"#!add(Index, 32),
              [!cast<VR>("V"#Index), !cast<VR>("V"#!add(Index, 1))]>,
              DwarfRegAlias<!cast<VR>("V"#Index)>;
  }
}

// 16 paired even-odd consecutive GP8s.
foreach Index = { 0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30 } in {
  // G8p pairs even and odd 64-bit general-purpose registers. The manuals do not define that pair as one architectural register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Requirements: File: none. No architecture PDF defines this object.
  //   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // References: File: none. No architecture PDF defines this object.
  //   NXP/Freescale: File: none. No architecture PDF defines this object.
  //     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //   STMicroelectronics: File: none. No architecture PDF defines this object.
  //     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Applicability: File: none. No architecture PDF defines this object.
  //   Compiler pair for 64-bit PowerPC. Not a 32-bit e200 register. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Errata: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Reference Assessment: File: none. No architecture PDF defines this object.
  //   N/A File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Verification: File: none. No architecture PDF defines this object.
  //   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
  // File: none. No architecture PDF defines this object.
  // Functional Safety: File: none. No architecture PDF defines this object.
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
  //   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
  //   Review: Independent review not performed. File: none. No architecture PDF defines this object.
  def G8p#!srl(Index, 1) : GP8Pair<"r"#Index, Index>;
}

// The representation of r0 when treated as the constant 0.
let isConstant = true in {
  // ZERO is the compiler name for the value 0 that some load and store forms use when the rA field is 0. It is an alias of r0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   N/A - This is the rA-equals-zero addressing form, not a new architectural register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     PDF p. 235, printed p. 4-27, section 4.6.1.2. A D-form effective address adds the displacement to the GPR named by rA, or to zero if rA is 0. The instruction description writes that choice as (rA|0). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     PDF p. 141, printed p. 141. The same D-form rule adds the displacement to the GPR named by rA, or to zero if rA is 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Book E load and store forms that treat rA 0 as the value 0. It is still register r0 when the instruction reads the register itself. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Defines the ZERO definition used by the e200 PowerPC target.
  def ZERO  : GPR<0, "0">,    DwarfRegAlias<R0>;
  // ZERO8 is the 64-bit compiler name for the same rA-equals-zero value. It is an alias of the 64-bit r0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   N/A - 64-bit addressing form of the rA-equals-zero rule. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     PDF p. 235, printed p. 4-27, section 4.6.1.2. If rA is 0, the effective address uses the value zero. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     PDF p. 141, printed p. 141. If rA is 0, the effective address uses the value zero. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   64-bit PowerPC load and store forms. A 32-bit e200 core uses ZERO, not ZERO8. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
  def ZERO8 : GP8<ZERO, "0">, DwarfRegAlias<X0>;
} // isConstant = true

// Representations of the frame pointer used by ISD::FRAMEADDR.
// FP is the compiler's frame-pointer name. The definition borrows GPR encoding 0 and prints a frame-pointer marker, not an architectural register name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM frame pointer. Not a Book E register. The encoding value is marked arbitrary in the definition. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// Representations of the frame pointer used by ISD::FRAMEADDR.
def FP   : GPR<0 /* arbitrary */, "**FRAME POINTER**">;
// FP8 is the 64-bit compiler name for the frame pointer. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM frame pointer in 64-bit mode. Not an e200 architectural register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// FP8 is the 64-bit compiler name for the frame pointer. File: none. No architecture PDF defines this object.
def FP8  : GP8<FP, "**FRAME POINTER**">;

// Representations of the base pointer used by setjmp.
// BP is the compiler's base-pointer name for setjmp. The definition borrows GPR encoding 0 and prints a base-pointer marker. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM base pointer. Not a Book E register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// Representations of the base pointer used by setjmp.
def BP   : GPR<0 /* arbitrary */, "**BASE POINTER**">;
// BP8 is the 64-bit compiler name for the base pointer. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM base pointer in 64-bit mode. Not an e200 architectural register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// BP8 is the 64-bit compiler name for the base pointer. File: none. No architecture PDF defines this object.
def BP8  : GP8<BP, "**BASE POINTER**">;

// Condition register bits
foreach Index = 0-7 in {
  foreach CmpIdx = 0-3 in {
    // This definition builds the 32 condition-register bits. The fourth bit of each field is named UN. The manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   Book E condition-register bits. The order LT, GT, EQ matches the manuals. The fourth name does not. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
    // Records the e200 behavior covered by PPCRegisterInfo.
    // [Req: SRS013]

    def CR#Index#["LT", "GT", "EQ", "UN"][CmpIdx] :
          CRBIT<!add(!mul(Index, 4), CmpIdx)>;
  }
}

// Condition registers
let SubRegIndices = [sub_lt, sub_gt, sub_eq, sub_un] in {
  // CR0 is condition-register field 0. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR0 : CR<0, "cr0", [CR0LT, CR0GT, CR0EQ, CR0UN]>, DwarfRegNum<[68, 68, 64]>;
  // CR1 is condition-register field 1. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 1. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR1 : CR<1, "cr1", [CR1LT, CR1GT, CR1EQ, CR1UN]>, DwarfRegNum<[69, 69, 64]>;
  // CR2 is condition-register field 2. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 2. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR2 : CR<2, "cr2", [CR2LT, CR2GT, CR2EQ, CR2UN]>, DwarfRegNum<[70, 70, 64]>;
  // CR3 is condition-register field 3. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 3. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR3 : CR<3, "cr3", [CR3LT, CR3GT, CR3EQ, CR3UN]>, DwarfRegNum<[71, 71, 64]>;
  // CR4 is condition-register field 4. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 4. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR4 : CR<4, "cr4", [CR4LT, CR4GT, CR4EQ, CR4UN]>, DwarfRegNum<[72, 72, 64]>;
  // CR5 is condition-register field 5. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 5. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR5 : CR<5, "cr5", [CR5LT, CR5GT, CR5EQ, CR5UN]>, DwarfRegNum<[73, 73, 64]>;
  // CR6 is condition-register field 6. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 6. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]
  def CR6 : CR<6, "cr6", [CR6LT, CR6GT, CR6EQ, CR6UN]>, DwarfRegNum<[74, 74, 64]>;
  // CR7 is condition-register field 7. It holds four bits. The fourth bit in this definition is named UN, and the manuals call that bit SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Book E condition register, field 7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  //   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
  // Records the e200 behavior covered by PPCRegisterInfo.
  // [Req: SRS013]

  def CR7 : CR<7, "cr7", [CR7LT, CR7GT, CR7EQ, CR7UN]>, DwarfRegNum<[75, 75, 64]>;
}

// Link register
// LR is the link register. Both manuals number it SPR 8. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 62, printed p. 3-6. SPR 8 is LR, the link register, 64 bits, user access. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 89, printed p. 3-33, section 3.5.2. LR holds a branch target and the return address after a branch and link. It is read and written with mfspr and mtspr. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 35, printed p. 35. The overview figure labels spr 8 as LR, the link register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     Book E version 1.0 is corroboration that the register exists. IBM wrote that book. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows the link register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Book E link register, SPR 8. LR8 is the 64-bit compiler name of the same SPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
// [Reference: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf, p. 62, section 3.5.2]
// DWARF flavours: 0 is 64-bit PowerPC, 1 is the 32-bit numbering of GCC,
// which the EH frames of every 32-bit target keep, and 2 is the debug
// numbering of the Power Architecture 32-bit ABI Supplement 1.0 Embedded,
// Table 3-34, for the 32-bit embedded ABI: CR 64, SPRs 100 plus the SPR
// number (XER 101, LR 108, CTR 109), vector registers 1124 plus n and the
// SPE high halves 1200 plus n. The table numbers CR as one register, so
// every CR field maps to 64.
def LR  : SPR<8, "lr">, DwarfRegNum<[-2, 65, 108]>;
// LR8 is the 64-bit compiler name of the link register. It is the same SPR 8 as LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 62, printed p. 3-6. SPR 8 is LR. The table gives it 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 35, printed p. 35. spr 8 is LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 48, printed p. 48. A 32-bit implementation is required to implement bits 32 through 63 of LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Link register. The 64-bit name is for 64-bit mode. A 32-bit e200 core uses LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

def LR8 : SPR<8, "lr">, DwarfRegNum<[65, -2, -2]> {
  let Aliases = [LR];
}

// Count register
// CTR is the count register. Both manuals number it SPR 9. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 62, printed p. 3-6. SPR 9 is CTR, the count register, 64 bits, user access. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 90, printed p. 3-34, section 3.5.3. CTR can hold a loop count that branch instructions decrement and test. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 35, printed p. 35. The overview figure labels spr 9 as CTR, the count register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows the count register. IBM wrote Book E. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Book E count register, SPR 9. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
// [Reference: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf, p. 62, section 3.5.3]
def CTR  : SPR<9, "ctr">, DwarfRegNum<[-2, 66, 109]>;
// CTR8 is the 64-bit compiler name of the count register. It is the same SPR 9 as CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 62, printed p. 3-6. SPR 9 is CTR, and the table gives it 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 35, printed p. 35. spr 9 is CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     PDF p. 48, printed p. 48. A 32-bit implementation keeps bits 32 through 63 of CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Count register. A 32-bit e200 core uses CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 48
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

def CTR8 : SPR<9, "ctr">, DwarfRegNum<[66, -2, -2]> {
  let Aliases = [CTR];
}

// VRsave register
// VRSAVE is SPR 256 in this file. The EREF calls that number USPRG0 and also VRSAVE. The RM0004 figure labels spr 256 as USPRG0 and does not say VRSAVE on the cited page. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   N/A - This is not an e200 general-purpose or condition register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 62, printed p. 3-6. SPR 256 is USPRG0 (VRSAVE), 32 bits, user access. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 35, printed p. 35. The overview figure labels spr 256 as USPRG0. The extracted figure text on this page does not say VRSAVE. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Altivec VRSAVE and Book E USPRG0 share SPR 256 in the EREF. This pass did not show that an e200 core without AltiVec implements VRSAVE. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Core availability: this block does not name an exact e200 core.
def VRSAVE: SPR<256, "vrsave">, DwarfRegNum<[109, -1, 356]>;

// SPE extra registers
// SPEFSCR is the SPE floating-point status and control register. Both manuals number it SPR 512. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   N/A - SRS013 names the fixed-point exception register, not SPEFSCR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     PDF p. 65, printed p. 3-9. SPR 512 is SPEFSCR, 32 bits, user access. The table points at the SPE PEM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     PDF p. 35, printed p. 35. The overview figure labels spr 512 as SPEFSCR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     PDF p. 57, printed p. 57, Figure 4. SPEFSCR is shown as spr 512. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   Cores that implement the SPE or embedded floating-point status register. The bit fields of SPEFSCR were not read in this pass. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 65; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 57
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def SPEFSCR: SPR<512, "spefscr">, DwarfRegNum<[612, 112, 612]>;

// XER is the integer exception register. Both manuals number it SPR 1. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     PDF p. 62, printed p. 3-6. SPR 1 is XER, the integer exception register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     PDF p. 70, printed p. 3-14, section 3.3.2, Figure 3-1. Bit 32 is SO, bit 33 is OV, and bit 34 is CA. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     PDF p. 35, printed p. 35. The overview figure labels spr 1 as XER. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     PDF p. 58, printed p. 58, Figure 5 and Table 9. Bit 32 is SO. Bit 34 is CA, the carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   Book E integer exception register, SPR 1. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62, 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35, 58
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
// [Reference: e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf, p. 62, Table 9.]
def XER: SPR<1, "xer">, DwarfRegNum<[76, -1, 101]>;

// Carry bit.  In the architecture this is really bit 0 of the XER register
// (which really is SPR register 1);  this is the only bit interesting to a
// compiler.
// CARRY is a compiler alias of XER, SPR 1. The comment above this definition says the carry is bit 0. The manuals put carry at bit 34 and summary overflow at bit 32. The definition does not encode a bit number. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     PDF p. 70, printed p. 3-14, Figure 3-1. Bit 32 is SO, bit 33 is OV, and bit 34 is CA. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     PDF p. 58, printed p. 58, Table 9. Bit 34 is CA. Carry is set when there is a carry out of bit 32. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Book E XER carry bit. Discrepancy DRD-001 records the comment that says bit 0. This commit does not change that comment or the encoding. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

def CARRY: SPR<1, "xer">, DwarfRegNum<[76]> {
  let Aliases = [XER];
}

// FP rounding mode:  bits 30 and 31 of the FP status and control register
// This is not allocated as a normal register; it appears only in
// Uses and Defs.  The ABI says it needs to be preserved by a function,
// but this is not achieved by saving and restoring it as with
// most registers, it has to be done in code; to make this work all the
// return and call instructions are described as Uses of RM, so instructions
// that do nothing but change RM will not get deleted.
// RM is a compiler name for the floating-point rounding mode. The comment above it says the mode is two bits of the floating-point status register and that calls and returns use it. This pass did not read those bit numbers. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The bit position was not checked against a page. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. No page was read for the rounding-mode bit numbers in this pass. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No page was read for the rounding-mode bit numbers in this pass. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Classic floating-point status register. Not checked against an e200 embedded floating-point status register in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// RM is a compiler name for the floating-point rounding mode. The comment above it says the mode is two bits of the floating-point status register and that calls and returns use it. This pass did not read those bit numbers. File: none. No architecture PDF defines this object.
def RM: PPCReg<"**ROUNDING MODE**">;

// GPRC32 is a non-allocatable class of the artificial high-half GPR names. No instruction allocates them on their own. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler class for the H registers. Not an architectural register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// GPRC32 is a non-allocatable class of the artificial high-half GPR names. No instruction allocates them on their own. File: none. No architecture PDF defines this object.
def GPRC32 : PPCNonAllocatableRegisterClass<[i32,f32], 32,
               (add (sequence "H%u", 2, 12),
                    (sequence "H%u", 30, 13),
                    H31, H0, H1)>;

/// Register classes
// Allocate volatiles first
// then nonvolatiles in reverse order since stmw/lmw save from rN to r31
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS012]
// [Req: SRS098]
// GPRC is the allocatable class of 32-bit general-purpose registers, including the frame and base pointers. Its VLE order lists r3 through r7 and r0, then r8 through r12, before r31 downward. r8 through r12 are outside the 16-bit set, so they are not placed after r24 through r31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   SRS012: The software SHALL define the 32 general-purpose registers of the core as 32-bit registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   SRS098 is named by the comment above this definition. This pass does not confirm that the VLE order prefers every 16-bit register. See discrepancy DRD-002. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. Freescale wrote this manual. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     PDF p. 70, printed p. 3-14, section 3.3.1. There are 32 GPRs. A field that names one is 5 bits wide. A 32-bit implementation uses 32-bit GPRs. Category SPE widens each GPR to 64 bits and treats that value as two 32-bit elements. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     Book E: Enhanced PowerPC Architecture, Version 1.0, 7 May 2002. IBM wrote this book. It is not an NXP or Freescale book. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows GPR 0 through GPR 31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     PDF p. 110, printed p. A-2, Table A-1. RX, RY, and RZ name GPR0 through GPR7 or GPR24 through GPR31. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     RM0004, DocID13694 Rev 2, May 2015. The PDF information author is STMICROELECTRONICS. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     PDF p. 56, printed p. 56, section 3.3.1. The implementation provides GPR0 through GPR31. Instruction formats use 5-bit fields. SPE and some floating-point units widen the GPRs to 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     PDF p. 701, printed p. 701. 16-bit VLE formats are limited to GPR0 through GPR7 and GPR24 through GPR31 for most instructions. Moves reach GPR8 through GPR23. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   32-bit general-purpose registers. The VLE allocation order is a compiler preference. Discrepancy DRD-002 records that the order does not put every 16-bit register ahead of r8 through r12. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56, 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS012]

// Core availability: this block does not name an exact e200 core.
def GPRC : PPCGPRRegisterClass<[i32,f32], 32,
             (add (sequence "R%u", 2, 12),
                  (sequence "R%u", 30, 13),
                  R31, R0, R1, FP, BP),
             // On non-Darwin PPC64 systems, R2 can be allocated, but must be restored, so
             // put it at the end of the list.
             (add (sub GPRC, R2), R2),
             // On AIX, CSRs are allocated starting from R31 according to:
             // https://www.ibm.com/docs/en/ssw_aix_72/assembler/assembler_pdf.pdf.
             // This also helps setting the correct `NumOfGPRsSaved' in traceback table.
             (add (sequence "R%u", 2, 12),
                  (sequence "R%u", 31, 13), R0, R1, FP, BP),
             // In VLE code, the registers that the 16-bit instructions can
             // name come first: GPR0-GPR7 and GPR24-GPR31 (VLE Programming
             // Environments Manual, Rev. 0, Table A-1). Volatiles come before
             // nonvolatiles (RegisterClassInfo moves unused callee-saved
             // registers last in any case), and nonvolatiles run from R31
             // down so that the saved registers stay contiguous for e_stmw.
             (add (sequence "R%u", 3, 7), R0, (sequence "R%u", 8, 12),
                  (sequence "R%u", 31, 13), R2, R1, FP, BP)>;

// G8RC is the allocatable class of 64-bit general-purpose registers. The definition says the VLE order is 32-bit only and reuses the whole class there. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   N/A - This is the 64-bit class. SRS012 requires 32-bit registers. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 70, printed p. 3-14, section 3.3.1. A 64-bit implementation has 64-bit GPRs. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 48, printed p. 48. A 32-bit implementation does not have to implement the high half of a GPR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   64-bit PowerPC. The definition's VLE alternative is the same 64-bit class, which the comment says is unused for VLE. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Core availability: this block does not name an exact e200 core.
def G8RC : PPCGPRRegisterClass<[i64], 64,
             (add (sequence "X%u", 2, 12),
                  (sequence "X%u", 30, 14),
                  X31, X13, X0, X1, FP8, BP8),
             // On non-Darwin PPC64 systems, R2 can be allocated, but must be restored, so
             // put it at the end of the list.
             (add (sub G8RC, X2), X2),
             (add (sequence "X%u", 2, 12),
                  (sequence "X%u", 31, 13), X0, X1, FP8, BP8),
             // VLE is 32-bit only.
             (add G8RC)>;

// For some instructions r0 is special (representing the value 0 instead of
// the value in the r0 register), and we use these register subclasses to
// prevent r0 from being allocated for use by those instructions.
// GPRC_NOR0 is the 32-bit general-purpose class with r0 removed and ZERO added. Load and store forms use it when rA 0 means the value 0 rather than the contents of r0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   N/A - This class enforces the rA-equals-zero addressing rule. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 235, printed p. 4-27, section 4.6.1.2. If rA is 0, the effective address uses zero rather than the contents of r0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 141, printed p. 141. If rA is 0, the effective address uses zero. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Book E D-form and indexed load and store forms that treat an rA field of 0 as the value 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Core availability: this block does not name an exact e200 core.
def GPRC_NOR0 : PPCGPRRegisterClass<[i32,f32], 32,
                  (add (sub GPRC, R0), ZERO),
                  // On non-Darwin PPC64 systems, R2 can be allocated, but must be restored, so
                  // put it at the end of the list.
                  (add (sub GPRC_NOR0, R2), R2),
                  (add (sequence "R%u", 2, 12),
                       (sequence "R%u", 31, 13), R1, FP, BP, ZERO),
                  // VLE: as for GPRC.
                  (add (sequence "R%u", 3, 12), (sequence "R%u", 31, 13), R2,
                       R1, FP, BP, ZERO)>;

// G8RC_NOX0 is the 64-bit form of the class that excludes r0. It is the 64-bit counterpart of GPRC_NOR0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   N/A - 64-bit addressing class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 235, printed p. 4-27, section 4.6.1.2. If rA is 0, the effective address uses zero. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 141, printed p. 141. If rA is 0, the effective address uses zero. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   64-bit PowerPC load and store forms. A 32-bit e200 core uses GPRC_NOR0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Core availability: this block does not name an exact e200 core.
def G8RC_NOX0 : PPCGPRRegisterClass<[i64], 64,
                  (add (sub G8RC, X0), ZERO8),
                  // On non-Darwin PPC64 systems, R2 can be allocated, but must be restored, so
                  // put it at the end of the list.
                  (add (sub G8RC_NOX0, X2), X2),
                  (add (sequence "X%u", 2, 12),
                       (sequence "X%u", 31, 13), X1, FP8, BP8, ZERO8),
                  (add G8RC_NOX0)>;

// The 64-bit GPRs of the SPE hold f64 (efd*) and the 64-bit SPE vector types
// (SPE2PIM 2.2.1).
// SPERC is the allocatable class of 64-bit SPE registers. The manuals say those registers are the GPRs widened to 64 bits. The older comment cites SPE2PIM section 2.2.1. This pass did not read that section. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   N/A - This is the SPE register class, not the 32-bit GPR requirement. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     PDF p. 70, printed p. 3-14, section 3.3.1. Category SPE widens GPRs to 64 bits for vector elements and for embedded double-precision values. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     PDF p. 56, printed p. 56, section 3.3.1. SPE uses 64-bit GPRs as two 32-bit elements. The scalar double-precision APU uses one 64-bit value. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Cores that implement SPE. The LLVM value types on this class were not matched line by line to an SPE2 manual in this pass. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 56
// Core availability: this block does not name an exact e200 core.
def SPERC : PPCRegisterClass<[f64, v2i32, v4i16, v8i8, v1i64, v2f32], 64,
              (add (sequence "S%u", 2, 12),
                   (sequence "S%u", 30, 13),
                   S31, S0, S1)>;
// rA of the SPE2 modify-form loads and stores: all 64 bits are used (mode,
// offset and length in a0:31, the index in a32:63) and rA = 0 is illegal
// (SPE2PIM 3.2.3).
// SPERC_NOR0 is SPERC without S0. The comment above it says SPE2 modify-form loads and stores reject rA 0 and cites SPE2PIM section 3.2.3. This pass did not read that section. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The SPE2 rule cited by the older comment was not read. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A for this pass. SPE2PIM section 3.2.3 was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A for this pass. No ST page was read for the SPE2 modify-form rA rule. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE2 modify-form loads and stores, if the unread section says rA 0 is illegal. Not confirmed here. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// SPERC_NOR0 is SPERC without S0. The comment above it says SPE2 modify-form loads and stores reject rA 0 and cites SPE2PIM section 3.2.3. This pass did not read that section. File: none. No architecture PDF defines this object.
def SPERC_NOR0 : PPCRegisterClass<[f64, v2i32, v4i16, v8i8, v1i64, v2f32], 64,
                   (sub SPERC, S0)>;

// Allocate volatiles first, then non-volatiles in reverse order. With the SVR4
// ABI the size of the Floating-point register save area is determined by the
// allocated non-volatile register with the lowest register number, as FP
// register N is spilled to offset 8 * (32 - N) below the back chain word of the
// previous stack frame. By allocating non-volatiles in reverse order we make
// sure that the Floating-point register save area is always as small as
// possible because there aren't any unused spill slots.
// F8RC is the allocatable class of 64-bit floating-point registers. The order saves nonvolatile registers from the top so the save area stays small. That order is an ABI choice. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Requirements: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   N/A - Embedded e200 floating point uses GPRs, not this class. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// References: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NXP/Freescale: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     Book E version 1.0, 7 May 2002. IBM wrote this book. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows FPR 0 through FPR 31. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   STMicroelectronics: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 47, printed p. 47, section 3.2. Embedded floating-point APUs do not implement FPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Applicability: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Classic floating-point registers and the SVR4 spill order described in the comment. Not the e200 embedded floating-point registers. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NOT_ASSESSED File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Reference Assessment: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   DUAL_PARTIAL File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Verification: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Functional Safety: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Review: Independent review not performed. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Core availability: this block does not name an exact e200 core.
def F8RC : PPCRegisterClass<[f64], 64, (add (sequence "F%u", 0, 13),
                                            (sequence "F%u", 31, 14))>;
// F4RC is the single-precision view of the same floating-point registers as F8RC. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Requirements: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   N/A - Embedded e200 single precision uses GPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// References: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NXP/Freescale: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     Book E version 1.0, 7 May 2002. IBM wrote this book. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 28, printed p. 14, Figure 1-1. The figure shows the floating-point registers. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   STMicroelectronics: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     PDF p. 47, printed p. 47, section 3.2. Embedded floating-point APUs do not implement FPRs. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Applicability: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Classic 32-bit floating-point view of the FPR file. Not e200 embedded single precision. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   NOT_ASSESSED File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Reference Assessment: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   DUAL_PARTIAL File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Verification: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Functional Safety: File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
//   Review: Independent review not performed. File: e200_references/instructions/Book E Enhanced PowerPC Architecture Version 1.0.pdf PDF p. 28; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 47
// Core availability: this block does not name an exact e200 core.
def F4RC : PPCRegisterClass<[f32], 32, (add F8RC)>;

// Floating point pair registers.
// Note that the type used for this register class is ppcf128. This is not
// completely correct. However, since we are not pattern matching any
// instructions for these registers and we are not register allocating or
// scheduling any of these instructions it should be safe to do this.
// The reason we didn't use the correct type (Decimal Floating Point) is that
// at the time of this implementation the correct type was not available.
// FpRC is the class of floating-point pairs. The comment says the LLVM type is not the architectural decimal type and that these registers are not allocated. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler class. Not an e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// Floating point pair registers.
def FpRC : PPCRegisterClassWithSize<[ppcf128], 128,
             (add Fpair0, Fpair2, Fpair4, Fpair6, Fpair8, Fpair10, Fpair12,
                  Fpair14, Fpair16, Fpair18, Fpair20, Fpair22, Fpair24,
                  Fpair26, Fpair28, Fpair30), 128>;

// VRRC is the allocatable class of 128-bit vector registers. The EREF points that category at the AltiVec manual, which this pass did not read. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   N/A - Not an e200 general-purpose register class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     PDF p. 48, printed p. 1-13. The register table tells the reader to see the AltiVec PEM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     N/A. No ST page was read for an AltiVec vector-register class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     No ST PDF path is cited. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Altivec register class in the PowerPC backend. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   SINGLE_NXP File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 48
// Core availability: this block does not name an exact e200 core.
def VRRC : PPCRegisterClassWithSize<[v16i8,v8i16,v4i32,v2i64,v1i128,v4f32,v2f64, f128],
             128,
             (add V2, V3, V4, V5, V0, V1, V6, V7, V8, V9, V10, V11,
                  V12, V13, V14, V15, V16, V17, V18, V19, V31, V30,
                  V29, V28, V27, V26, V25, V24, V23, V22, V21, V20), 128>;

// VSX register classes (the allocation order mirrors that of the corresponding
// subregister classes).
// VSLRC is the class of VSX registers that overlap the floating-point registers. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// VSLRC is the class of VSX registers that overlap the floating-point registers. File: none. No architecture PDF defines this object.
// [Req: SRS013]
def VSLRC : PPCRegisterClassWithSize<[v4i32,v4f32,v2f64,v2i64], 128,
              (add (sequence "VSL%u", 0, 13),
                   (sequence "VSL%u", 31, 14)), 128>;

// VSRC is the class of all VSX registers, built from VSLRC and VRRC. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// VSRC is the class of all VSX registers, built from VSLRC and VRRC. File: none. No architecture PDF defines this object.
def VSRC  : PPCRegisterClassWithSize<[v4i32,v4f32,v2f64,v2i64], 128,
              (add VSLRC, VRRC), 128>;

// Register classes for the 64-bit "scalar" VSX subregisters.
// VFRC is the class of 64-bit lanes of the vector registers. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler Altivec or VSX lane class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// Register classes for the 64-bit "scalar" VSX subregisters.
def VFRC :  PPCRegisterClass<[f64], 64,
              (add VF2, VF3, VF4, VF5, VF0, VF1, VF6, VF7,
                   VF8, VF9, VF10, VF11, VF12, VF13, VF14,
                   VF15, VF16, VF17, VF18, VF19, VF31, VF30,
                   VF29, VF28, VF27, VF26, VF25, VF24, VF23,
                   VF22, VF21, VF20)>;

// VSFRC joins the floating-point registers and the vector lanes into one compiler class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX scalar class in LLVM. Not an e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// VSFRC joins the floating-point registers and the vector lanes into one compiler class. File: none. No architecture PDF defines this object.
def VSFRC : PPCRegisterClass<[f64], 64, (add F8RC, VFRC)>;

// Allow spilling GPR's into caller-saved VSR's.
// SPILLTOVSRRC is a compiler class used to spill general-purpose registers into caller-saved VSX registers. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM spill class. Not an architectural register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// Allow spilling GPR's into caller-saved VSR's.
def SPILLTOVSRRC : PPCRegisterClass<[i64, f64], 64,
                     (add G8RC, (sub VSFRC, (sequence "VF%u", 31, 20),
                                            (sequence "F%u", 31, 14)))>;

// Register class for single precision scalars in VSX registers
// VSSRC is the single-precision view of the VSX scalar class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   VSX in LLVM. Not an e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// VSSRC is the single-precision view of the VSX scalar class. File: none. No architecture PDF defines this object.
def VSSRC : PPCRegisterClass<[f32], 32, (add VSFRC)>;

// CRBITRC is the class of condition-register bits. A second order, used for VLE, keeps bits from CR0 through CR3. VLEPEM says a 32-bit branch names a bit in CR0 through CR3. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 27, printed p. 2-7. For 32-bit instructions, BI32 may name CR bits 32 through 47, which are the bits in CR0 through CR3. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Book E condition-register bits. The VLE alternate order is a compiler allocation choice that follows the BI32 range. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def CRBITRC : PPCRegisterClassWithSize<[i1], 32,
  (add CR2LT, CR2GT, CR2EQ, CR2UN,
       CR3LT, CR3GT, CR3EQ, CR3UN,
       CR4LT, CR4GT, CR4EQ, CR4UN,
       CR5LT, CR5GT, CR5EQ, CR5UN,
       CR6LT, CR6GT, CR6EQ, CR6UN,
       CR7LT, CR7GT, CR7EQ, CR7UN,
       CR1LT, CR1GT, CR1EQ, CR1UN,
       CR0LT, CR0GT, CR0EQ, CR0UN), 32> {
  // The second order is for VLE, whose branch conditionals test only bits of
  // CR0-CR3 (BI32; VLE Programming Environments Manual, Rev. 0, 2.3.2).
  let AltOrders = [(sub CRBITRC, CR2LT, CR2GT, CR2EQ, CR2UN, CR3LT, CR3GT,
                        CR3EQ, CR3UN, CR4LT, CR4GT, CR4EQ, CR4UN),
                   (add CR0LT, CR0GT, CR0EQ, CR0UN, CR1LT, CR1GT, CR1EQ, CR1UN,
                        CR2LT, CR2GT, CR2EQ, CR2UN, CR3LT, CR3GT, CR3EQ,
                        CR3UN)];
  let AltOrderSelect = [{
    if (MF.getSubtarget<PPCSubtarget>().hasVLE())
      return 2;
    return MF.getSubtarget<PPCSubtarget>().isELFv2ABI() &&
           MF.getInfo<PPCFunctionInfo>()->isNonVolatileCRDisabled();
  }];
}

// GPRs that the 16-bit VLE formats can name. The RX, RY and RZ fields name
// GPR0-GPR7 and GPR24-GPR31, and the ARX and ARY ("alternate") fields name
// GPR8-GPR23 (VLE Programming Environments Manual, Rev. 0, Table A-1).
// [Req: SRS016]
// VLEGPRC is r0 through r7 and r24 through r31. Those are the GPRs named by the 16-bit VLE fields RX, RY, and RZ. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. Freescale wrote this manual. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 110, printed p. A-2, Table A-1. RX, RY, and RZ name a GPR in GPR0 through GPR7 or GPR24 through GPR31. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. 16-bit VLE formats are limited to GPR0 through GPR7 and GPR24 through GPR31 for most instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   16-bit VLE instruction forms. This class is the primary set in SRS016. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_MATCH File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// GPR8-GPR23 (VLE Programming Environments Manual, Rev. 0, Table A-1).
// [Req: SRS016]
def VLEGPRC : PPCRegisterClass<[i32], 32,
                               (add (sequence "R%u", 0, 7),
                                    (sequence "R%u", 24, 31))>;
// VLEAltGPRC is r8 through r23. VLE calls this range the alternate registers. A 16-bit move uses it. Most other 16-bit forms do not. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 109, printed p. A-1, Table A-1. ARX and ARY name an alternate GPR in GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. Move instructions transfer values between GPR0 through GPR7 or GPR24 through GPR31 and GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   16-bit VLE alternate-register moves. This class is the alternate set in SRS016. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_MATCH File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS016]
def VLEAltGPRC : PPCRegisterClass<[i32], 32, (sequence "R%u", 8, 23)>;

// CR fields that the 32-bit VLE compare and branch instructions can name: BF32
// and BI32 address CR0-CR3 (VLE Programming Environments Manual, Rev. 0,
// 2.3.1.1 and Table A-1).
// VLECRRC is CR0 through CR3. VLEPEM says compares and branches are limited to those fields. This pass did not find that sentence in RM0004. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   N/A - The eight-field CR class is CRRC. This class is the VLE subset. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     PDF p. 25, printed p. 2-5, section 2.3.1.1. Some compares and all branch instructions are limited to CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     PDF p. 110, printed p. A-2, Table A-1. BF32 and BI32 select a CR field. The field is two bits wide on BF32. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     N/A. This pass did not read an RM0004 sentence that limits VLE compares to CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   32-bit VLE compare and branch fields. ST corroboration of this limit was not found in this pass. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25, 110
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def VLECRRC : PPCRegisterClass<[i32], 32, (add CR0, CR1, CR2, CR3)>;

// CR bits that VLE branch conditionals can test: BI32 names a bit of CR0-CR3
// and BI16 a bit of CR0 (VLE Programming Environments Manual, Rev. 0, 2.3.2
// and Table A-1).
// VLECRBITRC is the bits of CR0 through CR3. VLEPEM says BI32 names a bit in that range. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   N/A - These are the VLE branch-condition bits. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     PDF p. 27, printed p. 2-7. BI32 may name CR bits 32 through 47, the bits in CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     N/A. This pass did not read an RM0004 sentence for the BI32 bit range. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   32-bit VLE branch conditions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def VLECRBITRC : PPCRegisterClassWithSize<[i1], 32,
                                          (add CR0LT, CR0GT, CR0EQ, CR0UN,
                                               CR1LT, CR1GT, CR1EQ, CR1UN,
                                               CR2LT, CR2GT, CR2EQ, CR2UN,
                                               CR3LT, CR3GT, CR3EQ, CR3UN),
                                          32>;
// VLECR0BITRC is the four bits of CR0. VLEPEM says a 16-bit branch field BI16 names only those bits. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   N/A - These are the 16-bit VLE branch-condition bits. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     PDF p. 27, printed p. 2-7. BI16 may name only CR bits 32 through 35, the bits inside CR0. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     N/A. This pass did not read an RM0004 sentence for BI16. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   16-bit VLE branch conditions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def VLECR0BITRC : PPCRegisterClassWithSize<[i1], 32,
                                           (add CR0LT, CR0GT, CR0EQ, CR0UN),
                                           32>;

// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]
// CRRC is the class of the eight condition-register fields. A second order, used for VLE, keeps CR0 through CR3. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 25, printed p. 2-5, section 2.3.1.1. Some compares and all branches are limited to CR0 through CR3. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Book E condition-register fields. The VLE order is a compiler allocation choice. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]
def CRRC : PPCRegisterClass<[i32], 32,
  (add CR0, CR1, CR5, CR6,
       CR7, CR2, CR3, CR4)> {
  // The second order is for VLE, whose compares with an immediate and branch
  // conditionals name only CR0-CR3 (BF32 and BI32; VLE Programming
  // Environments Manual, Rev. 0, 2.3.2 and Table A-1).
  let AltOrders = [(sub CRRC, CR2, CR3, CR4), (add CR0, CR1, CR2, CR3)];
  let AltOrderSelect = [{
    if (MF.getSubtarget<PPCSubtarget>().hasVLE())
      return 2;
    return MF.getSubtarget<PPCSubtarget>().isELFv2ABI() &&
           MF.getInfo<PPCFunctionInfo>()->isNonVolatileCRDisabled();
  }];
}

// The CTR registers are not allocatable because they're used by the
// decrement-and-branch instructions, and thus need to stay live across
// multiple basic blocks.
// CTRRC is the class that holds CTR. It is not allocatable because decrement-and-branch instructions keep CTR live. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 90, printed p. 3-34, section 3.5.3. CTR holds a loop count for branch instructions. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 35, printed p. 35. spr 9 is CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Book E count register. The not-allocatable choice is a compiler rule so the count is not spilled across a loop. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 90; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def CTRRC : PPCNonAllocatableRegisterClass<[i32], 32, (add CTR)>;
// CTRRC8 is the 64-bit class that holds CTR8. It is not allocatable, for the same loop-count reason as CTRRC. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 62, printed p. 3-6. SPR 9 is CTR and the table gives it 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 48, printed p. 48. A 32-bit implementation keeps bits 32 through 63 of CTR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   64-bit count register class. A 32-bit e200 core uses CTRRC. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def CTRRC8 : PPCNonAllocatableRegisterClass<[i64], 64, (add CTR8)>;

// LRRC is the class that holds LR. It is not allocatable. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 89, printed p. 3-33, section 3.5.2. LR is the link register. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 35, printed p. 35. spr 8 is LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Book E link register class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   DUAL_MATCH File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 89; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def LRRC : PPCNonAllocatableRegisterClass<[i32], 32, (add LR)>;
// LR8RC is the 64-bit class that holds LR8. It is not allocatable. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 62, printed p. 3-6. SPR 8 is LR and the table gives it 64 bits. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     PDF p. 48, printed p. 48. A 32-bit implementation keeps bits 32 through 63 of LR. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   64-bit link-register class. A 32-bit e200 core uses LRRC. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 48
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def LR8RC : PPCNonAllocatableRegisterClass<[i64], 64, (add LR8)>;

// VRSAVERC is the class that holds VRSAVE, SPR 256. The EREF also calls that SPR USPRG0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   N/A - Not an e200 condition or general-purpose register class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 62, printed p. 3-6. SPR 256 is USPRG0 (VRSAVE). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     PDF p. 35, printed p. 35. spr 256 is labeled USPRG0 on the overview figure. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Altivec VRSAVE class. The RM0004 figure does not use the name VRSAVE on the cited page. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 62; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 35
// Core availability: this block does not name an exact e200 core.
def VRSAVERC : PPCRegisterClass<[i32], 32, (add VRSAVE)>;
// CARRYRC is the class that holds CARRY and XER. Copying it is disabled. CARRY remains an alias of the whole XER, and the bit-number comment is discrepancy DRD-001. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   SRS013: The software SHALL define the condition register with its eight 4-bit fields and their individual bits, the link register, the count register and the fixed-point exception register with its carry bit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     PDF p. 70, printed p. 3-14, Figure 3-1. Carry is XER bit 34, named CA. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     PDF p. 58, printed p. 58, Table 9. Bit 34 is CA. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Book E XER. The class does not select bit 34 by itself. DRD-001 records the comment that says bit 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 70; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 58
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS013]

def CARRYRC : PPCNonAllocatableRegisterClass<[i32], 32, (add CARRY, XER)> {
  let CopyCost = -1;
}

// Make AllocationOrder as similar as G8RC's to avoid potential spilling.
// Similarly, we have an AltOrder for 64-bit ELF ABI which r2 is allocated
// at last.
// G8pRC is the class of paired 64-bit general-purpose registers. One alternate order is for the 64-bit ELF ABI. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   Compiler pairs for 64-bit PowerPC. Not a 32-bit e200 register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def G8pRC : PPCRegisterClassWithSize<[untyped], 128,
              (add (sequence "G8p%u", 1, 5),
                   (sequence "G8p%u", 14, 7),
                   G8p15, G8p6, G8p0), 128> {
  let AltOrders = [(add (sub G8pRC, G8p1), G8p1)];
  let AltOrderSelect = [{
    return MF.getSubtarget<PPCSubtarget>().is64BitELFABI();
  }];
}

//===----------------------------------------------------------------------===//
// PowerPC Register Operand Definitions.

// In the default PowerPC assembler syntax, registers are specified simply
// by number, so they cannot be distinguished from immediate values (without
// looking at the opcode).  This means that the default operand matching logic
// for the asm parser does not work, and we need to specify custom matchers.
// Since those can only be specified with RegisterOperand classes and not
// directly on the RegisterClass, all instructions patterns used by the asm
// parser need to use a RegisterOperand (instead of a RegisterClass) for
// all their register operands.
// For this purpose, we define one RegisterOperand for each RegisterClass,
// using the same name as the class, just in lower case.

// This assembler operand accepts a 32-bit general-purpose register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 32-bit general-purpose register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm GPRC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 64-bit general-purpose register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit general-purpose register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm G8RC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 32-bit general-purpose register other than the rA-equals-zero form by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 32-bit general-purpose register other than the rA-equals-zero form by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm GPRC_NOR0 : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 64-bit general-purpose register other than the rA-equals-zero form by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit general-purpose register other than the rA-equals-zero form by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm G8RC_NOX0 : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 64-bit SPE register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit SPE register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm SPERC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 64-bit SPE register other than S0 by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit SPE register other than S0 by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm SPERC_NOR0 : PPCRegOperand<"isRegNumberNZ">;
// This assembler operand accepts a 64-bit floating-point register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit floating-point register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm F8RC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a 32-bit floating-point register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 32-bit floating-point register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm F4RC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a floating-point pair by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a floating-point pair by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm FpRC : PPCRegOperand<"isEvenRegNumber", "fpairrc">;
// This assembler operand accepts a vector register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a vector register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm VRRC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a VSX register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a VSX register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm VSRC : PPCRegOperand<"isVSRegNumber">;
// This assembler operand accepts a 64-bit vector lane by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a 64-bit vector lane by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm VFRC : PPCRegOperand<"isRegNumber">;
// This assembler operand accepts a VSX scalar register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a VSX scalar register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm VSFRC : PPCRegOperand<"isVSRegNumber">;
// This assembler operand accepts a spill register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a spill register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm SPILLTOVSRRC : PPCRegOperand<"isVSRegNumber">;
// This assembler operand accepts a single-precision VSX register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a single-precision VSX register by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
defm VSSRC : PPCRegOperand<"isVSRegNumber">;
// This assembler operand accepts a condition-register bit by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. The architectural register is documented on the register class of the same name. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a condition-register bit by number. PowerPC assembly writes the number, so the parser needs a custom matcher. File: none. No architecture PDF defines this object.
// [Req: SRS013]
defm CRBITRC : PPCRegOperand<"isCRBitNumber">;

// The 16-bit VLE register fields are 4 bits wide, so these operands need their
// own encoders (VLE Programming Environments Manual, Rev. 0, Table A-1).
// This assembler class accepts a primary 16-bit VLE GPR number. The field that names it is 4 bits wide. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 110, printed p. A-2, Table A-1. RX is bits 12 through 15 and names GPR0 through GPR7 or GPR24 through GPR31. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. 16-bit formats address GPR0 through GPR7 and GPR24 through GPR31. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Assembler matcher for VLEGPRC. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_MATCH File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def PPCRegVLEGPRCAsmOperand : AsmOperandClass {
  let Name = "RegVLEGPRC"; let PredicateMethod = "isVLEGPRNumber";
}
// vlegprc is the instruction operand for VLEGPRC. Encoding uses getVLEGPREncoding because the 4-bit field is not a plain 5-bit GPR number. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 110, printed p. A-2, Table A-1. R0 is encoded as 0000. R24 is encoded as 1000. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. The 16-bit forms address that same GPR subset. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   VLE operand encoding. The encoder method is compiler code. The field width and the register subset are architectural. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_PARTIAL File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 110; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// Core availability: this block does not name an exact e200 core.
def vlegprc : RegisterOperand<VLEGPRC> {
  let ParserMatchClass = PPCRegVLEGPRCAsmOperand;
  let EncoderMethod = "getVLEGPREncoding";
}
// This assembler class accepts a VLE condition-register field. VLEPEM limits those fields to CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   N/A - Assembler matcher for VLECRRC. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     PDF p. 25, printed p. 2-5, section 2.3.1.1. Branch and some compare instructions are limited to CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     N/A. No RM0004 sentence for this limit was read in this pass. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   Assembler matcher for VLE CR fields. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 25
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def PPCRegVLECRRCAsmOperand : AsmOperandClass {
  let Name = "RegVLECRRC"; let PredicateMethod = "isVLECCRegNumber";
}
// vlecrrc is the instruction operand for VLECRRC. It uses the VLE CR-field matcher. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM operand for the VLE CR class documented above. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def vlecrrc : RegisterOperand<VLECRRC> {
  let ParserMatchClass = PPCRegVLECRRCAsmOperand;
}
// This assembler class accepts a VLE condition bit in CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   N/A - Assembler matcher. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     PDF p. 27, printed p. 2-7. BI32 names a bit in CR0 through CR3. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     N/A. No RM0004 sentence for BI32 was read in this pass. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Assembler matcher for VLECRBITRC. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def PPCRegVLECRBITRCAsmOperand : AsmOperandClass {
  let Name = "RegVLECRBITRC"; let PredicateMethod = "isVLECRBitNumber";
  let RenderMethod = "addRegCRBITRCOperands";
}
// vlecrbitrc is the instruction operand for VLECRBITRC. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM operand for the VLE CR-bit class documented above. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def vlecrbitrc : RegisterOperand<VLECRBITRC> {
  let ParserMatchClass = PPCRegVLECRBITRCAsmOperand;
}
// This assembler class accepts a bit of CR0. VLEPEM says the 16-bit field BI16 names only CR0. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   N/A - Assembler matcher. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     PDF p. 27, printed p. 2-7. BI16 names only a bit inside CR0. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     N/A. No RM0004 sentence for BI16 was read in this pass. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     No ST PDF path is cited. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Assembler matcher for 16-bit VLE branches. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   SINGLE_NXP File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 27
// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def PPCRegVLECR0BITRCAsmOperand : AsmOperandClass {
  let Name = "RegVLECR0BITRC"; let PredicateMethod = "isVLECR0BitNumber";
  let RenderMethod = "addRegCRBITRCOperands";
}
// vlecr0bitrc is the instruction operand for VLECR0BITRC. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM operand for the CR0 bit class documented above. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def vlecr0bitrc : RegisterOperand<VLECR0BITRC> {
  let ParserMatchClass = PPCRegVLECR0BITRCAsmOperand;
}
// This assembler class accepts an alternate VLE GPR, r8 through r23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 109, printed p. A-1, Table A-1. ARX and ARY name GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. Moves reach GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Assembler matcher for the alternate VLE set. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_MATCH File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// Core availability: this block does not name an exact e200 core.
// [Req: SRS013]
def PPCRegVLEAltGPRCAsmOperand : AsmOperandClass {
  let Name = "RegVLEAltGPRC"; let PredicateMethod = "isVLEAltGPRNumber";
}
// vlealtgprc is the instruction operand for the alternate VLE GPRs. Encoding uses getVLEAltGPREncoding. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Requirements: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   SRS016: The software SHALL define the register classes that the 16-bit VLE instruction forms can encode: the primary set of r0 to r7 and r24 to r31, and the alternate set of r8 to r23 reachable only through the alternate-register move instructions. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// References: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NXP/Freescale: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     VLE Programming Environments Manual, Rev. 0, 07/2007. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 109, printed p. A-1, Table A-1. ARX is a 4-bit field for GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   STMicroelectronics: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     PDF p. 701, printed p. 701. The alternate range is GPR8 through GPR23. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Applicability: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   VLE alternate-register operand. The encoder method is compiler code. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   NOT_ASSESSED File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Reference Assessment: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   DUAL_PARTIAL File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Verification: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Functional Safety: File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Evidence: Configuration management of this register description. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
//   Review: Independent review not performed. File: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf PDF p. 109; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 701
// Records the e200 behavior covered by PPCRegisterInfo.
// [Req: SRS016]

// Core availability: this block does not name an exact e200 core.
def vlealtgprc : RegisterOperand<VLEAltGPRC> {
  let ParserMatchClass = PPCRegVLEAltGPRCAsmOperand;
  let EncoderMethod = "getVLEAltGPREncoding";
}
// This assembler operand accepts a condition-register field by number. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand for CRRC. The register class is documented above. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts a condition-register field by number. File: none. No architecture PDF defines this object.
// [Req: SRS013]
defm CRRC : PPCRegOperand<"isCCRegNumber">;
// This assembler operand accepts an even register number for a 64-bit GPR pair. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand for G8pRC. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// This assembler operand accepts an even register number for a 64-bit GPR pair. File: none. No architecture PDF defines this object.
defm G8pRC : PPCRegOperand<"isEvenRegNumber">;

// Special case: spe4rc uses GPRC register class and its AsmOperandClass
// spe4rc is an assembler operand that reuses the 32-bit GPR matcher. The name is historical in this file. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM assembler operand. It does not by itself define an SPE displacement. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def spe4rc : PPCRegOperandOnly<"GPRC">;

// Address operands
// A version of ptr_rc which excludes R0 (or X0 in 64-bit mode).
// This assembler class is the matcher for an address base that cannot be the rA-equals-zero encoding. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM matcher for ptr_rc_nor0. The rA-equals-zero rule is documented on GPRC_NOR0. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def PPCRegGxRCNoR0Operand : AsmOperandClass {
  let Name = "RegGxRCNoR0"; let PredicateMethod = "isRegNumber";
}

// ppc_ptr_rc picks GPRC in 32-bit mode and G8RC in 64-bit mode. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM hardware-mode register class. The modes are PPC32 and PPC64. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def ppc_ptr_rc : RegClassByHwMode<
  [PPC32, PPC64],
  [GPRC, G8RC]>;

// ptr_rc_nor0_by_hwmode picks the no-r0 class for the active hardware mode. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM hardware-mode register class for address bases. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def ptr_rc_nor0_by_hwmode : RegClassByHwMode<
  [PPC32, PPC64],
  [GPRC_NOR0, G8RC_NOX0]>;

// ptr_rc_nor0 is the address-base operand that excludes the rA-equals-zero encoding. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM address operand. The architectural rule is documented on GPRC_NOR0. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def ptr_rc_nor0 : RegisterOperand<ptr_rc_nor0_by_hwmode> {
  let ParserMatchClass = PPCRegGxRCNoR0Operand;
}

// A version of ptr_rc usable with the asm parser.
// This assembler class matches a general-purpose register used as an index. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM matcher for an index register. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def PPCRegGxRCOperand : AsmOperandClass {
  let Name = "RegGxRC"; let PredicateMethod = "isRegNumber";
}

// ptr_rc_idx_by_hwmode picks the index register class for the active hardware mode. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM hardware-mode register class. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
def ptr_rc_idx_by_hwmode : RegClassByHwMode<[PPC32, PPC64],
                                            [GPRC, G8RC]>;

// ptr_rc_idx is the index-register operand used in a base-plus-index address. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM address operand. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def ptr_rc_idx : RegisterOperand<ptr_rc_idx_by_hwmode> {
  let ParserMatchClass = PPCRegGxRCOperand;
}

include "PPCRegisterInfoMMA.td"
include "PPCRegisterInfoDMR.td"

//===----------------------------------------------------------------------===//
// Memory operands (depend on register operands defined above)
//===----------------------------------------------------------------------===//

// memri34 is a memory operand with a 34-bit displacement. That width is not a Book E D-form displacement. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM memory operand for a later PowerPC ISA. Not an e200 Book E addressing form. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memri34 : Operand<iPTR> { // memri, imm is a 34-bit value.
  let PrintMethod = "printMemRegImm34";
  let MIOperandInfo = (ops dispRI34:$imm, ptr_rc_nor0:$reg);
}
// memri, imm is a 34-bit value for pc-relative instructions where
// base register is set to zero.
// memri34_pcrel is a PC-relative memory operand with a 34-bit displacement. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM memory operand. Not an e200 Book E addressing form. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memri34_pcrel : Operand<iPTR> { // memri, imm is a 34-bit value.
  let PrintMethod = "printMemRegImm34PCRel";
  let MIOperandInfo = (ops dispRI34_pcrel:$imm, immZero:$reg);
}

// memri is a memory operand with a displacement and a base register. The base uses the no-r0 class because a base of r0 means the value 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   N/A - The operand is compiler syntax for the rA-equals-zero rule. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 235, printed p. 4-27, section 4.6.1.2. D-form addressing adds a displacement to rA, or to zero if rA is 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 141, printed p. 141. The same rule uses zero when rA is 0. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Book E register-plus-displacement addressing. The displacement width is defined with the instruction, not by this operand name. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 235; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
def memri : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispRI:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// memrr is a base-plus-index memory operand. The base uses the no-r0 class. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   N/A - Compiler syntax for indexed addressing. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     EREF 2.0, Rev. 0, 09/2011. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 236, Figure 4-2. Indexed addressing uses rA or zero, written (rA|0), plus rB. The printed page number was not copied in this pass. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     PDF p. 141, printed p. 141. Base-plus-index addressing is described on this page with the rA-equals-zero rule. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Book E indexed load and store forms. This pass read the EREF figure caption and the RM0004 addressing paragraph, not every indexed instruction. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   DUAL_PARTIAL File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 236; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 141
def memrr : Operand<iPTR> {
  let PrintMethod = "printMemRegReg";
  let MIOperandInfo = (ops ptr_rc_nor0:$ptrreg, ptr_rc_idx:$offreg);
  let OperandType = "OPERAND_MEMORY";
}
// memrix is memri with a 4-aligned displacement. The alignment is an instruction encoding detail, not re-read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM memory operand. Alignment was not re-checked against a page. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memrix : Operand<iPTR> {   // memri where the imm is 4-aligned.
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispRIX:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// memrihash is a memory operand for ROP-protection instructions. The comment says the displacement is 8-aligned. This pass did not read that instruction. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM memory operand. Not an e200 Book E form documented in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memrihash : Operand<iPTR> {
  // memrihash 8-aligned for ROP Protection Instructions.
  let PrintMethod = "printMemRegImmHash";
  let MIOperandInfo = (ops dispRIHash:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// memrix16 is a memory operand whose comment says the displacement is 16-aligned and 12 bits. This pass did not read that instruction page. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM memory operand. Not checked against a manual page in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memrix16 : Operand<iPTR> { // memri, imm is 16-aligned, 12-bit, Inst{16:27}
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispRIX16:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// spe8dis is an SPE memory operand. The comment says the displacement is 8-aligned. This pass did not read the SPE instruction page that states that alignment. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The alignment was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The SPE displacement alignment was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this alignment. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE load and store displacement. Unverified until the instruction page is read. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def spe8dis : Operand<iPTR> {   // SPE displacement where the imm is 8-aligned.
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispSPE8:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// spe4dis is an SPE memory operand. The comment says the displacement is 4-aligned. This pass did not read the SPE instruction page that states that alignment. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The alignment was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The SPE displacement alignment was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this alignment. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE load and store displacement. Unverified until the instruction page is read. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def spe4dis : Operand<iPTR> {   // SPE displacement where the imm is 4-aligned.
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispSPE4:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// spe2dis is an SPE memory operand. The comment says the displacement is 2-aligned. This pass did not read the SPE instruction page that states that alignment. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The alignment was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The SPE displacement alignment was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this alignment. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE load and store displacement. Unverified until the instruction page is read. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def spe2dis : Operand<iPTR> {   // SPE displacement where the imm is 2-aligned.
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispSPE2:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// spe1dis is a memory operand. The comment says it is an unscaled 5-bit SPE2 byte displacement. This pass did not read that instruction page. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The displacement shape was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The SPE2 byte displacement was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this displacement. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE2 byte addressing. Unverified in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - The displacement shape was not read from a manual in this pass. File: none. No architecture PDF defines this object.
def spe1dis : Operand<iPTR> {   // SPE2 byte access: unscaled 5-bit displacement.
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops dispSPE1:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// The SPE2 update forms, whose displacement must not be 0.
// SPEDisNZ is the compiler pattern for an SPE displacement that the comment says must not be zero. The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM operand class. The update-form rule is unverified here. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// The SPE2 update forms, whose displacement must not be 0.
class SPEDisNZ<Operand disp> : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops disp:$imm, ptr_rc_nor0:$reg);
  let OperandType = "OPERAND_MEMORY";
}
// spe1disnz is an SPE update-form displacement. The comment on SPEDisNZ says the displacement must not be zero. This pass did not read that rule from a manual. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The update-form displacement rule was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this update form. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE update-form addressing. Unverified in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
def spe1disnz : SPEDisNZ<dispSPE1NZ>;
// spe2disnz is an SPE update-form displacement. The comment on SPEDisNZ says the displacement must not be zero. This pass did not read that rule from a manual. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The update-form displacement rule was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this update form. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE update-form addressing. Unverified in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
def spe2disnz : SPEDisNZ<dispSPE2NZ>;
// spe4disnz is an SPE update-form displacement. The comment on SPEDisNZ says the displacement must not be zero. This pass did not read that rule from a manual. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The update-form displacement rule was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this update form. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE update-form addressing. Unverified in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
def spe4disnz : SPEDisNZ<dispSPE4NZ>;
// spe8disnz is an SPE update-form displacement. The comment on SPEDisNZ says the displacement must not be zero. This pass did not read that rule from a manual. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. The update-form displacement rule was not read. File: none. No architecture PDF defines this object.
//     No NXP PDF path is cited. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. No ST page was read for this update form. File: none. No architecture PDF defines this object.
//     No ST PDF path is cited. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   SPE update-form addressing. Unverified in this pass. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   NOT_ASSESSED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   UNVERIFIED File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of this register description. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
// N/A - The nonzero rule was not read from a manual in this pass. File: none. No architecture PDF defines this object.
def spe8disnz : SPEDisNZ<dispSPE8NZ>;

// A single-register address. This is used with the SjLj
// pseudo-instructions which translates to LD/LWZ.  These instructions requires
// G8RC_NOX0 registers.
// memr is a single-register address used by the setjmp and longjmp pseudos. The comment says those pseudos become a load, and the base excludes r0. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Requirements: File: none. No architecture PDF defines this object.
//   N/A - Internal LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Does not independently define processor behavior. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// References: File: none. No architecture PDF defines this object.
//   NXP/Freescale: File: none. No architecture PDF defines this object.
//     N/A. This object is a TableGen or compiler detail. File: none. No architecture PDF defines this object.
//   STMicroelectronics: File: none. No architecture PDF defines this object.
//     N/A. RM0004 does not define this TableGen or compiler detail. File: none. No architecture PDF defines this object.
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Applicability: File: none. No architecture PDF defines this object.
//   LLVM pseudo address. The rA-equals-zero rule is documented on GPRC_NOR0. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
//   Core availability: this block does not name an exact e200 core.
// Errata: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Reference Assessment: File: none. No architecture PDF defines this object.
//   N/A File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Verification: File: none. No architecture PDF defines this object.
//   This commit ran the comment-only check and did not run llvm-lit. File: none. No architecture PDF defines this object.
// File: none. No architecture PDF defines this object.
// Functional Safety: File: none. No architecture PDF defines this object.
//   Objective: ASIL-D / SIL 4 tool qualification support. File: none. No architecture PDF defines this object.
//   Evidence: Configuration management of an LLVM implementation detail. File: none. No architecture PDF defines this object.
//   Review: Independent review not performed. File: none. No architecture PDF defines this object.
def memr : Operand<iPTR> {
  let MIOperandInfo = (ops ptr_rc_nor0:$ptrreg);
  let OperandType = "OPERAND_MEMORY";
}

//===----------------------------------------------------------------------===//
// Predicate operand (depends on register operands defined above)
//===----------------------------------------------------------------------===//

// PowerPC Predicate operand.
// pred is the compiler operand for a branch condition. It carries a condition field and a CR bit. The manuals define those CR bits. This operand is the compiler's pairing of them. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Requirements: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   N/A - The operand is compiler syntax. The CR bits are documented on CRBIT. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// References: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NXP/Freescale: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     EREF 2.0, Rev. 0, 09/2011, document EREF_RM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 60, printed p. 3-4. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 88, printed p. 3-32. For a compare, bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is summary overflow (SO). File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   STMicroelectronics: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     RM0004, DocID13694 Rev 2, May 2015. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 46, printed p. 46, section 3.1. CR bits are grouped into eight 4-bit fields, CR0 through CR7. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     PDF p. 67, printed p. 67, Table 16. Bit 32 is LT, bit 33 is GT, bit 34 is EQ, and bit 35 is SO. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//     SSS 2.1 names EREF and VLEPEM. It does not name the RM0004 or Book E 1.0 filenames. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Applicability: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Book E branch conditions. The operand layout is LLVM. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Core availability: this block does not name an exact e200 core.
// Errata: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   NOT_ASSESSED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Reference Assessment: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   IMPLEMENTATION_DERIVED File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Verification: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   This commit ran the comment-only check and did not run llvm-lit. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
// Functional Safety: File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Objective: ASIL-D / SIL 4 tool qualification support. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Evidence: Configuration management of this register description. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
//   Review: Independent review not performed. File: e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf PDF p. 60, 88; e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf PDF p. 46, 67
def pred : Operand<OtherVT> {
  let PrintMethod = "printPredicateOperand";
  let MIOperandInfo = (ops i32imm:$bibo, crrc:$reg);
}
