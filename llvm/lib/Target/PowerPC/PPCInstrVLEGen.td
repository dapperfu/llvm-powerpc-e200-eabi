// Purpose: Describe every e_ and se_ encoding from VLEPEM except the seven D-form loads and stores.
// Rationale: The assembler, disassembler, and printer include this fragment from PPCInstrVLE.td so they share one decoder namespace.
// Assumptions: Field positions are Appendix A. The surrounding let sets DecoderNamespace VLE and Predicates HasVLE. VLE32 and VLE16 are defined by the including file.
// Constraints: Patterns are empty. A row that is not e_ or se_ is not in this file. The duplicate e_or2is row is not in this file.
// Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A and Appendix B
// Reference: Req: SRS031, SRS049, SRS050, plans/20261210_213234_e200-all-llvm-tools.md

def E_ADD16I : VLE32<7, (outs gprc:$RD), (ins gprc:$RA, s16imm:$SI), "e_add16i $RD, $RA, $SI", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<16> SI;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{16...31} = SI;
}
def E_ADD2I_rec : VLE32<28, (outs gprc:$RA), (ins vlesplit16d:$SI), "e_add2i. $RA, $SI", IIC_IntGeneral> {
  bits<5> RA;
  bits<16> SI;
  bits<5> Fixed0 = 17;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = SI{15...11};
  let Inst{21...31} = SI{10...0};
}
def E_ADD2IS : VLE32<28, (outs gprc:$RA), (ins vlesplit16d:$SI), "e_add2is $RA, $SI", IIC_IntGeneral> {
  bits<5> RA;
  bits<16> SI;
  bits<5> Fixed0 = 18;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = SI{15...11};
  let Inst{21...31} = SI{10...0};
}
def E_ADDI : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_addi $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 16;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_ADDI_rec : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_addi. $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 17;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_ADDIC : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_addic $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 18;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_ADDIC_rec : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_addic. $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 19;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_AND2I_rec : VLE32<28, (outs gprc:$RD), (ins vlesplit16a_u:$UI), "e_and2i. $RD, $UI", IIC_IntGeneral> {
  bits<5> RD;
  bits<16> UI;
  bits<5> Fixed0 = 25;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_AND2IS_rec : VLE32<28, (outs gprc:$RD), (ins vlesplit16a_u:$UI), "e_and2is. $RD, $UI", IIC_IntGeneral> {
  bits<5> RD;
  bits<16> UI;
  bits<5> Fixed0 = 29;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_ANDI : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_andi $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 24;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_ANDI_rec : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_andi. $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 25;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_B : VLE32<30, (outs ), (ins vlebr24:$BD), "e_b $BD", IIC_BrB> {
  bits<24> BD;
  let Inst{6} = 0;
  let Inst{31} = 0;
  let Inst{7...30} = BD;
  let isBranch = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def E_BL : VLE32<30, (outs ), (ins vlebr24:$BD), "e_bl $BD", IIC_BrB> {
  bits<24> BD;
  let Inst{6} = 0;
  let Inst{31} = 1;
  let Inst{7...30} = BD;
  let isCall = 1;
  let isBranch = 1;
}
def E_BC : VLE32<30, (outs ), (ins u2imm:$BO, u4imm:$BI, vlebr15:$BD), "e_bc $BO, $BI, $BD", IIC_BrB> {
  bits<2> BO;
  bits<4> BI;
  bits<15> BD;
  bits<4> Fixed0 = 8;
  let Inst{6...9} = Fixed0;
  let Inst{31} = 0;
  let Inst{10...11} = BO;
  let Inst{12...15} = BI;
  let Inst{16...30} = BD;
  let isBranch = 1;
  let isTerminator = 1;
}
def E_BCL : VLE32<30, (outs ), (ins u2imm:$BO, u4imm:$BI, vlebr15:$BD), "e_bcl $BO, $BI, $BD", IIC_BrB> {
  bits<2> BO;
  bits<4> BI;
  bits<15> BD;
  bits<4> Fixed0 = 8;
  let Inst{6...9} = Fixed0;
  let Inst{31} = 1;
  let Inst{10...11} = BO;
  let Inst{12...15} = BI;
  let Inst{16...30} = BD;
  let isCall = 1;
  let isBranch = 1;
}
def E_CMP16I : VLE32<28, (outs ), (ins gprc:$RA, vlesplit16d:$SI), "e_cmp16i $RA, $SI", IIC_BrCR> {
  bits<5> RA;
  bits<16> SI;
  bits<5> Fixed0 = 19;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = SI{15...11};
  let Inst{21...31} = SI{10...0};
}
def E_CMPH16I : VLE32<28, (outs ), (ins gprc:$RA, vlesplit16d:$SI), "e_cmph16i $RA, $SI", IIC_BrCR> {
  bits<5> RA;
  bits<16> SI;
  bits<5> Fixed0 = 22;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = SI{15...11};
  let Inst{21...31} = SI{10...0};
}
def E_CMPH : VLE32<31, (outs crrc:$CRD), (ins gprc:$RA, gprc:$RB), "e_cmph $CRD, $RA, $RB", IIC_BrCR> {
  bits<3> CRD;
  bits<5> RA;
  bits<5> RB;
  bits<2> Fixed0 = 0;
  let Inst{9...10} = Fixed0;
  bits<11> Fixed1 = 28;
  let Inst{21...31} = Fixed1;
  let Inst{6...8} = CRD;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
}
def E_CMPHL16I : VLE32<28, (outs ), (ins gprc:$RA, vlesplit16d_u:$UI), "e_cmphl16i $RA, $UI", IIC_BrCR> {
  bits<5> RA;
  bits<16> UI;
  bits<5> Fixed0 = 23;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_CMPHL : VLE32<31, (outs crrc:$CRD), (ins gprc:$RA, gprc:$RB), "e_cmphl $CRD, $RA, $RB", IIC_BrCR> {
  bits<3> CRD;
  bits<5> RA;
  bits<5> RB;
  bits<2> Fixed0 = 0;
  let Inst{9...10} = Fixed0;
  bits<11> Fixed1 = 92;
  let Inst{21...31} = Fixed1;
  let Inst{6...8} = CRD;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
}
def E_CMPI : VLE32<6, (outs ), (ins u2imm:$BF, gprc:$RA, vlesci8:$IMM), "e_cmpi $BF, $RA, $IMM", IIC_BrCR> {
  bits<2> BF;
  bits<5> RA;
  bits<11> IMM;
  bits<3> Fixed0 = 0;
  let Inst{6...8} = Fixed0;
  bits<5> Fixed1 = 21;
  let Inst{16...20} = Fixed1;
  let Inst{9...10} = BF;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_CMPL16I : VLE32<28, (outs ), (ins gprc:$RA, vlesplit16d_u:$UI), "e_cmpl16i $RA, $UI", IIC_BrCR> {
  bits<5> RA;
  bits<16> UI;
  bits<5> Fixed0 = 21;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_CMPLI : VLE32<6, (outs ), (ins u2imm:$BF, gprc:$RA, vlesci8:$IMM), "e_cmpli $BF, $RA, $IMM", IIC_BrCR> {
  bits<2> BF;
  bits<5> RA;
  bits<11> IMM;
  bits<3> Fixed0 = 1;
  let Inst{6...8} = Fixed0;
  bits<5> Fixed1 = 21;
  let Inst{16...20} = Fixed1;
  let Inst{9...10} = BF;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_CRAND : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crand $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 514;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CRANDC : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crandc $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 258;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CREQV : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_creqv $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 578;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CRNAND : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crnand $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 450;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CRNOR : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crnor $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 66;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CROR : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_cror $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 898;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CRORC : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crorc $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 834;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_CRXOR : VLE32<31, (outs crbitrc:$CRBD), (ins crbitrc:$CRBA, crbitrc:$CRBB), "e_crxor $CRBD, $CRBA, $CRBB", IIC_BrCR> {
  bits<5> CRBD;
  bits<5> CRBA;
  bits<5> CRBB;
  bits<11> Fixed0 = 386;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = CRBD;
  let Inst{11...15} = CRBA;
  let Inst{16...20} = CRBB;
}
def E_LBZU : VLE32<6, (outs gprc:$RD, ptr_rc_nor0:$ea_result), (ins (memri8 $D, $RA):$addr), "e_lbzu $RD, $addr", IIC_LdStLoad>, RegConstraint<"$addr.reg = $ea_result"> {
  bits<5> RD;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 0;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_LHAU : VLE32<6, (outs gprc:$RD, ptr_rc_nor0:$ea_result), (ins (memri8 $D, $RA):$addr), "e_lhau $RD, $addr", IIC_LdStLoad>, RegConstraint<"$addr.reg = $ea_result"> {
  bits<5> RD;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 3;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_LHZU : VLE32<6, (outs gprc:$RD, ptr_rc_nor0:$ea_result), (ins (memri8 $D, $RA):$addr), "e_lhzu $RD, $addr", IIC_LdStLoad>, RegConstraint<"$addr.reg = $ea_result"> {
  bits<5> RD;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 1;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_LI : VLE32<28, (outs gprc:$RD), (ins s20imm:$LI), "e_li $RD, $LI", IIC_IntGeneral> {
  bits<5> RD;
  bits<20> LI;
  let Inst{16} = 0;
  let Inst{6...10} = RD;
  let Inst{17...20} = LI{19...16};
  let Inst{11...15} = LI{15...11};
  let Inst{21...31} = LI{10...0};
}
def E_LIS : VLE32<28, (outs gprc:$RD), (ins vlesplit16a_u:$UI), "e_lis $RD, $UI", IIC_IntGeneral> {
  bits<5> RD;
  bits<16> UI;
  bits<5> Fixed0 = 28;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_LMW : VLE32<6, (outs gprc:$RD), (ins (memri8 $D, $RA):$addr), "e_lmw $RD, $addr", IIC_LdStLoad> {
  bits<5> RD;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 8;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_LWZU : VLE32<6, (outs gprc:$RD, ptr_rc_nor0:$ea_result), (ins (memri8 $D, $RA):$addr), "e_lwzu $RD, $addr", IIC_LdStLoad>, RegConstraint<"$addr.reg = $ea_result"> {
  bits<5> RD;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 2;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayLoad = 1;
}
def E_MCRF : VLE32<31, (outs crrc:$CRD), (ins crrc:$CRS), "e_mcrf $CRD, $CRS", IIC_BrCR> {
  bits<3> CRD;
  bits<3> CRS;
  bits<2> Fixed0 = 0;
  let Inst{9...10} = Fixed0;
  bits<18> Fixed1 = 32;
  let Inst{14...31} = Fixed1;
  let Inst{6...8} = CRD;
  let Inst{11...13} = CRS;
}
def E_MULL2I : VLE32<28, (outs gprc:$RA), (ins vlesplit16d:$SI), "e_mull2i $RA, $SI", IIC_IntGeneral> {
  bits<5> RA;
  bits<16> SI;
  bits<5> Fixed0 = 20;
  let Inst{16...20} = Fixed0;
  let Inst{11...15} = RA;
  let Inst{6...10} = SI{15...11};
  let Inst{21...31} = SI{10...0};
}
def E_MULLI : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_mulli $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 20;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_OR2I : VLE32<28, (outs gprc:$RD), (ins vlesplit16a_u:$UI), "e_or2i $RD, $UI", IIC_IntGeneral> {
  bits<5> RD;
  bits<16> UI;
  bits<5> Fixed0 = 24;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_OR2IS : VLE32<28, (outs gprc:$RD), (ins vlesplit16a_u:$UI), "e_or2is $RD, $UI", IIC_IntGeneral> {
  bits<5> RD;
  bits<16> UI;
  bits<5> Fixed0 = 26;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = UI{15...11};
  let Inst{21...31} = UI{10...0};
}
def E_ORI : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_ori $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 26;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_ORI_rec : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_ori. $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 27;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_RLW : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, gprc:$RB), "e_rlw $RA, $RS, $RB", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> RB;
  bits<11> Fixed0 = 560;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
}
def E_RLW_rec : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, gprc:$RB), "e_rlw. $RA, $RS, $RB", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> RB;
  bits<11> Fixed0 = 561;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
}
def E_RLWI : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_rlwi $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 624;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_RLWI_rec : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_rlwi. $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 625;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_RLWIMI : VLE32<29, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH, u5imm:$MB, u5imm:$ME), "e_rlwimi $RA, $RS, $SH, $MB, $ME", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<5> MB;
  bits<5> ME;
  let Inst{31} = 0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
  let Inst{21...25} = MB;
  let Inst{26...30} = ME;
}
def E_RLWINM : VLE32<29, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH, u5imm:$MB, u5imm:$ME), "e_rlwinm $RA, $RS, $SH, $MB, $ME", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<5> MB;
  bits<5> ME;
  let Inst{31} = 1;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
  let Inst{21...25} = MB;
  let Inst{26...30} = ME;
}
def E_SLWI : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_slwi $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 112;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_SLWI_rec : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_slwi. $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 113;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_SRWI : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_srwi $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 1136;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_SRWI_rec : VLE32<31, (outs gprc:$RA), (ins gprc:$RS, u5imm:$SH), "e_srwi. $RA, $RS, $SH", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<5> SH;
  bits<11> Fixed0 = 1137;
  let Inst{21...31} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{16...20} = SH;
}
def E_STBU : VLE32<6, (outs ptr_rc_nor0:$ea_res), (ins gprc:$RS, (memri8 $D, $RA):$addr), "e_stbu $RS, $addr", IIC_LdStStore>, RegConstraint<"$addr.reg = $ea_res"> {
  bits<5> RS;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 4;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_STHU : VLE32<6, (outs ptr_rc_nor0:$ea_res), (ins gprc:$RS, (memri8 $D, $RA):$addr), "e_sthu $RS, $addr", IIC_LdStStore>, RegConstraint<"$addr.reg = $ea_res"> {
  bits<5> RS;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 5;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_STMW : VLE32<6, (outs ), (ins gprc:$RS, (memri8 $D, $RA):$addr), "e_stmw $RS, $addr", IIC_LdStStore> {
  bits<5> RS;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 9;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_STWU : VLE32<6, (outs ptr_rc_nor0:$ea_res), (ins gprc:$RS, (memri8 $D, $RA):$addr), "e_stwu $RS, $addr", IIC_LdStStore>, RegConstraint<"$addr.reg = $ea_res"> {
  bits<5> RS;
  bits<8> D;
  bits<5> RA;
  bits<8> Fixed0 = 6;
  let Inst{16...23} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{24...31} = D;
  let Inst{11...15} = RA;
  let MemriOp = 1;
  let mayStore = 1;
}
def E_SUBFIC : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_subfic $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 22;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_SUBFIC_rec : VLE32<6, (outs gprc:$RD), (ins gprc:$RA, vlesci8:$IMM), "e_subfic. $RD, $RA, $IMM", IIC_IntGeneral> {
  bits<5> RD;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 23;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RD;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_XORI : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_xori $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 28;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def E_XORI_rec : VLE32<6, (outs gprc:$RA), (ins gprc:$RS, vlesci8:$IMM), "e_xori. $RA, $RS, $IMM", IIC_IntGeneral> {
  bits<5> RS;
  bits<5> RA;
  bits<11> IMM;
  bits<5> Fixed0 = 29;
  let Inst{16...20} = Fixed0;
  let Inst{6...10} = RS;
  let Inst{11...15} = RA;
  let Inst{21...31} = IMM;
}
def SE_ADD : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_add $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 4;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_ADDI : VLE16<(outs vlerx:$RX), (ins vleoim5:$UI), "se_addi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 16;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_AND : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_and $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 70;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_AND_rec : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_and. $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 71;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_ANDC : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_andc $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 69;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_ANDI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_andi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 23;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_B : VLE16<(outs ), (ins vlebr8:$BD), "se_b $BD", IIC_BrB> {
  bits<8> BD;
  bits<8> Fixed0 = 232;
  let Inst{0...7} = Fixed0;
  let Inst{8...15} = BD;
  let isBranch = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def SE_BL : VLE16<(outs ), (ins vlebr8:$BD), "se_bl $BD", IIC_BrB> {
  bits<8> BD;
  bits<8> Fixed0 = 233;
  let Inst{0...7} = Fixed0;
  let Inst{8...15} = BD;
  let isCall = 1;
  let isBranch = 1;
}
def SE_BC : VLE16<(outs ), (ins u1imm:$BO, u2imm:$BI, vlebr8:$BD), "se_bc $BO, $BI, $BD", IIC_BrB> {
  bits<1> BO;
  bits<2> BI;
  bits<8> BD;
  bits<5> Fixed0 = 28;
  let Inst{0...4} = Fixed0;
  let Inst{5} = BO;
  let Inst{6...7} = BI;
  let Inst{8...15} = BD;
  let isBranch = 1;
}
def SE_BCLRI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_bclri $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 48;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_BCTR : VLE16<(outs ), (ins ), "se_bctr", IIC_BrB> {
  bits<16> Fixed0 = 6;
  let Inst{0...15} = Fixed0;
  let isBranch = 1;
  let isTerminator = 1;
  let isBarrier = 1;
  let isIndirectBranch = 1;
}
def SE_BCTRL : VLE16<(outs ), (ins ), "se_bctrl", IIC_BrB> {
  bits<16> Fixed0 = 7;
  let Inst{0...15} = Fixed0;
  let isCall = 1;
  let isTerminator = 1;
  let isBarrier = 1;
  let isIndirectBranch = 1;
}
def SE_BGENI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_bgeni $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 49;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_BLR : VLE16<(outs ), (ins ), "se_blr", IIC_BrB> {
  bits<16> Fixed0 = 4;
  let Inst{0...15} = Fixed0;
  let isReturn = 1;
  let isTerminator = 1;
  let isBarrier = 1;
  let isBranch = 1;
  let isIndirectBranch = 1;
}
def SE_BLRL : VLE16<(outs ), (ins ), "se_blrl", IIC_BrB> {
  bits<16> Fixed0 = 5;
  let Inst{0...15} = Fixed0;
  let isCall = 1;
  let isTerminator = 1;
  let isBarrier = 1;
  let isIndirectBranch = 1;
}
def SE_BMASKI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_bmaski $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 22;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_BSETI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_bseti $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 50;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_BTSTI : VLE16<(outs ), (ins u5imm:$UI, vlerx:$RX), "se_btsti $RX, $UI", IIC_BrCR> {
  bits<5> UI;
  bits<4> RX;
  bits<7> Fixed0 = 51;
  let Inst{0...6} = Fixed0;
  let Inst{7...11} = UI;
  let Inst{12...15} = RX;
}
def SE_CMP : VLE16<(outs ), (ins vlerx:$RX, vlerx:$RY), "se_cmp $RX, $RY", IIC_BrCR> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 12;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_CMPH : VLE16<(outs ), (ins vlerx:$RX, vlerx:$RY), "se_cmph $RX, $RY", IIC_BrCR> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 14;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_CMPHL : VLE16<(outs ), (ins vlerx:$RX, vlerx:$RY), "se_cmphl $RX, $RY", IIC_BrCR> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 15;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_CMPI : VLE16<(outs ), (ins u5imm:$UI, vlerx:$RX), "se_cmpi $RX, $UI", IIC_BrCR> {
  bits<5> UI;
  bits<4> RX;
  bits<7> Fixed0 = 21;
  let Inst{0...6} = Fixed0;
  let Inst{7...11} = UI;
  let Inst{12...15} = RX;
}
def SE_CMPL : VLE16<(outs ), (ins vlerx:$RX, vlerx:$RY), "se_cmpl $RX, $RY", IIC_BrCR> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 13;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_CMPLI : VLE16<(outs ), (ins vleoim5:$UI, vlerx:$RX), "se_cmpli $RX, $UI", IIC_BrCR> {
  bits<5> UI;
  bits<4> RX;
  bits<7> Fixed0 = 17;
  let Inst{0...6} = Fixed0;
  let Inst{7...11} = UI;
  let Inst{12...15} = RX;
}
def SE_EXTSB : VLE16<(outs vlerx:$RX), (ins ), "se_extsb $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 13;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_EXTSH : VLE16<(outs vlerx:$RX), (ins ), "se_extsh $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 15;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_EXTZB : VLE16<(outs vlerx:$RX), (ins ), "se_extzb $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 12;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_EXTZH : VLE16<(outs vlerx:$RX), (ins ), "se_extzh $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 14;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_ILLEGAL : VLE16<(outs ), (ins ), "se_illegal", IIC_IntGeneral> {
  bits<16> Fixed0 = 0;
  let Inst{0...15} = Fixed0;
  let isTrap = 1;
}
def SE_ISYNC : VLE16<(outs ), (ins ), "se_isync", IIC_IntGeneral> {
  bits<16> Fixed0 = 1;
  let Inst{0...15} = Fixed0;
}
def SE_LBZ : VLE16<(outs vlerx:$RZ), (ins (memsd4b $SD, $RX):$addr), "se_lbz $RZ, $addr", IIC_LdStLoad> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 8;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayLoad = 1;
}
def SE_LHZ : VLE16<(outs vlerx:$RZ), (ins (memsd4h $SD, $RX):$addr), "se_lhz $RZ, $addr", IIC_LdStLoad> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 10;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayLoad = 1;
}
def SE_LI : VLE16<(outs vlerx:$RX), (ins u7imm:$UI), "se_li $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<7> UI;
  bits<5> Fixed0 = 9;
  let Inst{0...4} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{5...11} = UI;
}
def SE_LWZ : VLE16<(outs vlerx:$RZ), (ins (memsd4w $SD, $RX):$addr), "se_lwz $RZ, $addr", IIC_LdStLoad> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 12;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayLoad = 1;
}
def SE_MFAR : VLE16<(outs vlerx:$RX), (ins vleary:$ARY), "se_mfar $RX, $ARY", IIC_IntGeneral> {
  bits<4> ARY;
  bits<4> RX;
  bits<8> Fixed0 = 3;
  let Inst{0...7} = Fixed0;
  let Inst{8...11} = ARY;
  let Inst{12...15} = RX;
}
def SE_MFCTR : VLE16<(outs vlerx:$RX), (ins ), "se_mfctr $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 10;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_MFLR : VLE16<(outs vlerx:$RX), (ins ), "se_mflr $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 8;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_MR : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_mr $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 1;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_MTAR : VLE16<(outs vleary:$ARX), (ins vlerx:$RY), "se_mtar $ARX, $RY", IIC_IntGeneral> {
  bits<4> RY;
  bits<4> ARX;
  bits<8> Fixed0 = 2;
  let Inst{0...7} = Fixed0;
  let Inst{8...11} = RY;
  let Inst{12...15} = ARX;
}
def SE_MTCTR : VLE16<(outs ), (ins vlerx:$RX), "se_mtctr $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 11;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_MTLR : VLE16<(outs ), (ins vlerx:$RX), "se_mtlr $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 9;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_MULLW : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_mullw $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 5;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_NEG : VLE16<(outs vlerx:$RX), (ins ), "se_neg $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 3;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_NOT : VLE16<(outs vlerx:$RX), (ins ), "se_not $RX", IIC_IntGeneral> {
  bits<4> RX;
  bits<12> Fixed0 = 2;
  let Inst{0...11} = Fixed0;
  let Inst{12...15} = RX;
}
def SE_OR : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_or $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 68;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_RFCI : VLE16<(outs ), (ins ), "se_rfci", IIC_BrB> {
  bits<16> Fixed0 = 9;
  let Inst{0...15} = Fixed0;
  let isReturn = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def SE_RFDI : VLE16<(outs ), (ins ), "se_rfdi", IIC_BrB> {
  bits<16> Fixed0 = 10;
  let Inst{0...15} = Fixed0;
  let isReturn = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def SE_RFI : VLE16<(outs ), (ins ), "se_rfi", IIC_BrB> {
  bits<16> Fixed0 = 8;
  let Inst{0...15} = Fixed0;
  let isReturn = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def SE_RFMCI : VLE16<(outs ), (ins ), "se_rfmci", IIC_BrB> {
  bits<16> Fixed0 = 11;
  let Inst{0...15} = Fixed0;
  let isReturn = 1;
  let isTerminator = 1;
  let isBarrier = 1;
}
def SE_SC : VLE16<(outs ), (ins ), "se_sc", IIC_BrB> {
  bits<16> Fixed0 = 2;
  let Inst{0...15} = Fixed0;
  let isCall = 1;
}
def SE_SLW : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_slw $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 66;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_SLWI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_slwi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 54;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_SRAW : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_sraw $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 65;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_SRAWI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_srawi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 53;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_SRW : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_srw $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 64;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_SRWI : VLE16<(outs vlerx:$RX), (ins u5imm:$UI), "se_srwi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 52;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_STB : VLE16<(outs ), (ins vlerx:$RZ, (memsd4b $SD, $RX):$addr), "se_stb $RZ, $addr", IIC_LdStStore> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 9;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayStore = 1;
}
def SE_STH : VLE16<(outs ), (ins vlerx:$RZ, (memsd4h $SD, $RX):$addr), "se_sth $RZ, $addr", IIC_LdStStore> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 11;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayStore = 1;
}
def SE_STW : VLE16<(outs ), (ins vlerx:$RZ, (memsd4w $SD, $RX):$addr), "se_stw $RZ, $addr", IIC_LdStStore> {
  bits<4> SD;
  bits<4> RZ;
  bits<4> RX;
  bits<4> Fixed0 = 13;
  let Inst{0...3} = Fixed0;
  let Inst{4...7} = SD;
  let Inst{8...11} = RZ;
  let Inst{12...15} = RX;
  let MemriOp = 1;
  let mayStore = 1;
}
def SE_SUB : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_sub $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 6;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_SUBF : VLE16<(outs vlerx:$RX), (ins vlerx:$RY), "se_subf $RX, $RY", IIC_IntGeneral> {
  bits<4> RX;
  bits<4> RY;
  bits<8> Fixed0 = 7;
  let Inst{0...7} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{8...11} = RY;
}
def SE_SUBI : VLE16<(outs vlerx:$RX), (ins vleoim5:$UI), "se_subi $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 18;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
def SE_SUBI_rec : VLE16<(outs vlerx:$RX), (ins vleoim5:$UI), "se_subi. $RX, $UI", IIC_IntGeneral> {
  bits<4> RX;
  bits<5> UI;
  bits<7> Fixed0 = 19;
  let Inst{0...6} = Fixed0;
  let Inst{12...15} = RX;
  let Inst{7...11} = UI;
}
