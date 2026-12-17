// Purpose: Select the VLE load and store encodings from the local VLE manual.
// Rationale: Those encodings differ from the classic D-form opcodes, and a VLE page cannot execute the classic ones.
// Assumptions: D-form fields are OPCD, rD or rS, rA, and a signed 16-bit displacement, as Appendix A describes for forms shared with the EREF.
// Constraints: The patterns apply only when the subtarget has VLE. Other PowerPC processors keep the classic patterns.
// Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix B
// Reference: [Req: SRS061], plans/2026-12-10_open-code-requirements.md
// Purpose: Keep VLE loads and stores out of the classic decoder table.
// Rationale: e_lbz and addic share a primary opcode, so one decoder namespace cannot hold both.
// Assumptions: The assembler still matches these mnemonics from HasVLE.
// Constraints: The disassembler consults this table when the processor has VLE. A miss on primary opcodes 12, 13, 14, and 20 through 23 does not fall through to the classic table.
// Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix B
// Reference: Req: SRS049, plans/20261210_211726_vle-decode-split.md
// Reference: Req: SRS061, plans/20261210_211726_vle-decode-split.md
/*
 * Purpose: Give every remaining e_ and se_ encoding one instruction the assembler, disassembler, and printer share.
 * Rationale: VLEPEM Appendix A uses field layouts the classic D-form class does not describe, including 16-bit instructions.
 * Assumptions: PPCInstrVLEGen.td is produced by tools/e200/gen_vle_td.py from vle_opcodes.tsv. Register classes and the classic immediate classes already exist.
 * Constraints: The seven D-form loads and stores stay above the include and keep their selection patterns. New instructions have empty patterns. A 16-bit instruction is Size 2.
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A and Appendix B
 * Reference: Req: SRS031, SRS049, SRS050, plans/20261210_213234_e200-all-llvm-tools.md
 */
class VLE32<bits<6> opcode, dag OOL, dag IOL, string asmstr, InstrItinClass itin>
  : I<opcode, OOL, IOL, asmstr, itin> {
  let Pattern = [];
  // Purpose: Mark every generated 32-bit VLE encoding.
  // Rationale: The conversion pass skips an instruction whose VLE bit is set.
  // Assumptions: Class I defines the VLE field as TSFlags bit 11.
  // Constraints: This class does not cover the seven hand-written D-form loads and stores.
  // Reference: plans/20261216_224711_vle-r1-store-update.md
  // Reference: Req: SRS061, SRS073
  let VLE = 1;
}

class VLE16<dag OOL, dag IOL, string asmstr, InstrItinClass itin>
    : Instruction {
  field bits<16> Inst;
  let Size = 2;
  let Namespace = "PPC";
  let OutOperandList = OOL;
  let InOperandList = IOL;
  let AsmString = asmstr;
  let Itinerary = itin;
  let Pattern = [];

  bits<1> PPC970_First = 0;
  bits<1> PPC970_Single = 0;
  bits<1> PPC970_Cracked = 0;
  bits<3> PPC970_Unit = 0;
  let TSFlags{0} = PPC970_First;
  let TSFlags{1} = PPC970_Single;
  let TSFlags{2} = PPC970_Cracked;
  let TSFlags{5...3} = PPC970_Unit;
  bits<1> XFormMemOp = 0;
  let TSFlags{6} = XFormMemOp;
  bits<1> Prefixed = 0;
  let TSFlags{7} = Prefixed;
  bits<1> SExt32To64 = 0;
  let TSFlags{8} = SExt32To64;
  bits<1> ZExt32To64 = 0;
  let TSFlags{9} = ZExt32To64;
  bits<1> MemriOp = 0;
  let TSFlags{10} = MemriOp;
  // Purpose: Mark every 16-bit se_ encoding.
  // Rationale: VLE16 does not inherit class I, so it has to write TSFlags bit 11 itself.
  // Assumptions: PPCII::VLE is that bit. A shared Book E instruction does not use this class.
  // Constraints: The rest of the flag layout matches class I through bit 10.
  // Reference: plans/20261216_224711_vle-r1-store-update.md
  // Reference: Req: SRS073
  bits<1> VLE = 1;
  let TSFlags{11} = VLE;
}

def S8Imm : ImmediateAsmOperand<"isSImm<8>">;
defm s8imm : SignedImmediate<i32, [{ return isInt<8>(Imm); }],
                             NOOP_SDNodeXForm, "S8Imm", 8>;
