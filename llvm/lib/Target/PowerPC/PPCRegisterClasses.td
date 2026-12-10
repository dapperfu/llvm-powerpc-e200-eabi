//===-- PPCRegisterClasses.td - Register Class Definitions -*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file defines base classes for PowerPC register classes to reduce
// repetition and make it easier to define new register classes.
//
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// Base Register Class Definitions
//===----------------------------------------------------------------------===//

// Base class for all PPC register classes - sets namespace to "PPC"
// PPCRegisterClass is the base of every PowerPC register class in this
// backend. It passes the value types, spill alignment in bits, and member
// list to RegisterClass and fixes the namespace to "PPC". It adds no field.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 3.3.1 General-Purpose Registers (GPRs), page 3-14, PDF p. 70
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=70
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 3.3.1 General purpose registers (GPRs), page 56, PDF p. 56
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=56
//   Neither page defines LLVM register classes, allocation, or
//   spill sizes. They define the GPR file the classes describe.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//   The second RM0004 copy in the submodule has the same SHA-256.
//
// Applicability:
//   LLVM PowerPC TableGen, every subtarget. The e200 32-bit GPR classes
//   (GPRC, GPRC_NOR0) and SPE classes derive from it.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
//   not from either manual.
//
// Verification:
//   No test names this class. Every PowerPC test that runs llc or llvm-mc
//   uses classes derived from it. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// N/A - Internal LLVM implementation detail.
class PPCRegisterClass<list<ValueType> regTypes, int alignment, dag regList>
  : RegisterClass<"PPC", regTypes, alignment, regList>;

//===----------------------------------------------------------------------===//
// Variant Register Class Definitions
//===----------------------------------------------------------------------===//

// Register class that is not allocatable
// PPCNonAllocatableRegisterClass is a PPCRegisterClass with
// isAllocatable = 0, so the register allocator never assigns its members.
// PPCRegisterInfo.td uses it for CTR, LR, CARRY/XER, GPRC32 and the
// VFH/FH halves.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 3.3.1 General-Purpose Registers (GPRs), page 3-14, PDF p. 70
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=70
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 3.3.1 General purpose registers (GPRs), page 56, PDF p. 56
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=56
//   EREF PDF p. 70 also starts 3.3.2 Integer Exception Register (XER).
//   Neither manual defines allocatability; it is a compiler property.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//   The second RM0004 copy in the submodule has the same SHA-256.
//
// Applicability:
//   LLVM PowerPC TableGen, every subtarget.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
//   not from either manual.
//
// Verification:
//   No test names this class. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
class PPCNonAllocatableRegisterClass<list<ValueType> regTypes, int alignment,
                                     dag regList>
  : PPCRegisterClass<regTypes, alignment, regList> {
  let isAllocatable = 0;
}

// Register class with explicit size
// PPCRegisterClassWithSize is a PPCRegisterClass with an explicit spill
// Size in bits. PPCRegisterInfo.td uses it for FpRC, VRRC, VSRC, VSLRC,
// CRBITRC, VLECRBITRC, VLECR0BITRC and G8pRC.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 3.3.1 General-Purpose Registers (GPRs), page 3-14, PDF p. 70
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=70
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 3.3.1 General purpose registers (GPRs), page 56, PDF p. 56
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=56
//   Both pages state 32-bit GPRs for 32-bit implementations, extended to
//   64 bits by SPE. Neither defines LLVM spill sizes.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//   The second RM0004 copy in the submodule has the same SHA-256.
//
// Applicability:
//   LLVM PowerPC TableGen, every subtarget. On e200 the users are the CR
//   bit classes (VLECRBITRC, VLECR0BITRC, CRBITRC).
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
//   not from either manual.
//
// Verification:
//   No test names this class. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
class PPCRegisterClassWithSize<list<ValueType> regTypes, int alignment,
                               dag regList, int size>
  : PPCRegisterClass<regTypes, alignment, regList> {
  let Size = size;
}

