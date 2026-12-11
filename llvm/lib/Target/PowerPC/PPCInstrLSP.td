// Generated from LSPAPURM Table 15. Do not edit by hand.
// Reference: [Req: SRS239], plans/2026-12-10_lsp-spe2.md
// Reference: e200_references/instructions/LSPAPURM.pdf, Table 15

class LSP_RRR<bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>
    : I<4, outs, ins, asmstr, IIC_IntSimple> {
  bits<5> RT;
  bits<5> RA;
  bits<5> RB;
  let Pattern = pattern;
  let Inst{6...10} = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}
class LSP_RR<bits<5> sub, bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>
    : I<4, outs, ins, asmstr, IIC_IntSimple> {
  bits<5> RT;
  bits<5> RA;
  let Pattern = pattern;
  let Inst{6...10} = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = sub;
  let Inst{21...31} = xo;
}
class LSP_RI<bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>
    : I<4, outs, ins, asmstr, IIC_IntSimple> {
  bits<5> RT;
  bits<5> RA;
  bits<5> UIMM;
  let Pattern = pattern;
  let Inst{6...10} = RT;
  let Inst{11...15} = RA;
  let Inst{16...20} = UIMM;
  let Inst{21...31} = xo;
}
class LSP_SIMM<bits<5> sub, bits<11> xo, dag outs, dag ins, string asmstr>
    : I<4, outs, ins, asmstr, IIC_IntSimple> {
  bits<5> RT;
  bits<5> SIMM;
  let Inst{6...10} = RT;
  let Inst{11...15} = SIMM;
  let Inst{16...20} = sub;
  let Inst{21...31} = xo;
}
class LSP_CR<bits<2> bf, bits<11> xo, dag outs, dag ins, string asmstr>
    : I<4, outs, ins, asmstr, IIC_IntCompare> {
  bits<3> crD;
  bits<5> RA;
  bits<5> RB;
  let Inst{6...8} = crD;
  let Inst{9...10} = bf;
  let Inst{11...15} = RA;
  let Inst{16...20} = RB;
  let Inst{21...31} = xo;
}

let DecoderNamespace = "LSP", Predicates = [HasLSP], hasSideEffects = 1 in {
def LSP_ZVADDIH : LSP_RI<512, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvaddih $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvaddih i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVSUBIFH : LSP_RI<513, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvsubifh $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvsubifh i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVADDH : LSP_RRR<516, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddh i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFH : LSP_RRR<517, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfh i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFH : LSP_RRR<518, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfh i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDH : LSP_RRR<519, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddh i32:$RA, i32:$RB))]>;
def LSP_ZVADDHX : LSP_RRR<524, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddhx i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFHX : LSP_RRR<525, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfhx i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFHX : LSP_RRR<526, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfhx i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDHX : LSP_RRR<527, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddhx i32:$RA, i32:$RB))]>;
def LSP_ZADDWUS : LSP_RRR<528, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddwus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddwus i32:$RA, i32:$RB))]>;
def LSP_ZSUBFWUS : LSP_RRR<529, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfwus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfwus i32:$RA, i32:$RB))]>;
def LSP_ZADDWSS : LSP_RRR<530, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddwss i32:$RA, i32:$RB))]>;
def LSP_ZSUBFWSS : LSP_RRR<531, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfwss i32:$RA, i32:$RB))]>;
def LSP_ZVADDHUS : LSP_RRR<532, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddhus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddhus i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFHUS : LSP_RRR<533, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfhus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfhus i32:$RA, i32:$RB))]>;
def LSP_ZVADDHSS : LSP_RRR<534, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddhss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddhss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFHSS : LSP_RRR<535, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfhss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfhss i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFHSS : LSP_RRR<538, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfhss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfhss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDHSS : LSP_RRR<539, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddhss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddhss i32:$RA, i32:$RB))]>;
def LSP_ZVADDHXSS : LSP_RRR<540, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddhxss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddhxss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFHXSS : LSP_RRR<541, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfhxss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfhxss i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFHXSS : LSP_RRR<542, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfhxss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfhxss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDHXSS : LSP_RRR<543, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddhxss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddhxss i32:$RA, i32:$RB))]>;
def LSP_ZADDHEUW : LSP_RRR<544, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddheuw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddheuw i32:$RA, i32:$RB))]>;
def LSP_ZSUBFHEUW : LSP_RRR<545, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfheuw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfheuw i32:$RA, i32:$RB))]>;
def LSP_ZADDHESW : LSP_RRR<546, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddhesw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddhesw i32:$RA, i32:$RB))]>;
def LSP_ZSUBFHESW : LSP_RRR<547, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfhesw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfhesw i32:$RA, i32:$RB))]>;
def LSP_ZADDHOUW : LSP_RRR<548, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddhouw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddhouw i32:$RA, i32:$RB))]>;
def LSP_ZSUBFHOUW : LSP_RRR<549, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfhouw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfhouw i32:$RA, i32:$RB))]>;
def LSP_ZADDHOSW : LSP_RRR<550, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddhosw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddhosw i32:$RA, i32:$RB))]>;
def LSP_ZSUBFHOSW : LSP_RRR<551, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfhosw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfhosw i32:$RA, i32:$RB))]>;
def LSP_ZVMERGEHIH : LSP_RRR<556, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmergehih $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmergehih i32:$RA, i32:$RB))]>;
def LSP_ZVMERGELOH : LSP_RRR<557, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmergeloh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmergeloh i32:$RA, i32:$RB))]>;
def LSP_ZVMERGEHILOH : LSP_RRR<558, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmergehiloh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmergehiloh i32:$RA, i32:$RB))]>;
def LSP_ZVMERGELOHIH : LSP_RRR<559, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmergelohih $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmergelohih i32:$RA, i32:$RB))]>;
def LSP_ZVCMPGTHU : LSP_CR<0, 560, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),
    "zvcmpgthu $crD, $RA, $RB">;
def LSP_ZVCMPGTHS : LSP_CR<1, 560, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),
    "zvcmpgths $crD, $RA, $RB">;
def LSP_ZVCMPLTHU : LSP_CR<0, 561, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),
    "zvcmplthu $crD, $RA, $RB">;
def LSP_ZVCMPLTHS : LSP_CR<1, 561, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),
    "zvcmplths $crD, $RA, $RB">;
def LSP_ZVCMPEQH : LSP_CR<0, 562, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),
    "zvcmpeqh $crD, $RA, $RB">;
def LSP_ZPKSWGSHFRS : LSP_RRR<568, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zpkswgshfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zpkswgshfrs i32:$RA, i32:$RB))]>;
def LSP_ZPKSWGSWFRS : LSP_RRR<569, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zpkswgswfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zpkswgswfrs i32:$RA, i32:$RB))]>;
def LSP_ZVPKSHGWSHFRS : LSP_RRR<570, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvpkshgwshfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvpkshgwshfrs i32:$RA, i32:$RB))]>;
def LSP_ZVPKSWSHFRS : LSP_RRR<571, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvpkswshfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvpkswshfrs i32:$RA, i32:$RB))]>;
def LSP_ZVPKSWUHS : LSP_RRR<572, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvpkswuhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvpkswuhs i32:$RA, i32:$RB))]>;
def LSP_ZVPKSWSHS : LSP_RRR<573, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvpkswshs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvpkswshs i32:$RA, i32:$RB))]>;
def LSP_ZVPKUWUHS : LSP_RRR<574, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvpkuwuhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvpkuwuhs i32:$RA, i32:$RB))]>;
def LSP_ZVSPLATIH : LSP_SIMM<0, 575, (outs gprc:$RT), (ins s5imm:$SIMM),
    "zvsplatih $RT, $SIMM">;