def S20Imm : ImmediateAsmOperand<"isSImm<20>">;
defm s20imm : SignedImmediate<i32, [{ return isInt<20>(Imm); }],
                              NOOP_SDNodeXForm, "S20Imm", 20>;

def PPCVLEImm16AsmOperand : ImmediateAsmOperand<"isVLEImm16">;
def vlesplit16a : Operand<i32> {
  let PrintMethod = "printS16ImmOperand";
  let DecoderMethod = "decodeSImmOperand<16>";
  let EncoderMethod = "getVLESplit16Encoding<PPC::fixup_ppc_vle_split16a>";
  let ParserMatchClass = PPCVLEImm16AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}
def vlesplit16a_u : Operand<i32> {
  let PrintMethod = "printU16ImmOperand";
  let DecoderMethod = "decodeUImmOperand<16>";
  let EncoderMethod = "getVLESplit16Encoding<PPC::fixup_ppc_vle_split16a>";
  let ParserMatchClass = PPCVLEImm16AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}
def vlesplit16d : Operand<i32> {
  let PrintMethod = "printS16ImmOperand";
  let DecoderMethod = "decodeSImmOperand<16>";
  let EncoderMethod = "getVLESplit16Encoding<PPC::fixup_ppc_vle_split16d>";
  let ParserMatchClass = PPCVLEImm16AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}
def vlesplit16d_u : Operand<i32> {
  let PrintMethod = "printU16ImmOperand";
  let DecoderMethod = "decodeUImmOperand<16>";
  let EncoderMethod = "getVLESplit16Encoding<PPC::fixup_ppc_vle_split16d>";
  let ParserMatchClass = PPCVLEImm16AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}

def PPCSCI8AsmOperand : ImmediateAsmOperand<"isSCI8">;
def vlesci8 : Operand<i32> {
  let PrintMethod = "printS32ImmOperand";
  let DecoderMethod = "decodeSCI8Operand";
  let EncoderMethod = "getSCI8Encoding";
  let ParserMatchClass = PPCSCI8AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}
def PPCOIM5AsmOperand : ImmediateAsmOperand<"isOIM5">;
def vleoim5 : Operand<i32> {
  let PrintMethod = "printUImmOperand<6>";
  let DecoderMethod = "decodeOIM5Operand";
  let EncoderMethod = "getOIM5Encoding";
  let ParserMatchClass = PPCOIM5AsmOperand;
  let OperandType = "OPERAND_IMMEDIATE";
}
def SD4ByteAsm : ImmediateAsmOperand<"isSD4Byte">;
def sd4byte : Operand<i32> {
  let PrintMethod = "printUImmOperand<4>";
  let DecoderMethod = "decodeSD4Operand<0>";
  let EncoderMethod = "getSD4Encoding<0>";
  let ParserMatchClass = SD4ByteAsm;
  let OperandType = "OPERAND_IMMEDIATE";
}
def SD4HalfAsm : ImmediateAsmOperand<"isSD4Half">;
def sd4half : Operand<i32> {
  let PrintMethod = "printUImmOperand<5>";
  let DecoderMethod = "decodeSD4Operand<1>";
  let EncoderMethod = "getSD4Encoding<1>";
  let ParserMatchClass = SD4HalfAsm;
  let OperandType = "OPERAND_IMMEDIATE";
}
def SD4WordAsm : ImmediateAsmOperand<"isSD4Word">;
def sd4word : Operand<i32> {
  let PrintMethod = "printUImmOperand<6>";
  let DecoderMethod = "decodeSD4Operand<2>";
  let EncoderMethod = "getSD4Encoding<2>";
  let ParserMatchClass = SD4WordAsm;
  let OperandType = "OPERAND_IMMEDIATE";
}

def PPCVLERegAsmOperand : AsmOperandClass {
  let Name = "VLEReg";
  let PredicateMethod = "isVLERegNumber";
  let RenderMethod = "addVLERegOperands";
  let SuperClasses = [PPCRegGPRCAsmOperand];
}
def vlerx : RegisterOperand<GPRC> {
  let ParserMatchClass = PPCVLERegAsmOperand;
  let EncoderMethod = "getVLERegEncoding";
  let DecoderMethod = "decodeVLERegOperand";
}
def PPCVLEAltRegAsmOperand : AsmOperandClass {
  let Name = "VLEAltReg";
  let PredicateMethod = "isVLEAltRegNumber";
  let RenderMethod = "addVLERegOperands";
  let SuperClasses = [PPCRegGPRCAsmOperand];
}
def vleary : RegisterOperand<GPRC> {
  let ParserMatchClass = PPCVLEAltRegAsmOperand;
  let EncoderMethod = "getVLEAltRegEncoding";
  let DecoderMethod = "decodeVLEAltRegOperand";
}