// Register class with allocation priority and size
// PPCRegisterClassWithPriority is a PPCRegisterClass that sets
// AllocationPriority, GlobalPriority and Size. Its only users are the MMA
// classes ACCRC, UACCRC and VSRpRC in PPCRegisterInfoMMA.td.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 3.3.1 General-Purpose Registers (GPRs), page 3-14, PDF p. 70
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=70
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 3.3.1 General purpose registers (GPRs), page 56, PDF p. 56
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=56
//   Neither page defines allocation priority. Neither manual describes the
//   MMA accumulators that use this class.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//   The second RM0004 copy in the submodule has the same SHA-256.
//
// Applicability:
//   LLVM PowerPC TableGen. Used only by Power10 MMA classes; no e200 core
//   has MMA, so no e200 code path reaches it.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   N/A - No e200 behavior depends on this class.
//
// Verification:
//   No test names this class. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
class PPCRegisterClassWithPriority<list<ValueType> regTypes, int alignment,
                                   dag regList, int allocPriority,
                                   bit globalPriority, int size>
  : PPCRegisterClass<regTypes, alignment, regList> {
  let AllocationPriority = allocPriority;
  let GlobalPriority = globalPriority;
  let Size = size;
}

// GPR-style register class with alternative orders for different ABIs
// Merged PPCRegisterClassWithAltOrders into this class since it was only used
// here. altOrder3 is the order for VLE code.
// PPCGPRRegisterClass gives a GPR class three alternative allocation
// orders. AltOrderSelect returns PPCSubtarget::getGPRAllocationOrderIdx():
// 1 for 64-bit ELF, 2 for AIX, 3 (altOrder3) when the subtarget has VLE,
// 0 (the default member order) otherwise. GPRC, GPRC_NOR0, G8RC and
// G8RC_NOX0 use it. The selection does not test optsize or minsize.
//
// Requirements:
//   SRS098 (Register preference for 16-bit forms), already linked by the
//   Implements line below. This comment does not change that link.
//   Scope difference recorded as DRD-PPCREGISTERCLASSES-TD-001: SRS098
//   applies when optimising for size; the code selects altOrder3 for
//   every VLE subtarget.
//
// References:
//   NXP/Freescale: VLEPEM, Rev. 0, 07/2007, Freescale Semiconductor
//     e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf
//     Section 2.2.1 Overview, page 2-3, PDF p. 23
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Programming%20Environments%20Manual%20%5BVLEPEM%5D.pdf#page=23
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 3.3.1 General-Purpose Registers (GPRs), page 3-14, PDF p. 70
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=70
//   STMicroelectronics: UM0438, Rev 1, July 2007
//     e200_references/instructions/Variable-Length Encoding Extension Programming Interface Manual [UM0438].pdf
//     Section 3 Instruction set, page 20, PDF p. 20
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Variable-Length%20Encoding%20Extension%20Programming%20Interface%20Manual%20%5BUM0438%5D.pdf#page=20
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 3.3.1 General purpose registers (GPRs), page 56, PDF p. 56
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=56
//   VLEPEM 2.2.1 and UM0438 3 both state that most 16-bit VLE
//   instructions address only GPR0-GPR7 and GPR24-GPR31. EREF 3.3.1 and
//   RM0004 3.3.1 define the 32 GPRs. No page defines allocation orders.
//   SSS 2.1 has not admitted RM0004 or UM0438 (execution plan, Conflicts).
//
// Applicability:
//   Every VLE subtarget (e200z0 through e200z7 cores with +vle), 32-bit
//   EABI. 64-bit ELF and AIX take precedence in the selector; no e200
//   target is either.
//
// Errata:
//   NOT_ASSESSED
//
// Reference Assessment:
//   DUAL_PARTIAL - Both manufacturers state the same 16-bit GPR subset that
//   motivates altOrder3. Neither defines the LLVM allocation order or the
//   selector index, which are implementation-derived.
//
// Verification:
//   llvm/test/CodeGen/PowerPC/vle/regalloc-hints.ll has a NOHINT run
//   (-ppc-vle-regalloc-hints=false) that observes the VLE order. It has no
// Records the e200 behavior covered by PPCRegisterClasses.
// [Req: SRS098]
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// [Req: SRS098]

// RM0004 3.3.1 define the 32 GPRs. No page defines allocation orders.
class PPCGPRRegisterClass<list<ValueType> regTypes, int alignment, dag regList,
                          dag altOrder1, dag altOrder2, dag altOrder3>
  : PPCRegisterClass<regTypes, alignment, regList> {
  let AltOrders = [altOrder1, altOrder2, altOrder3];
  let AltOrderSelect = [{
    return MF.getSubtarget<PPCSubtarget>().getGPRAllocationOrderIdx();
  }];
}