def LSP_ZVSPLATFIH : LSP_SIMM<1, 575, (outs gprc:$RT), (ins s5imm:$SIMM),
    "zvsplatfih $RT, $SIMM">;
def LSP_ZCNTLSW : LSP_RR<5, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zcntlsw $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zcntlsw i32:$RA))]>;
def LSP_ZVCNTLZH : LSP_RR<6, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvcntlzh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvcntlzh i32:$RA))]>;
def LSP_ZVCNTLSH : LSP_RR<7, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvcntlsh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvcntlsh i32:$RA))]>;
def LSP_ZNEGWS : LSP_RR<9, 575, (outs gprc:$RT), (ins gprc:$RA),
    "znegws $RT, $RA", [(set i32:$RT, (int_ppc_lsp_znegws i32:$RA))]>;
def LSP_ZVNEGH : LSP_RR<10, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvnegh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvnegh i32:$RA))]>;
def LSP_ZVNEGHS : LSP_RR<11, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvneghs $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvneghs i32:$RA))]>;
def LSP_ZVNEGHO : LSP_RR<12, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvnegho $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvnegho i32:$RA))]>;
def LSP_ZVNEGHOS : LSP_RR<13, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvneghos $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvneghos i32:$RA))]>;
def LSP_ZRNDWH : LSP_RR<16, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zrndwh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zrndwh i32:$RA))]>;
def LSP_ZRNDWHSS : LSP_RR<17, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zrndwhss $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zrndwhss i32:$RA))]>;
def LSP_ZVABSH : LSP_RR<20, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvabsh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvabsh i32:$RA))]>;
def LSP_ZVABSHS : LSP_RR<21, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvabshs $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvabshs i32:$RA))]>;
def LSP_ZABSW : LSP_RR<22, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zabsw $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zabsw i32:$RA))]>;
def LSP_ZABSWS : LSP_RR<23, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zabsws $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zabsws i32:$RA))]>;
def LSP_ZSATSWUW : LSP_RR<24, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatswuw $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatswuw i32:$RA))]>;
def LSP_ZSATUWSW : LSP_RR<25, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatuwsw $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatuwsw i32:$RA))]>;
def LSP_ZSATSWUH : LSP_RR<26, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatswuh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatswuh i32:$RA))]>;
def LSP_ZSATSWSH : LSP_RR<27, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatswsh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatswsh i32:$RA))]>;
def LSP_ZVSATSHUH : LSP_RR<28, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvsatshuh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvsatshuh i32:$RA))]>;
def LSP_ZVSATUHSH : LSP_RR<29, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zvsatuhsh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvsatuhsh i32:$RA))]>;
def LSP_ZSATUWUH : LSP_RR<30, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatuwuh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatuwuh i32:$RA))]>;
def LSP_ZSATUWSH : LSP_RR<31, 575, (outs gprc:$RT), (ins gprc:$RA),
    "zsatuwsh $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zsatuwsh i32:$RA))]>;
def LSP_ZSATSDUW : LSP_RRR<608, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsatsduw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsatsduw i32:$RA, i32:$RB))]>;
def LSP_ZSATSDSW : LSP_RRR<609, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsatsdsw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsatsdsw i32:$RA, i32:$RB))]>;
def LSP_ZSATUDUW : LSP_RRR<610, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsatuduw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsatuduw i32:$RA, i32:$RB))]>;
def LSP_ZVSELH : LSP_RRR<612, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvselh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvselh i32:$RA, i32:$RB))]>;
def LSP_ZBRMINC : LSP_RRR<616, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zbrminc $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zbrminc i32:$RA, i32:$RB))]>;
def LSP_ZCIRCINC : LSP_RRR<617, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zcircinc $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zcircinc i32:$RA, i32:$RB))]>;
def LSP_ZDIVWSF : LSP_RRR<619, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zdivwsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zdivwsf i32:$RA, i32:$RB))]>;
def LSP_ZVSRHU : LSP_RRR<624, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsrhu $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsrhu i32:$RA, i32:$RB))]>;
def LSP_ZVSRHS : LSP_RRR<625, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsrhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsrhs i32:$RA, i32:$RB))]>;
def LSP_ZVSRHIU : LSP_RI<626, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvsrhiu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvsrhiu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVSRHIS : LSP_RI<627, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvsrhis $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvsrhis i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVSLH : LSP_RRR<628, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvslh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvslh i32:$RA, i32:$RB))]>;
def LSP_ZVRLH : LSP_RRR<629, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvrlh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvrlh i32:$RA, i32:$RB))]>;
def LSP_ZVSLHI : LSP_RI<630, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvslhi $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvslhi i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVRLHI : LSP_RI<631, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvrlhi $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvrlhi i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVSLHUS : LSP_RRR<632, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvslhus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvslhus i32:$RA, i32:$RB))]>;
def LSP_ZVSLHSS : LSP_RRR<633, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvslhss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvslhss i32:$RA, i32:$RB))]>;
def LSP_ZVSLHIUS : LSP_RI<634, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvslhius $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvslhius i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZVSLHISS : LSP_RI<635, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zvslhiss $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zvslhiss i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZSLWUS : LSP_RRR<636, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zslwus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zslwus i32:$RA, i32:$RB))]>;
def LSP_ZSLWSS : LSP_RRR<637, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zslwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zslwss i32:$RA, i32:$RB))]>;
def LSP_ZSLWIUS : LSP_RI<638, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zslwius $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zslwius i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZSLWISS : LSP_RI<639, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zslwiss $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zslwiss i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZADDWGUI : LSP_RRR<1120, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddwgui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddwgui i32:$RA, i32:$RB))]>;
def LSP_ZSUBFWGUI : LSP_RRR<1121, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfwgui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfwgui i32:$RA, i32:$RB))]>;
def LSP_ZADDD : LSP_RRR<1122, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddd $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddd i32:$RA, i32:$RB))]>;
def LSP_ZSUBFD : LSP_RRR<1123, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfd $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfd i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFW : LSP_RRR<1124, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfw i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDW : LSP_RRR<1125, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddw i32:$RA, i32:$RB))]>;
def LSP_ZVADDW : LSP_RRR<1126, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddw i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFW : LSP_RRR<1127, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfw $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfw i32:$RA, i32:$RB))]>;
def LSP_ZADDWGSI : LSP_RRR<1128, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddwgsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddwgsi i32:$RA, i32:$RB))]>;
def LSP_ZSUBFWGSI : LSP_RRR<1129, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfwgsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfwgsi i32:$RA, i32:$RB))]>;
def LSP_ZADDDSS : LSP_RRR<1130, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zadddss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zadddss i32:$RA, i32:$RB))]>;
def LSP_ZSUBFDSS : LSP_RRR<1131, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfdss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfdss i32:$RA, i32:$RB))]>;
def LSP_ZVADDSUBFWSS : LSP_RRR<1132, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddsubfwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddsubfwss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFADDWSS : LSP_RRR<1133, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfaddwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfaddwss i32:$RA, i32:$RB))]>;
def LSP_ZVADDWSS : LSP_RRR<1134, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddwss i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFWSS : LSP_RRR<1135, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfwss $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfwss i32:$RA, i32:$RB))]>;
def LSP_ZADDWGSF : LSP_RRR<1136, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zaddwgsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zaddwgsf i32:$RA, i32:$RB))]>;
def LSP_ZSUBFWGSF : LSP_RRR<1137, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfwgsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfwgsf i32:$RA, i32:$RB))]>;
def LSP_ZADDDUS : LSP_RRR<1138, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zadddus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zadddus i32:$RA, i32:$RB))]>;
def LSP_ZSUBFDUS : LSP_RRR<1139, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zsubfdus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zsubfdus i32:$RA, i32:$RB))]>;
def LSP_ZVADDWUS : LSP_RRR<1142, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvaddwus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvaddwus i32:$RA, i32:$RB))]>;
def LSP_ZVSUBFWUS : LSP_RRR<1143, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvsubfwus $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvsubfwus i32:$RA, i32:$RB))]>;
def LSP_ZVUNPKHGWSF : LSP_RR<0, 1144, (outs gprc:$RT), (ins gprc:$RA),
    "zvunpkhgwsf $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvunpkhgwsf i32:$RA))]>;