def PPCVLEBr24AsmOperand : AsmOperandClass {
  let Name = "VLEBr24";
  let PredicateMethod = "isVLEBr24";
  let RenderMethod = "addVLEBranchTargetOperands";
}
def vlebr24 : Operand<OtherVT> {
  let PrintMethod = "printVLEBranchOperand";
  let EncoderMethod = "getVLEBrEncoding<PPC::fixup_ppc_vle_br24>";
  let DecoderMethod = "decodeVLEBrTarget<24>";
  let ParserMatchClass = PPCVLEBr24AsmOperand;
  let OperandType = "OPERAND_PCREL";
}
def PPCVLEBr15AsmOperand : AsmOperandClass {
  let Name = "VLEBr15";
  let PredicateMethod = "isVLEBr15";
  let RenderMethod = "addVLEBranchTargetOperands";
  let SuperClasses = [PPCVLEBr24AsmOperand];
}
def vlebr15 : Operand<OtherVT> {
  let PrintMethod = "printVLEBranchOperand";
  let EncoderMethod = "getVLEBrEncoding<PPC::fixup_ppc_vle_br15>";
  let DecoderMethod = "decodeVLEBrTarget<15>";
  let ParserMatchClass = PPCVLEBr15AsmOperand;
  let OperandType = "OPERAND_PCREL";
}
def PPCVLEBr8AsmOperand : AsmOperandClass {
  let Name = "VLEBr8";
  let PredicateMethod = "isVLEBr8";
  let RenderMethod = "addVLEBranchTargetOperands";
  let SuperClasses = [PPCVLEBr15AsmOperand];
}
def vlebr8 : Operand<OtherVT> {
  let PrintMethod = "printVLEBranchOperand";
  let EncoderMethod = "getVLEBrEncoding<PPC::fixup_ppc_vle_br8>";
  let DecoderMethod = "decodeVLEBrTarget<8>";
  let ParserMatchClass = PPCVLEBr8AsmOperand;
  let OperandType = "OPERAND_PCREL";
}

def memri8 : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops s8imm:$imm, gprc:$reg);
  let OperandType = "OPERAND_MEMORY";
}
def memsd4b : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops sd4byte:$imm, vlerx:$reg);
  let OperandType = "OPERAND_MEMORY";
}
def memsd4h : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops sd4half:$imm, vlerx:$reg);
  let OperandType = "OPERAND_MEMORY";
}
def memsd4w : Operand<iPTR> {
  let PrintMethod = "printMemRegImm";
  let MIOperandInfo = (ops sd4word:$imm, vlerx:$reg);
  let OperandType = "OPERAND_MEMORY";
}