//===----------------------------------------------------------------------===//
// Classes for Generating RegisterOperand for Existing RegisterClass
//===----------------------------------------------------------------------===//

// Creates a RegisterOperand for an already-defined RegisterClass, assuming the
// AsmOperandClass already exists with the standard naming convention:
//    (PPCReg<regClassName>AsmOperand).
// Usage: def spe4rc : PPCRegOperandOnly<"GPRC">;
//   Creates: spe4rc RegisterOperand wrapping GPRC, using PPCRegGPRCAsmOperand.
// PPCRegOperandOnly makes a RegisterOperand for an existing register
// class and reuses that class's PPCReg<Name>AsmOperand parser class. Its
// one user is spe4rc, the SPE operand that wraps GPRC.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 5.2 Instruction Fields, Table 5-2, page 5-4, PDF p. 318
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=318
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 7.2 Instruction fields, Table 196, page 336, PDF p. 336
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=336
//   Neither page defines LLVM RegisterOperand or AsmOperandClass
//   records. They define the GPR fields (rA, rB, rD, rS) that
//   instruction operands name.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//
// Applicability:
//   LLVM PowerPC TableGen. Reached on e200 through spe4rc (SPE
//   instructions in PPCInstrSPE.td).
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
//   not from either manual.
//
// Verification:
//   No test names this class. SPE MC tests (for example
//   llvm/test/MC/PowerPC/e200z4251n3-efp.s) parse operands through spe4rc.
//   Not run in this commit. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
class PPCRegOperandOnly<string regClassName>
  : RegisterOperand<!cast<RegisterClass>(regClassName)> {
  let ParserMatchClass =
        !cast<AsmOperandClass>(!strconcat("PPCReg", regClassName, "AsmOperand"));
}