def LSP_ZVUNPKHSF : LSP_RR<1, 1144, (outs gprc:$RT), (ins gprc:$RA),
    "zvunpkhsf $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvunpkhsf i32:$RA))]>;
def LSP_ZVUNPKHUI : LSP_RR<2, 1144, (outs gprc:$RT), (ins gprc:$RA),
    "zvunpkhui $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvunpkhui i32:$RA))]>;
def LSP_ZVUNPKHSI : LSP_RR<3, 1144, (outs gprc:$RT), (ins gprc:$RA),
    "zvunpkhsi $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zvunpkhsi i32:$RA))]>;
def LSP_ZUNPKWGSF : LSP_RR<4, 1144, (outs gprc:$RT), (ins gprc:$RA),
    "zunpkwgsf $RT, $RA", [(set i32:$RT, (int_ppc_lsp_zunpkwgsf i32:$RA))]>;
def LSP_ZVDOTPHGWASMF : LSP_RRR<1160, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWASMFR : LSP_RRR<1161, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmfr i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWASMFAA : LSP_RRR<1162, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWASMFRAA : LSP_RRR<1163, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWASMFAN : LSP_RRR<1164, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWASMFRAN : LSP_RRR<1165, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwasmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwasmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMF : LSP_RRR<1168, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmf i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFR : LSP_RRR<1169, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFAA : LSP_RRR<1170, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFRAA : LSP_RRR<1171, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFAN : LSP_RRR<1172, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFRAN : LSP_RRR<1173, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFANP : LSP_RRR<1174, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfanp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfanp i32:$RA, i32:$RB))]>;
def LSP_ZVMHULGWSMFRANP : LSP_RRR<1175, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulgwsmfranp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulgwsmfranp i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMF : LSP_RRR<1176, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmf i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMFR : LSP_RRR<1177, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMFAA : LSP_RRR<1178, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMFRAA : LSP_RRR<1179, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMFAN : LSP_RRR<1180, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZMHEGWSMFRAN : LSP_RRR<1181, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMF : LSP_RRR<1192, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMFR : LSP_RRR<1193, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmfr i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMFAA : LSP_RRR<1194, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMFRAA : LSP_RRR<1195, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMFAN : LSP_RRR<1196, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGWASMFRAN : LSP_RRR<1197, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgwasmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgwasmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMF : LSP_RRR<1200, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmf i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFR : LSP_RRR<1201, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFAA : LSP_RRR<1202, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFRAA : LSP_RRR<1203, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFAN : LSP_RRR<1204, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFRAN : LSP_RRR<1205, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFANP : LSP_RRR<1206, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfanp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfanp i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLGWSMFRANP : LSP_RRR<1207, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllgwsmfranp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllgwsmfranp i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMF : LSP_RRR<1208, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmf i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMFR : LSP_RRR<1209, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMFAA : LSP_RRR<1210, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMFRAA : LSP_RRR<1211, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMFAN : LSP_RRR<1212, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGWSMFRAN : LSP_RRR<1213, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMF : LSP_RRR<1224, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMFR : LSP_RRR<1225, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmfr i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMFAA : LSP_RRR<1226, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMFRAA : LSP_RRR<1227, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMFAN : LSP_RRR<1228, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGWSSMFRAN : LSP_RRR<1229, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgwssmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgwssmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMF : LSP_RRR<1232, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmf i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFR : LSP_RRR<1233, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFAA : LSP_RRR<1234, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFRAA : LSP_RRR<1235, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFAN : LSP_RRR<1236, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFRAN : LSP_RRR<1237, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFANP : LSP_RRR<1238, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfanp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfanp i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUGWSMFRANP : LSP_RRR<1239, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuugwsmfranp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuugwsmfranp i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMF : LSP_RRR<1240, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmf i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMFR : LSP_RRR<1241, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMFAA : LSP_RRR<1242, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMFRAA : LSP_RRR<1243, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMFAN : LSP_RRR<1244, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZMHOGWSMFRAN : LSP_RRR<1245, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMF : LSP_RRR<1264, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmf i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFR : LSP_RRR<1265, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFAA : LSP_RRR<1266, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFRAA : LSP_RRR<1267, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFAN : LSP_RRR<1268, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFRAN : LSP_RRR<1269, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFANP : LSP_RRR<1270, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfanp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfanp i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLGWSMFRANP : LSP_RRR<1271, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlgwsmfranp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlgwsmfranp i32:$RA, i32:$RB))]>;
def LSP_ZMHEGUI : LSP_RRR<1280, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGAUI : LSP_RRR<1281, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgaui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgaui i32:$RA, i32:$RB))]>;
def LSP_ZMHEGUIAA : LSP_RRR<1282, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheguiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheguiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGAUIAA : LSP_RRR<1283, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgauiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgauiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGUIAN : LSP_RRR<1284, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheguian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheguian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGAUIAN : LSP_RRR<1285, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgauian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgauian i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSI : LSP_RRR<1288, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASI : LSP_RRR<1289, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasi i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSIAA : LSP_RRR<1290, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASIAA : LSP_RRR<1291, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSIAN : LSP_RRR<1292, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASIAN : LSP_RRR<1293, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasian i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSUI : LSP_RRR<1296, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASUI : LSP_RRR<1297, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasui i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSUIAA : LSP_RRR<1298, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASUIAA : LSP_RRR<1299, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSUIAN : LSP_RRR<1300, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASUIAN : LSP_RRR<1301, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasuian i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSMF : LSP_RRR<1304, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASMF : LSP_RRR<1305, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasmf i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSMFAA : LSP_RRR<1306, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASMFAA : LSP_RRR<1307, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEGSMFAN : LSP_RRR<1308, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhegsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhegsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGASMFAN : LSP_RRR<1309, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgasmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgasmfan i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGUI : LSP_RRR<1312, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGAUI : LSP_RRR<1313, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgaui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgaui i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGUIAA : LSP_RRR<1314, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheoguiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheoguiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGAUIAA : LSP_RRR<1315, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgauiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgauiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGUIAN : LSP_RRR<1316, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheoguian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheoguian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGAUIAN : LSP_RRR<1317, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgauian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgauian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSI : LSP_RRR<1320, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASI : LSP_RRR<1321, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasi i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSIAA : LSP_RRR<1322, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASIAA : LSP_RRR<1323, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSIAN : LSP_RRR<1324, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASIAN : LSP_RRR<1325, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSUI : LSP_RRR<1328, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASUI : LSP_RRR<1329, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasui i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSUIAA : LSP_RRR<1330, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASUIAA : LSP_RRR<1331, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSUIAN : LSP_RRR<1332, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASUIAN : LSP_RRR<1333, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasuian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSMF : LSP_RRR<1336, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASMF : LSP_RRR<1337, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasmf i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSMFAA : LSP_RRR<1338, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASMFAA : LSP_RRR<1339, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOGSMFAN : LSP_RRR<1340, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheogsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheogsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXGASMFAN : LSP_RRR<1341, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxgasmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxgasmfan i32:$RA, i32:$RB))]>;
def LSP_ZMHOGUI : LSP_RRR<1344, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSUI : LSP_RRR<1345, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgsui i32:$RA, i32:$RB))]>;
def LSP_ZMHOGUIAA : LSP_RRR<1346, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhoguiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhoguiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSUIAA : LSP_RRR<1347, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGUIAN : LSP_RRR<1348, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhoguian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhoguian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSUIAN : LSP_RRR<1349, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgsuian i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSI : LSP_RRR<1352, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSI : LSP_RRR<1353, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssi i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSIAA : LSP_RRR<1354, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSIAA : LSP_RRR<1355, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSIAN : LSP_RRR<1356, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSIAN : LSP_RRR<1357, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssian i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSUI : LSP_RRR<1360, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSUI : LSP_RRR<1361, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssui i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSUIAA : LSP_RRR<1362, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSUIAA : LSP_RRR<1363, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSUIAN : LSP_RRR<1364, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSUIAN : LSP_RRR<1365, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssuian i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSMF : LSP_RRR<1368, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsmf i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSMF : LSP_RRR<1369, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssmf i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSMFAA : LSP_RRR<1370, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSMFAA : LSP_RRR<1371, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOGSMFAN : LSP_RRR<1372, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhogsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhogsmfan i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHGSSMFAN : LSP_RRR<1373, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphgssmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphgssmfan i32:$RA, i32:$RB))]>;
def LSP_ZMWGUI : LSP_RRR<1376, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgui i32:$RA, i32:$RB))]>;
def LSP_ZMWGUIAA : LSP_RRR<1378, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwguiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwguiaa i32:$RA, i32:$RB))]>;
def LSP_ZMWGUIAAS : LSP_RRR<1379, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwguiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwguiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWGUIAN : LSP_RRR<1380, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwguian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwguian i32:$RA, i32:$RB))]>;
def LSP_ZMWGUIANS : LSP_RRR<1381, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwguians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwguians i32:$RA, i32:$RB))]>;
def LSP_ZMWGSI : LSP_RRR<1384, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsi i32:$RA, i32:$RB))]>;
def LSP_ZMWGSIAA : LSP_RRR<1386, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsiaa i32:$RA, i32:$RB))]>;
def LSP_ZMWGSIAAS : LSP_RRR<1387, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWGSIAN : LSP_RRR<1388, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsian i32:$RA, i32:$RB))]>;
def LSP_ZMWGSIANS : LSP_RRR<1389, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsians i32:$RA, i32:$RB))]>;
def LSP_ZMWGSUI : LSP_RRR<1392, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsui i32:$RA, i32:$RB))]>;
def LSP_ZMWGSUIAA : LSP_RRR<1394, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMWGSUIAAS : LSP_RRR<1395, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWGSUIAN : LSP_RRR<1396, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsuian i32:$RA, i32:$RB))]>;
def LSP_ZMWGSUIANS : LSP_RRR<1397, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsuians i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMF : LSP_RRR<1400, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmf i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMFR : LSP_RRR<1401, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmfr i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMFAA : LSP_RRR<1402, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmfaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmfaa i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMFRAA : LSP_RRR<1403, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmfraa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmfraa i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMFAN : LSP_RRR<1404, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmfan $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmfan i32:$RA, i32:$RB))]>;
def LSP_ZMWGSMFRAN : LSP_RRR<1405, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwgsmfran $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwgsmfran i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUI : LSP_RRR<1408, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhului $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhului i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIAA : LSP_RRR<1410, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIAAS : LSP_RRR<1411, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIAN : LSP_RRR<1412, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluian i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIANS : LSP_RRR<1413, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluians i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIANP : LSP_RRR<1414, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHULUIANPS : LSP_RRR<1415, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuluianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuluianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSI : LSP_RRR<1416, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsi i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIAA : LSP_RRR<1418, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIAAS : LSP_RRR<1419, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIAN : LSP_RRR<1420, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsian i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIANS : LSP_RRR<1421, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsians i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIANP : LSP_RRR<1422, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSIANPS : LSP_RRR<1423, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUI : LSP_RRR<1424, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsui i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIAA : LSP_RRR<1426, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIAAS : LSP_RRR<1427, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIAN : LSP_RRR<1428, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuian i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIANS : LSP_RRR<1429, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuians i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIANP : LSP_RRR<1430, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSUIANPS : LSP_RRR<1431, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsuianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsuianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSF : LSP_RRR<1432, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsf i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFR : LSP_RRR<1433, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFAAS : LSP_RRR<1434, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFRAAS : LSP_RRR<1435, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfraas i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFANS : LSP_RRR<1436, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfans i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFRANS : LSP_RRR<1437, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfrans i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFANPS : LSP_RRR<1438, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfanps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfanps i32:$RA, i32:$RB))]>;
def LSP_ZVMHULSFRANPS : LSP_RRR<1439, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhulsfranps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhulsfranps i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUI : LSP_RRR<1440, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllui i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIAA : LSP_RRR<1442, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIAAS : LSP_RRR<1443, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIAN : LSP_RRR<1444, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluian i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIANS : LSP_RRR<1445, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluians i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIANP : LSP_RRR<1446, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLUIANPS : LSP_RRR<1447, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhlluianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhlluianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSI : LSP_RRR<1448, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsi i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIAA : LSP_RRR<1450, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIAAS : LSP_RRR<1451, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIAN : LSP_RRR<1452, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsian i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIANS : LSP_RRR<1453, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsians i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIANP : LSP_RRR<1454, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSIANPS : LSP_RRR<1455, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUI : LSP_RRR<1456, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsui i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIAA : LSP_RRR<1458, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIAAS : LSP_RRR<1459, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIAN : LSP_RRR<1460, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuian i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIANS : LSP_RRR<1461, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuians i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIANP : LSP_RRR<1462, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSUIANPS : LSP_RRR<1463, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsuianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsuianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSF : LSP_RRR<1464, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsf i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFR : LSP_RRR<1465, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFAAS : LSP_RRR<1466, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFRAAS : LSP_RRR<1467, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfraas i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFANS : LSP_RRR<1468, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfans i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFRANS : LSP_RRR<1469, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfrans i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFANPS : LSP_RRR<1470, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfanps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfanps i32:$RA, i32:$RB))]>;
def LSP_ZVMHLLSFRANPS : LSP_RRR<1471, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhllsfranps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhllsfranps i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUI : LSP_RRR<1472, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuui i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIAA : LSP_RRR<1474, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIAAS : LSP_RRR<1475, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIAN : LSP_RRR<1476, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuian i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIANS : LSP_RRR<1477, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuians i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIANP : LSP_RRR<1478, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUUIANPS : LSP_RRR<1479, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuuuianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuuuianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSI : LSP_RRR<1480, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusi i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIAA : LSP_RRR<1482, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIAAS : LSP_RRR<1483, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIAN : LSP_RRR<1484, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusian i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIANS : LSP_RRR<1485, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusians i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIANP : LSP_RRR<1486, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSIANPS : LSP_RRR<1487, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUI : LSP_RRR<1488, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusui i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIAA : LSP_RRR<1490, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIAAS : LSP_RRR<1491, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIAN : LSP_RRR<1492, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuian i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIANS : LSP_RRR<1493, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuians i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIANP : LSP_RRR<1494, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSUIANPS : LSP_RRR<1495, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusuianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusuianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSF : LSP_RRR<1496, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusf i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFR : LSP_RRR<1497, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFAAS : LSP_RRR<1498, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFRAAS : LSP_RRR<1499, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfraas i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFANS : LSP_RRR<1500, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfans i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFRANS : LSP_RRR<1501, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfrans i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFANPS : LSP_RRR<1502, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfanps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfanps i32:$RA, i32:$RB))]>;
def LSP_ZVMHUUSFRANPS : LSP_RRR<1503, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuusfranps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuusfranps i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUI : LSP_RRR<1504, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlui i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIAA : LSP_RRR<1506, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIAAS : LSP_RRR<1507, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIAN : LSP_RRR<1508, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluian i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIANS : LSP_RRR<1509, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluians i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIANP : LSP_RRR<1510, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLUIANPS : LSP_RRR<1511, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxluianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxluianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSI : LSP_RRR<1512, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsi i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIAA : LSP_RRR<1514, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIAAS : LSP_RRR<1515, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIAN : LSP_RRR<1516, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsian i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIANS : LSP_RRR<1517, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsians i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIANP : LSP_RRR<1518, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSIANPS : LSP_RRR<1519, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUI : LSP_RRR<1520, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsui i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIAA : LSP_RRR<1522, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIAAS : LSP_RRR<1523, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIAN : LSP_RRR<1524, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuian i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIANS : LSP_RRR<1525, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuians i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIANP : LSP_RRR<1526, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuianp $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuianp i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSUIANPS : LSP_RRR<1527, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsuianps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsuianps i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSF : LSP_RRR<1528, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsf i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFR : LSP_RRR<1529, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfr i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFAAS : LSP_RRR<1530, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfaas i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFRAAS : LSP_RRR<1531, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfraas i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFANS : LSP_RRR<1532, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfans i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFRANS : LSP_RRR<1533, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfrans i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFANPS : LSP_RRR<1534, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfanps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfanps i32:$RA, i32:$RB))]>;
def LSP_ZVMHXLSFRANPS : LSP_RRR<1535, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhxlsfranps $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhxlsfranps i32:$RA, i32:$RB))]>;
def LSP_ZMHEUI : LSP_RRR<1536, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheui i32:$RA, i32:$RB))]>;
def LSP_ZMHEUIAA : LSP_RRR<1538, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEUIAAS : LSP_RRR<1539, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHEUIAN : LSP_RRR<1540, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheuian i32:$RA, i32:$RB))]>;
def LSP_ZMHEUIANS : LSP_RRR<1541, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheuians i32:$RA, i32:$RB))]>;
def LSP_ZMHESI : LSP_RRR<1544, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesi i32:$RA, i32:$RB))]>;
def LSP_ZMHESIAA : LSP_RRR<1546, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHESIAAS : LSP_RRR<1547, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHESIAN : LSP_RRR<1548, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesian i32:$RA, i32:$RB))]>;
def LSP_ZMHESIANS : LSP_RRR<1549, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesians i32:$RA, i32:$RB))]>;
def LSP_ZMHESUI : LSP_RRR<1552, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesui i32:$RA, i32:$RB))]>;
def LSP_ZMHESUIAA : LSP_RRR<1554, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHESUIAAS : LSP_RRR<1555, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHESUIAN : LSP_RRR<1556, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesuian i32:$RA, i32:$RB))]>;
def LSP_ZMHESUIANS : LSP_RRR<1557, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesuians i32:$RA, i32:$RB))]>;
def LSP_ZMHESF : LSP_RRR<1560, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesf i32:$RA, i32:$RB))]>;
def LSP_ZMHESFR : LSP_RRR<1561, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesfr i32:$RA, i32:$RB))]>;
def LSP_ZMHESFAAS : LSP_RRR<1562, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesfaas i32:$RA, i32:$RB))]>;
def LSP_ZMHESFRAAS : LSP_RRR<1563, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesfraas i32:$RA, i32:$RB))]>;
def LSP_ZMHESFANS : LSP_RRR<1564, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesfans i32:$RA, i32:$RB))]>;
def LSP_ZMHESFRANS : LSP_RRR<1565, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhesfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhesfrans i32:$RA, i32:$RB))]>;
def LSP_ZMHEOUI : LSP_RRR<1568, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheoui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheoui i32:$RA, i32:$RB))]>;
def LSP_ZMHEOUIAA : LSP_RRR<1570, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheouiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheouiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOUIAAS : LSP_RRR<1571, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheouiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheouiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHEOUIAN : LSP_RRR<1572, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheouian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheouian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOUIANS : LSP_RRR<1573, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheouians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheouians i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSI : LSP_RRR<1576, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosi i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSIAA : LSP_RRR<1578, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSIAAS : LSP_RRR<1579, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSIAN : LSP_RRR<1580, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSIANS : LSP_RRR<1581, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosians i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSUI : LSP_RRR<1584, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosui i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSUIAA : LSP_RRR<1586, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSUIAAS : LSP_RRR<1587, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSUIAN : LSP_RRR<1588, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosuian i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSUIANS : LSP_RRR<1589, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosuians i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSF : LSP_RRR<1592, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosf i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSFR : LSP_RRR<1593, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosfr i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSFAAS : LSP_RRR<1594, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosfaas i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSFRAAS : LSP_RRR<1595, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosfraas i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSFANS : LSP_RRR<1596, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosfans i32:$RA, i32:$RB))]>;
def LSP_ZMHEOSFRANS : LSP_RRR<1597, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmheosfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmheosfrans i32:$RA, i32:$RB))]>;
def LSP_ZMHOUI : LSP_RRR<1600, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhoui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhoui i32:$RA, i32:$RB))]>;
def LSP_ZMHOUIAA : LSP_RRR<1602, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhouiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhouiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOUIAAS : LSP_RRR<1603, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhouiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhouiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHOUIAN : LSP_RRR<1604, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhouian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhouian i32:$RA, i32:$RB))]>;
def LSP_ZMHOUIANS : LSP_RRR<1605, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhouians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhouians i32:$RA, i32:$RB))]>;
def LSP_ZMHOSI : LSP_RRR<1608, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosi i32:$RA, i32:$RB))]>;
def LSP_ZMHOSIAA : LSP_RRR<1610, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOSIAAS : LSP_RRR<1611, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHOSIAN : LSP_RRR<1612, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosian i32:$RA, i32:$RB))]>;
def LSP_ZMHOSIANS : LSP_RRR<1613, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosians i32:$RA, i32:$RB))]>;
def LSP_ZMHOSUI : LSP_RRR<1616, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosui i32:$RA, i32:$RB))]>;
def LSP_ZMHOSUIAA : LSP_RRR<1618, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosuiaa i32:$RA, i32:$RB))]>;
def LSP_ZMHOSUIAAS : LSP_RRR<1619, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMHOSUIAN : LSP_RRR<1620, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosuian i32:$RA, i32:$RB))]>;
def LSP_ZMHOSUIANS : LSP_RRR<1621, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosuians i32:$RA, i32:$RB))]>;
def LSP_ZMHOSF : LSP_RRR<1624, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosf i32:$RA, i32:$RB))]>;
def LSP_ZMHOSFR : LSP_RRR<1625, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosfr i32:$RA, i32:$RB))]>;
def LSP_ZMHOSFAAS : LSP_RRR<1626, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosfaas i32:$RA, i32:$RB))]>;
def LSP_ZMHOSFRAAS : LSP_RRR<1627, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosfraas i32:$RA, i32:$RB))]>;
def LSP_ZMHOSFANS : LSP_RRR<1628, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosfans i32:$RA, i32:$RB))]>;
def LSP_ZMHOSFRANS : LSP_RRR<1629, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmhosfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmhosfrans i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIH : LSP_RRR<1632, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuih $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuih i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIHS : LSP_RRR<1633, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuihs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuihs i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIAAH : LSP_RRR<1634, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuiaah $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuiaah i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIAAHS : LSP_RRR<1635, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuiaahs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuiaahs i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIANH : LSP_RRR<1636, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuianh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuianh i32:$RA, i32:$RB))]>;
def LSP_ZVMHUIANHS : LSP_RRR<1637, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhuianhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhuianhs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSIHS : LSP_RRR<1641, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsihs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsihs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSIAAHS : LSP_RRR<1643, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsiaahs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsiaahs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSIANHS : LSP_RRR<1645, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsianhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsianhs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSUIHS : LSP_RRR<1649, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsuihs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsuihs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSUIAAHS : LSP_RRR<1651, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsuiaahs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsuiaahs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSUIANHS : LSP_RRR<1653, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsuianhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsuianhs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFH : LSP_RRR<1656, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfh i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFRH : LSP_RRR<1657, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfrh $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfrh i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFAAHS : LSP_RRR<1658, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfaahs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfaahs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFRAAHS : LSP_RRR<1659, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfraahs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfraahs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFANHS : LSP_RRR<1660, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfanhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfanhs i32:$RA, i32:$RB))]>;
def LSP_ZVMHSFRANHS : LSP_RRR<1661, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvmhsfranhs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvmhsfranhs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUI : LSP_RRR<1664, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphaui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphaui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUIS : LSP_RRR<1665, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphauis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphauis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUIAA : LSP_RRR<1666, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphauiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphauiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUIAAS : LSP_RRR<1667, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphauiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphauiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUIAN : LSP_RRR<1668, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphauian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphauian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHAUIANS : LSP_RRR<1669, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphauians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphauians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASI : LSP_RRR<1672, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASIS : LSP_RRR<1673, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASIAA : LSP_RRR<1674, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASIAAS : LSP_RRR<1675, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASIAN : LSP_RRR<1676, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASIANS : LSP_RRR<1677, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUI : LSP_RRR<1680, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUIS : LSP_RRR<1681, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasuis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasuis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUIAA : LSP_RRR<1682, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUIAAS : LSP_RRR<1683, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUIAN : LSP_RRR<1684, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASUIANS : LSP_RRR<1685, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasuians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFS : LSP_RRR<1688, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFRS : LSP_RRR<1689, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfrs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFAAS : LSP_RRR<1690, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFRAAS : LSP_RRR<1691, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfraas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFANS : LSP_RRR<1692, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfans i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHASFRANS : LSP_RRR<1693, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphasfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphasfrans i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUI : LSP_RRR<1696, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxaui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxaui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUIS : LSP_RRR<1697, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxauis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxauis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUIAA : LSP_RRR<1698, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxauiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxauiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUIAAS : LSP_RRR<1699, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxauiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxauiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUIAN : LSP_RRR<1700, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxauian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxauian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXAUIANS : LSP_RRR<1701, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxauians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxauians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASI : LSP_RRR<1704, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASIS : LSP_RRR<1705, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASIAA : LSP_RRR<1706, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASIAAS : LSP_RRR<1707, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASIAN : LSP_RRR<1708, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASIANS : LSP_RRR<1709, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUI : LSP_RRR<1712, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUIS : LSP_RRR<1713, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasuis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasuis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUIAA : LSP_RRR<1714, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUIAAS : LSP_RRR<1715, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUIAN : LSP_RRR<1716, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASUIANS : LSP_RRR<1717, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasuians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFS : LSP_RRR<1720, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFRS : LSP_RRR<1721, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfrs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFAAS : LSP_RRR<1722, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFRAAS : LSP_RRR<1723, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfraas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFANS : LSP_RRR<1724, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfans i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHXASFRANS : LSP_RRR<1725, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphxasfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphxasfrans i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUI : LSP_RRR<1728, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUIS : LSP_RRR<1729, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsuis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsuis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUIAA : LSP_RRR<1730, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUIAAS : LSP_RRR<1731, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUIAN : LSP_RRR<1732, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSUIANS : LSP_RRR<1733, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphsuians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSI : LSP_RRR<1736, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssi $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssi i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSIS : LSP_RRR<1737, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSIAA : LSP_RRR<1738, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSIAAS : LSP_RRR<1739, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSIAN : LSP_RRR<1740, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSIANS : LSP_RRR<1741, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUI : LSP_RRR<1744, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssui $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssui i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUIS : LSP_RRR<1745, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssuis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssuis i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUIAA : LSP_RRR<1746, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssuiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssuiaa i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUIAAS : LSP_RRR<1747, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssuiaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUIAN : LSP_RRR<1748, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssuian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssuian i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSUIANS : LSP_RRR<1749, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssuians i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFS : LSP_RRR<1752, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFRS : LSP_RRR<1753, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfrs $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfrs i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFAAS : LSP_RRR<1754, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfaas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFRAAS : LSP_RRR<1755, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfraas i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFANS : LSP_RRR<1756, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfans i32:$RA, i32:$RB))]>;
def LSP_ZVDOTPHSSFRANS : LSP_RRR<1757, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zvdotphssfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zvdotphssfrans i32:$RA, i32:$RB))]>;
def LSP_ZMWLUIS : LSP_RRR<1761, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwluis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwluis i32:$RA, i32:$RB))]>;
def LSP_ZMWLUIAA : LSP_RRR<1762, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwluiaa $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwluiaa i32:$RA, i32:$RB))]>;
def LSP_ZMWLUIAAS : LSP_RRR<1763, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwluiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwluiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWLUIAN : LSP_RRR<1764, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwluian $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwluian i32:$RA, i32:$RB))]>;
def LSP_ZMWLUIANS : LSP_RRR<1765, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwluians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwluians i32:$RA, i32:$RB))]>;
def LSP_ZMWLSIS : LSP_RRR<1769, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsis i32:$RA, i32:$RB))]>;
def LSP_ZMWLSIAAS : LSP_RRR<1771, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWLSIANS : LSP_RRR<1773, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsians i32:$RA, i32:$RB))]>;
def LSP_ZMWLSUIS : LSP_RRR<1777, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsuis $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsuis i32:$RA, i32:$RB))]>;
def LSP_ZMWLSUIAAS : LSP_RRR<1779, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsuiaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsuiaas i32:$RA, i32:$RB))]>;
def LSP_ZMWLSUIANS : LSP_RRR<1781, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwlsuians $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwlsuians i32:$RA, i32:$RB))]>;
def LSP_ZMWSF : LSP_RRR<1784, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsf $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsf i32:$RA, i32:$RB))]>;
def LSP_ZMWSFR : LSP_RRR<1785, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsfr $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsfr i32:$RA, i32:$RB))]>;
def LSP_ZMWSFAAS : LSP_RRR<1786, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsfaas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsfaas i32:$RA, i32:$RB))]>;
def LSP_ZMWSFRAAS : LSP_RRR<1787, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsfraas $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsfraas i32:$RA, i32:$RB))]>;
def LSP_ZMWSFANS : LSP_RRR<1788, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsfans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsfans i32:$RA, i32:$RB))]>;
def LSP_ZMWSFRANS : LSP_RRR<1789, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zmwsfrans $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zmwsfrans i32:$RA, i32:$RB))]>;
def LSP_ZLDDX : LSP_RRR<768, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlddx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlddx i32:$RA, i32:$RB))]>;
def LSP_ZLDD : LSP_RI<769, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zldd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zldd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLDWX : LSP_RRR<770, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zldwx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zldwx i32:$RA, i32:$RB))]>;
def LSP_ZLDW : LSP_RI<771, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zldw $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zldw i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLDHX : LSP_RRR<772, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zldhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zldhx i32:$RA, i32:$RB))]>;
def LSP_ZLDH : LSP_RI<773, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zldh $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zldh i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWGSFDX : LSP_RRR<776, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwgsfdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwgsfdx i32:$RA, i32:$RB))]>;
def LSP_ZLWGSFD : LSP_RI<777, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwgsfd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwgsfd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWWOSDX : LSP_RRR<778, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwwosdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwwosdx i32:$RA, i32:$RB))]>;
def LSP_ZLWWOSD : LSP_RI<779, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwwosd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwwosd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHSPLATWDX : LSP_RRR<780, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhsplatwdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhsplatwdx i32:$RA, i32:$RB))]>;
def LSP_ZLWHSPLATWD : LSP_RI<781, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhsplatwd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhsplatwd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHSPLATDX : LSP_RRR<782, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhsplatdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhsplatdx i32:$RA, i32:$RB))]>;
def LSP_ZLWHSPLATD : LSP_RI<783, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhsplatd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhsplatd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHGWSFDX : LSP_RRR<784, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhgwsfdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhgwsfdx i32:$RA, i32:$RB))]>;
def LSP_ZLWHGWSFD : LSP_RI<785, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhgwsfd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhgwsfd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHEDX : LSP_RRR<786, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhedx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhedx i32:$RA, i32:$RB))]>;
def LSP_ZLWHED : LSP_RI<787, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhed $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhed i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHOSDX : LSP_RRR<788, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhosdx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhosdx i32:$RA, i32:$RB))]>;
def LSP_ZLWHOSD : LSP_RI<789, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhosd $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhosd i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHOUDX : LSP_RRR<790, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhoudx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhoudx i32:$RA, i32:$RB))]>;
def LSP_ZLWHOUD : LSP_RI<791, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhoud $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhoud i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHX : LSP_RRR<792, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhx i32:$RA, i32:$RB))]>;
def LSP_ZLWH : LSP_RI<793, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwh $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwh i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWWX : LSP_RRR<794, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwwx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwwx i32:$RA, i32:$RB))]>;
def LSP_ZLWW : LSP_RI<795, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlww $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlww i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHGWSFX : LSP_RRR<796, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlhgwsfx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlhgwsfx i32:$RA, i32:$RB))]>;
def LSP_ZLHGWSF : LSP_RI<797, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlhgwsf $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlhgwsf i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHHSPLATX : LSP_RRR<798, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlhhsplatx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlhhsplatx i32:$RA, i32:$RB))]>;
def LSP_ZLHHSPLAT : LSP_RI<799, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlhhsplat $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlhhsplat i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZSTDDX : LSP_RRR<800, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstddx $RT, $RA, $RB", [(int_ppc_lsp_zstddx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDD : LSP_RI<801, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstdd $RT, $RA, $UIMM", [(int_ppc_lsp_zstdd i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTDWX : LSP_RRR<802, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstdwx $RT, $RA, $RB", [(int_ppc_lsp_zstdwx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDW : LSP_RI<803, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstdw $RT, $RA, $UIMM", [(int_ppc_lsp_zstdw i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTDHX : LSP_RRR<804, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstdhx $RT, $RA, $RB", [(int_ppc_lsp_zstdhx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDH : LSP_RI<805, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstdh $RT, $RA, $UIMM", [(int_ppc_lsp_zstdh i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHEDX : LSP_RRR<808, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwhedx $RT, $RA, $RB", [(int_ppc_lsp_zstwhedx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWHED : LSP_RI<809, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstwhed $RT, $RA, $UIMM", [(int_ppc_lsp_zstwhed i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHODX : LSP_RRR<810, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zstwhodx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zstwhodx i32:$RA, i32:$RB))]>;
def LSP_ZSTWHOD : LSP_RI<811, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zstwhod $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zstwhod i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHHEX : LSP_RRR<816, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhex $RT, $RA, $RB", [(int_ppc_lsp_zlhhex i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHE : LSP_RI<817, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhhe $RT, $RA, $UIMM", [(int_ppc_lsp_zlhhe i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZLHHOSX : LSP_RRR<818, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhosx $RT, $RA, $RB", [(int_ppc_lsp_zlhhosx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHOS : LSP_RI<819, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhhos $RT, $RA, $UIMM", [(int_ppc_lsp_zlhhos i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZLHHOUX : LSP_RRR<820, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhoux $RT, $RA, $RB", [(int_ppc_lsp_zlhhoux i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHOU : LSP_RI<821, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhhou $RT, $RA, $UIMM", [(int_ppc_lsp_zlhhou i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTHEX : LSP_RRR<824, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zsthex $RT, $RA, $RB", [(int_ppc_lsp_zsthex i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTHE : LSP_RI<825, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zsthe $RT, $RA, $UIMM", [(int_ppc_lsp_zsthe i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTHOX : LSP_RRR<826, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zsthox $RT, $RA, $RB", [(int_ppc_lsp_zsthox i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTHO : LSP_RI<827, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstho $RT, $RA, $UIMM", [(int_ppc_lsp_zstho i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHX : LSP_RRR<828, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwhx $RT, $RA, $RB", [(int_ppc_lsp_zstwhx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWH : LSP_RI<829, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstwh $RT, $RA, $UIMM", [(int_ppc_lsp_zstwh i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWWX : LSP_RRR<830, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwwx $RT, $RA, $RB", [(int_ppc_lsp_zstwwx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWW : LSP_RI<831, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstww $RT, $RA, $UIMM", [(int_ppc_lsp_zstww i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZLDDMX : LSP_RRR<832, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlddmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlddmx i32:$RA, i32:$RB))]>;
def LSP_ZLDDU : LSP_RI<833, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlddu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlddu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLDWMX : LSP_RRR<834, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zldwmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zldwmx i32:$RA, i32:$RB))]>;
def LSP_ZLDWU : LSP_RI<835, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zldwu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zldwu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLDHMX : LSP_RRR<836, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zldhmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zldhmx i32:$RA, i32:$RB))]>;
def LSP_ZLDHU : LSP_RI<837, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zldhu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zldhu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWGSFDMX : LSP_RRR<840, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwgsfdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwgsfdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWGSFDU : LSP_RI<841, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwgsfdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwgsfdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWWOSDMX : LSP_RRR<842, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwwosdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwwosdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWWOSDU : LSP_RI<843, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwwosdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwwosdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHSPLATWDMX : LSP_RRR<844, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhsplatwdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhsplatwdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHSPLATWDU : LSP_RI<845, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhsplatwdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhsplatwdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHSPLATDMX : LSP_RRR<846, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhsplatdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhsplatdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHSPLATDU : LSP_RI<847, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhsplatdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhsplatdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHGWSFDMX : LSP_RRR<848, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhgwsfdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhgwsfdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHGWSFDU : LSP_RI<849, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhgwsfdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhgwsfdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHEDMX : LSP_RRR<850, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhedmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhedmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHEDU : LSP_RI<851, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhedu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhedu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHOSDMX : LSP_RRR<852, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhosdmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhosdmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHOSDU : LSP_RI<853, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhosdu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhosdu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHOUDMX : LSP_RRR<854, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhoudmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhoudmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHOUDU : LSP_RI<855, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhoudu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhoudu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWHMX : LSP_RRR<856, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwhmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwhmx i32:$RA, i32:$RB))]>;
def LSP_ZLWHU : LSP_RI<857, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwhu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwhu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLWWMX : LSP_RRR<858, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlwwmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlwwmx i32:$RA, i32:$RB))]>;
def LSP_ZLWWU : LSP_RI<859, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlwwu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlwwu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHGWSFMX : LSP_RRR<860, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlhgwsfmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlhgwsfmx i32:$RA, i32:$RB))]>;
def LSP_ZLHGWSFU : LSP_RI<861, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlhgwsfu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlhgwsfu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHHSPLATMX : LSP_RRR<862, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zlhhsplatmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zlhhsplatmx i32:$RA, i32:$RB))]>;
def LSP_ZLHHSPLATU : LSP_RI<863, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zlhhsplatu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zlhhsplatu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZSTDDMX : LSP_RRR<864, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstddmx $RT, $RA, $RB", [(int_ppc_lsp_zstddmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDDU : LSP_RI<865, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstddu $RT, $RA, $UIMM", [(int_ppc_lsp_zstddu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTDWMX : LSP_RRR<866, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstdwmx $RT, $RA, $RB", [(int_ppc_lsp_zstdwmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDWU : LSP_RI<867, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstdwu $RT, $RA, $UIMM", [(int_ppc_lsp_zstdwu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTDHMX : LSP_RRR<868, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstdhmx $RT, $RA, $RB", [(int_ppc_lsp_zstdhmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTDHU : LSP_RI<869, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstdhu $RT, $RA, $UIMM", [(int_ppc_lsp_zstdhu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHEDMX : LSP_RRR<872, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwhedmx $RT, $RA, $RB", [(int_ppc_lsp_zstwhedmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWHEDU : LSP_RI<873, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstwhedu $RT, $RA, $UIMM", [(int_ppc_lsp_zstwhedu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHODMX : LSP_RRR<874, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),
    "zstwhodmx $RT, $RA, $RB", [(set i32:$RT, (int_ppc_lsp_zstwhodmx i32:$RA, i32:$RB))]>;
def LSP_ZSTWHODU : LSP_RI<875, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),
    "zstwhodu $RT, $RA, $UIMM", [(set i32:$RT, (int_ppc_lsp_zstwhodu i32:$RA, u5imm_timm:$UIMM))]>;
def LSP_ZLHHEMX : LSP_RRR<880, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhemx $RT, $RA, $RB", [(int_ppc_lsp_zlhhemx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHEU : LSP_RI<881, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhheu $RT, $RA, $UIMM", [(int_ppc_lsp_zlhheu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZLHHOSMX : LSP_RRR<882, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhosmx $RT, $RA, $RB", [(int_ppc_lsp_zlhhosmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHOSU : LSP_RI<883, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhhosu $RT, $RA, $UIMM", [(int_ppc_lsp_zlhhosu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZLHHOUMX : LSP_RRR<884, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zlhhoumx $RT, $RA, $RB", [(int_ppc_lsp_zlhhoumx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZLHHOUU : LSP_RI<885, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zlhhouu $RT, $RA, $UIMM", [(int_ppc_lsp_zlhhouu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTHEMX : LSP_RRR<888, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zsthemx $RT, $RA, $RB", [(int_ppc_lsp_zsthemx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTHEU : LSP_RI<889, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstheu $RT, $RA, $UIMM", [(int_ppc_lsp_zstheu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTHOMX : LSP_RRR<890, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zsthomx $RT, $RA, $RB", [(int_ppc_lsp_zsthomx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTHOU : LSP_RI<891, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zsthou $RT, $RA, $UIMM", [(int_ppc_lsp_zsthou i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWHMX : LSP_RRR<892, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwhmx $RT, $RA, $RB", [(int_ppc_lsp_zstwhmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWHU : LSP_RI<893, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstwhu $RT, $RA, $UIMM", [(int_ppc_lsp_zstwhu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
def LSP_ZSTWWMX : LSP_RRR<894, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),
    "zstwwmx $RT, $RA, $RB", [(int_ppc_lsp_zstwwmx i32:$RT, i32:$RA, i32:$RB)]>;
def LSP_ZSTWWU : LSP_RI<895, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),
    "zstwwu $RT, $RA, $UIMM", [(int_ppc_lsp_zstwwu i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;
}
