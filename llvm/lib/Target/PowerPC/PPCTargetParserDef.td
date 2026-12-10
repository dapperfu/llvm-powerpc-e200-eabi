//===-- PPCTargetParserDef.td - PowerPC TargetParser -------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

include "llvm/Target/TargetSubtarget.td"

include "PPCFeatures.td"

// The TargetParser tables do not use the itineraries or scheduling models,
// which depend on the instruction definitions. Define placeholders for the
// ones referenced by the processor definitions.
// G3Itineraries is the empty itinerary that the G3 processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleG3.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines G3Itineraries. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def G3Itineraries : ProcessorItineraries<[], [], []>;
// G4Itineraries is the empty itinerary that the G4 processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCSchedule7400.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines G4Itineraries. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def G4Itineraries : ProcessorItineraries<[], [], []>;
// G4PlusItineraries is the empty itinerary that the G4+ processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCSchedule7450.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines G4PlusItineraries. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def G4PlusItineraries : ProcessorItineraries<[], [], []>;
// G5Model is the empty scheduling model that the G5 and 64-bit processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleG5.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines G5Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def G5Model : SchedMachineModel;
// P10Model is the empty scheduling model that the POWER10 processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleP10.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines P10Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def P10Model : SchedMachineModel;
// P7Model is the empty scheduling model that the POWER7 processor in
// PPCProcessors.td names.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleP7.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines P7Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def P7Model : SchedMachineModel;
// P8Model is the empty scheduling model that the POWER8 processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleP8.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines P8Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def P8Model : SchedMachineModel;
// P9Model is the empty scheduling model that the POWER9 processor in
// PPCProcessors.td names.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleP9.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines P9Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def P9Model : SchedMachineModel;
// PPC440Model is the empty scheduling model that the 440 processors in
// PPCProcessors.td name.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCSchedule440.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines PPC440Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
def PPC440Model : SchedMachineModel;
// PPCA2Model is the empty scheduling model that the A2 processor in
// PPCProcessors.td names.
// The record has no fields. The TargetParser tables do not read it; the code
// generator uses the model in PPCScheduleA2.td.
//
// Requirements:
//   N/A - upstream LLVM placeholder for a non-e200 PowerPC processor.
//
// References:
//   NXP/Freescale:
//     EREF 2.0, EREF_RM Rev. 0, 09/2011 (Freescale-authored).
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 4.2, PDF p. 212, printed p. 4-4. Instruction groupings do not
//     name the execution unit; scheduling information is in the instruction
//     timing chapter of the core reference manual.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=212
//   STMicroelectronics:
//     RM0004, DocID13694 Rev 2, May 2015.
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 4.2, PDF p. 135, printed p. 135. The note says instruction
//     groupings do not name the execution unit; scheduling information is in
//     the execution chapter for the implementation.
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=135
//   Neither page defines PPCA2Model. They are the closest pages opened.
//   EREF and RM0004 share the Book E lineage; agreement is not independent
//   verification.
//
// Applicability:
//   TargetParser table generation only. No e200 core.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A
//   An empty placeholder carries no processor behavior to compare with either
//   manual.
//
// Verification:
//   This commit ran the comment-only check and did not run llvm-lit.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
def PPCA2Model : SchedMachineModel;
// Records the e200 behavior covered by PPCTargetParserDef.
// [Req: SRS011]

// Records the e200 behavior covered by PPCTargetParserDef.
def PPCE200Z0Model : SchedMachineModel;
// Defines the PPCE 200 Z 4 Model definition used by the e200 PowerPC target.
def PPCE200Z4Model : SchedMachineModel;
// Defines the PPCE 200 Z 210 Model definition used by the e200 PowerPC target.
def PPCE200Z210Model : SchedMachineModel;
// Defines the PPCE 200 Z 4201 Model definition used by the e200 PowerPC target.
def PPCE200Z4201Model : SchedMachineModel;
// Defines the PPCE 200 Z 4204 Model definition used by the e200 PowerPC target.
def PPCE200Z4204Model : SchedMachineModel;
// Defines the PPCE 200 Z 4256 Model definition used by the e200 PowerPC target.
def PPCE200Z4256Model : SchedMachineModel;
// Defines the PPCE 200 Z 448 Model definition used by the e200 PowerPC target.
def PPCE200Z448Model : SchedMachineModel;
// Defines the PPCE 200 Z 6 Model definition used by the e200 PowerPC target.
def PPCE200Z6Model : SchedMachineModel;
// Records the e200 behavior covered by PPCTargetParserDef.
// [Req: SRS233]

// Records the e200 behavior covered by PPCTargetParserDef.
def PPCE200Z710Model : SchedMachineModel;
// Defines the PPCE 200 Z 7260 Model definition used by the e200 PowerPC target.
def PPCE200Z7260Model : SchedMachineModel;
// Defines the PPCE 200 Z 760 Model definition used by the e200 PowerPC target.
def PPCE200Z760Model : SchedMachineModel;
def PPCE500Model : SchedMachineModel;
def PPCE500mcModel : SchedMachineModel;
def PPCE5500Model : SchedMachineModel;

include "PPCProcessors.td"

class Target;
def PPC : Target;