// Multiclass that generates both the AsmOperandClass and RegisterOperand for an
// already-defined RegisterClass. This eliminates the repetitive pattern of
// manually defining these for each register class.
//
// Usage examples:
//   defm GPRC : PPCRegOperand<"isRegNumber">;
//     Creates: PPCRegGPRCAsmOperand and gprc (lowercase of GPRC)
//   defm FpRC : PPCRegOperand<"isEvenRegNumber", "fpairrc">;
//     Creates: PPCRegFpRCAsmOperand and fpairrc (custom name)
//
// The NAME in the defm statement  match the RegisterClass name.
// PPCRegOperand is instantiated with defm under a register class name. It
// makes the PPCReg<NAME>AsmOperand parser class with the given predicate
// method, and a RegisterOperand named operandName or lower-case NAME.
// PPCRegisterInfo.td instantiates it for GPRC, GPRC_NOR0, SPERC,
// SPERC_NOR0, CRBITRC, CRRC and the other classes.
//
// Requirements:
//   N/A - Internal LLVM implementation detail.
//   Does not independently define processor behavior.
//
// References:
//   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
//     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
//     Section 5.2 Instruction Fields, Table 5-2, page 5-4, PDF p. 318
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=318
//   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
//     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
//     Section 7.2 Instruction fields, Table 196, page 336, PDF p. 336
//     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=336
//   Neither page defines LLVM RegisterOperand or AsmOperandClass
//   records. They define the GPR fields (rA, rB, rD, rS) that
//   instruction operands name.
//   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
//
// Applicability:
//   LLVM PowerPC TableGen and the PowerPC asm parser, every subtarget.
//
// Errata:
//   N/A
//
// Reference Assessment:
//   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
//   not from either manual.
//
// Verification:
//   No test names this multiclass. llvm/test/MC/PowerPC/e200z4251n3-registers.s
//   and other MC tests parse register operands through its records. Not
//   run in this commit. Verification gap.
//
// Functional Safety:
//   Objective: ASIL-D / SIL 4 tool qualification support.
//   Evidence: Configuration management of an LLVM implementation detail.
//   Review: Independent review not performed.
// The NAME in the defm statement  match the RegisterClass name.
multiclass PPCRegOperand<string predicate, string operandName = ""> {
  // Define the AsmOperandClass.
  // Defines PPCReg<NAME>AsmOperand, the asm parser class. Name is
  // Reg<NAME>; PredicateMethod is the predicate argument (for example
  // isRegNumber, isRegNumberNZ, isCRBitNumber), which PPCAsmParser calls to
  // accept a parsed register.
  //
  // Requirements:
  //   N/A - Internal LLVM implementation detail.
  //   Does not independently define processor behavior.
  //
  // References:
  //   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
  //     Section 5.2 Instruction Fields, Table 5-2, page 5-4, PDF p. 318
  //     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=318
  //   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
  //     Section 7.2 Instruction fields, Table 196, page 336, PDF p. 336
  //     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=336
  //   Neither page defines LLVM RegisterOperand or AsmOperandClass
  //   records. They define the GPR fields (rA, rB, rD, rS) that
  //   instruction operands name.
  //   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
  //
  // Applicability:
  //   LLVM PowerPC asm parser, every subtarget.
  //
  // Errata:
  //   N/A
  //
  // Reference Assessment:
  //   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
  //   not from either manual.
  //
  // Verification:
  //   No test names this record. Verification gap.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Configuration management of an LLVM implementation detail.
  //   Review: Independent review not performed.
  // Define the AsmOperandClass.
  def "PPCReg"#NAME#"AsmOperand" : AsmOperandClass {
    let Name = "Reg"#NAME;
    let PredicateMethod = predicate;
  }

  // Define the RegisterOperand with custom name if provided,
  // otherwise use lowercase of NAME.
  // Defines the RegisterOperand for class NAME, named operandName when
  // given and lower-case NAME otherwise (gprc, sperc, crbitrc, fpairrc).
  // Its ParserMatchClass is PPCReg<NAME>AsmOperand. Instruction
  // definitions use these operands for the rA, rB, rD and rS fields.
  //
  // Requirements:
  //   N/A - Internal LLVM implementation detail.
  //   Does not independently define processor behavior.
  //
  // References:
  //   NXP/Freescale: EREF 2.0, Rev. 0, 09/2011, Freescale Semiconductor
  //     e200_references/instructions/EREF 2.0 Programmer's Reference Manual for Freescale Power Architecture Processors [EREFRM].pdf
  //     Section 5.2 Instruction Fields, Table 5-2, page 5-4, PDF p. 318
  //     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/EREF%202.0%20Programmer's%20Reference%20Manual%20for%20Freescale%20Power%20Architecture%20Processors%20%5BEREFRM%5D.pdf#page=318
  //   STMicroelectronics: RM0004, DocID13694 Rev 2, May 2015
  //     e200_references/instructions/Programmer's Reference Manual for Book E Processors [RM0004].pdf
  //     Section 7.2 Instruction fields, Table 196, page 336, PDF p. 336
  //     https://github.com/dapperfu/e200_references/blob/7855265b0cd862649fb0209365733d0e4d4dcba9/instructions/Programmer's%20Reference%20Manual%20for%20Book%20E%20Processors%20%5BRM0004%5D.pdf#page=336
  //   Neither page defines LLVM RegisterOperand or AsmOperandClass
  //   records. They define the GPR fields (rA, rB, rD, rS) that
  //   instruction operands name.
  //   SSS 2.1 has not admitted RM0004 (execution plan, Conflicts).
  //
  // Applicability:
  //   LLVM PowerPC TableGen, every subtarget.
  //
  // Errata:
  //   N/A
  //
  // Reference Assessment:
  //   IMPLEMENTATION_DERIVED - The behavior comes from LLVM TableGen,
  //   not from either manual.
  //
  // Verification:
  //   No test names this record. MC tests parse operands through it. Not
  //   run in this commit. Verification gap.
  //
  // Functional Safety:
  //   Objective: ASIL-D / SIL 4 tool qualification support.
  //   Evidence: Configuration management of an LLVM implementation detail.
  //   Review: Independent review not performed.
  def !if(!eq(operandName, ""), !tolower(NAME), operandName)
    : RegisterOperand<!cast<RegisterClass>(NAME)> {
    let ParserMatchClass = !cast<AsmOperandClass>("PPCReg"#NAME#"AsmOperand");
  }
}