let DecoderNamespace = "VLE", Predicates = [HasVLE], AddedComplexity = 20 in {
// Purpose: Mark the hand-written D-form VLE loads and stores.
// Rationale: These seven inherit DForm_1, not VLE32, so the VLE32 class bit does not cover them.
// Assumptions: The surrounding let already limits them to a VLE subtarget.
// Constraints: The include of PPCInstrVLEGen.td stays outside this let, because VLE16 has its own flag field.
// Reference: plans/20261216_224711_vle-r1-store-update.md
// Reference: Req: SRS061, SRS073
let VLE = 1 in {
def E_LBZ : DForm_1<12, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lbz $RST, $addr", IIC_LdStLoad,
                    [(set i32:$RST, (zextloadi8 DForm:$addr))]>;
def E_LHA : DForm_1<14, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lha $RST, $addr", IIC_LdStLHA,
                    [(set i32:$RST, (sextloadi16 DForm:$addr))]>;
def E_LWZ : DForm_1<20, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lwz $RST, $addr", IIC_LdStLoad,
                    [(set i32:$RST, (load DForm:$addr))]>;
def E_LHZ : DForm_1<22, (outs gprc:$RST), (ins (memri $D, $RA):$addr),
                    "e_lhz $RST, $addr", IIC_LdStLoad,
                    [(set i32:$RST, (zextloadi16 DForm:$addr))]>;
def E_STB : DForm_1<13, (outs), (ins gprc:$RST, (memri $D, $RA):$dst),
                    "e_stb $RST, $dst", IIC_LdStStore,
                    [(truncstorei8 i32:$RST, DForm:$dst)]>;
def E_STW : DForm_1<21, (outs), (ins gprc:$RST, (memri $D, $RA):$dst),
                    "e_stw $RST, $dst", IIC_LdStStore,
                    [(store i32:$RST, DForm:$dst)]>;
def E_STH : DForm_1<23, (outs), (ins gprc:$RST, (memri $D, $RA):$dst),
                    "e_sth $RST, $dst", IIC_LdStStore,
                    [(truncstorei16 i32:$RST, DForm:$dst)]>;
} // VLE = 1
include "PPCInstrVLEGen.td"

/*
 * Purpose: Encode the control dependency that a compare-and-isync fence uses.
 * Rationale: e_bc is a terminator. The fence branches to the next instruction and then executes se_isync, so the branch cannot end the block.
 * Assumptions: The bit layout matches e_bc. The displacement counts halfwords.
 * Constraints: Code generation only. The disassembler keeps the single e_bc entry.
 * Reference: Req: SRS063, SRS073, plans/20261216_224711_vle-r1-store-update.md
 * Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2, Table 2-5
 */
def E_CTRL_DEP : VLE32<30, (outs), (ins u2imm:$BO, u4imm:$BI, vlebr15:$BD),
                       "e_bc $BO, $BI, $BD", IIC_BrB> {
  bits<2> BO;
  bits<4> BI;
  bits<15> BD;
  bits<4> Fixed0 = 8;
  let Inst{6...9} = Fixed0;
  let Inst{31} = 0;
  let Inst{10...11} = BO;
  let Inst{12...15} = BI;
  let Inst{16...30} = BD;
  let isCodeGenOnly = 1;
  let hasSideEffects = 1;
}

// Purpose: Encode the EB696 volatile-register load and store instructions.
// Rationale: Those ten mnemonics are not in the VLEPEM opcode table. Table 2 prints the primary opcode, the register-set field, the base, the extended opcode, and D8.
// Assumptions: Assembly syntax is D8(RA), as section 5 prints it. rA of 0 means the displacement alone, which the processor does and this description does not model beyond the encoding.
// Constraints: No selection pattern. The register-set field is fixed. A row without those bits is not added.
// Reference: e200_references/instructions/New VLE Instructions for Improving Interrupt Handler Efficiency [EB696].pdf, Table 2 and section 5
// Reference: Req: SRS031, SRS049, plans/20261210_213234_e200-all-llvm-tools.md
def E_LDMVGPRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_ldmvgprw $addr", IIC_LdStLoad> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 0;
  bits<8> XO = 16;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_STMVGPRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_stmvgprw $addr", IIC_LdStStore> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 0;
  bits<8> XO = 17;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_LDMVSPRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_ldmvsprw $addr", IIC_LdStLoad> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 1;
  bits<8> XO = 16;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_STMVSPRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_stmvsprw $addr", IIC_LdStStore> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 1;
  bits<8> XO = 17;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_LDMVSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_ldmvsrrw $addr", IIC_LdStLoad> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 4;
  bits<8> XO = 16;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_STMVSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                       "e_stmvsrrw $addr", IIC_LdStStore> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 4;
  bits<8> XO = 17;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_LDMVCSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                        "e_ldmvcsrrw $addr", IIC_LdStLoad> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 5;
  bits<8> XO = 16;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_STMVCSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                        "e_stmvcsrrw $addr", IIC_LdStStore> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 5;
  bits<8> XO = 17;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_LDMVDSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                        "e_ldmvdsrrw $addr", IIC_LdStLoad> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 6;
  bits<8> XO = 16;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_STMVDSRRW : VLE32<6, (outs), (ins (memri8 $D, $RA):$addr),
                        "e_stmvdsrrw $addr", IIC_LdStStore> {
  bits<5> RA;
  bits<8> D;
  bits<5> Set = 6;
  bits<8> XO = 17;
  let Inst{6...10} = Set;
  let Inst{11...15} = RA;
  let Inst{16...23} = XO;
  let Inst{24...31} = D;
  let MemriOp = 1;
  let mayStore = 1;
}
}
