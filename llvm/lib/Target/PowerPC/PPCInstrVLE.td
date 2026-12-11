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
let DecoderNamespace = "VLE", Predicates = [HasVLE], AddedComplexity = 20 in {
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
}
