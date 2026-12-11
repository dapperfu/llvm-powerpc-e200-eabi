#!/usr/bin/env python3
"""Transcribe LSPAPURM Table 15 from a pdftotext dump into TableGen."""

import re
import sys

FIELDS = {"RD", "RA", "RB", "RS", "UIMM", "SIMM", "crfD"}


def rows_from(path):
    lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
    start = next(i for i, line in enumerate(lines) if "Table 15 shows" in line)
    found = []
    for line in lines[start:]:
        if re.match(r"\s*Appendix\b", line):
            break
        match = re.match(r"\s*([a-z][a-z0-9.]*)\s+(.*)$", line)
        if not match:
            continue
        name, rest = match.group(1), match.group(2)
        tokens = rest.split()
        if not tokens or tokens[0] != "4":
            continue
        fields = []
        bits = []
        bf = None
        for token in tokens[1:]:
            if token in FIELDS:
                fields.append(token)
            elif re.fullmatch(r"[01]{2}", token) and "crfD" in fields and bf is None:
                bf = token
            elif re.fullmatch(r"[01]+", token):
                bits.append(token)
                width = sum(len(part) for part in bits)
                if width in (11, 16):
                    break
            else:
                break
        if not fields:
            continue
        found.append((name, fields, bits, bf))
    unique = []
    seen = set()
    for row in found:
        if row[0] in seen:
            continue
        seen.add(row[0])
        unique.append(row)
    return unique


def xo_of(bits):
    if len(bits) == 2 and len(bits[0]) == 4 and len(bits[1]) == 7:
        return None, int("".join(bits), 2)
    if len(bits) == 3 and len(bits[0]) == 5 and len(bits[1]) == 4 and len(bits[2]) == 7:
        return int(bits[0], 2), int(bits[1] + bits[2], 2)
    raise ValueError(bits)


def main():
    src, td_path, intr_path, builtin_path, test_path = sys.argv[1:6]
    parsed = []
    for name, fields, bits, bf in rows_from(src):
        sub, xo = xo_of(bits)
        parsed.append((name, tuple(fields), sub, xo, bf))

    td = []
    td.append("// Generated from LSPAPURM Table 15. Do not edit by hand.")
    td.append("// Reference: [Req: SRS239], plans/2026-12-10_lsp-spe2.md")
    td.append("// Reference: e200_references/instructions/LSPAPURM.pdf, Table 15")
    td.append("")
    td.append("class LSP_RRR<bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>")
    td.append("    : I<4, outs, ins, asmstr, IIC_IntSimple> {")
    td.append("  bits<5> RT;")
    td.append("  bits<5> RA;")
    td.append("  bits<5> RB;")
    td.append("  let Pattern = pattern;")
    td.append("  let Inst{6...10} = RT;")
    td.append("  let Inst{11...15} = RA;")
    td.append("  let Inst{16...20} = RB;")
    td.append("  let Inst{21...31} = xo;")
    td.append("}")
    td.append("class LSP_RR<bits<5> sub, bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>")
    td.append("    : I<4, outs, ins, asmstr, IIC_IntSimple> {")
    td.append("  bits<5> RT;")
    td.append("  bits<5> RA;")
    td.append("  let Pattern = pattern;")
    td.append("  let Inst{6...10} = RT;")
    td.append("  let Inst{11...15} = RA;")
    td.append("  let Inst{16...20} = sub;")
    td.append("  let Inst{21...31} = xo;")
    td.append("}")
    td.append("class LSP_RI<bits<11> xo, dag outs, dag ins, string asmstr, list<dag> pattern>")
    td.append("    : I<4, outs, ins, asmstr, IIC_IntSimple> {")
    td.append("  bits<5> RT;")
    td.append("  bits<5> RA;")
    td.append("  bits<5> UIMM;")
    td.append("  let Pattern = pattern;")
    td.append("  let Inst{6...10} = RT;")
    td.append("  let Inst{11...15} = RA;")
    td.append("  let Inst{16...20} = UIMM;")
    td.append("  let Inst{21...31} = xo;")
    td.append("}")
    td.append("class LSP_SIMM<bits<5> sub, bits<11> xo, dag outs, dag ins, string asmstr>")
    td.append("    : I<4, outs, ins, asmstr, IIC_IntSimple> {")
    td.append("  bits<5> RT;")
    td.append("  bits<5> SIMM;")
    td.append("  let Inst{6...10} = RT;")
    td.append("  let Inst{11...15} = SIMM;")
    td.append("  let Inst{16...20} = sub;")
    td.append("  let Inst{21...31} = xo;")
    td.append("}")
    td.append("class LSP_CR<bits<2> bf, bits<11> xo, dag outs, dag ins, string asmstr>")
    td.append("    : I<4, outs, ins, asmstr, IIC_IntCompare> {")
    td.append("  bits<3> crD;")
    td.append("  bits<5> RA;")
    td.append("  bits<5> RB;")
    td.append("  let Inst{6...8} = crD;")
    td.append("  let Inst{9...10} = bf;")
    td.append("  let Inst{11...15} = RA;")
    td.append("  let Inst{16...20} = RB;")
    td.append("  let Inst{21...31} = xo;")
    td.append("}")
    td.append("")
    td.append("let DecoderNamespace = \"LSP\", Predicates = [HasLSP], hasSideEffects = 1 in {")
    intr = []
    intr.append("// Generated from LSPAPURM Table 15.")
    intr.append("// Reference: [Req: SRS239], plans/2026-12-10_lsp-spe2.md")
    intr.append("let TargetPrefix = \"ppc\" in {")
    builtins = []
    test = []
    test.append("// RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z425n3 --show-encoding %s | FileCheck %s")
    test.append("// RUN: not llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z710n3 %s 2>&1 | FileCheck %s --check-prefix=NOLSP")
    test.append("")
    for name, fields, sub, xo, bf in parsed:
        ident = "LSP_" + name.upper().replace(".", "_")
        intrinsic = "int_ppc_lsp_" + name.replace(".", "_")
        builtin = "__builtin_lsp_" + name.replace(".", "_")
        if fields == ("RD", "RA", "RB"):
            td.append(
                "def %s : LSP_RRR<%d, (outs gprc:$RT), (ins gprc:$RA, gprc:$RB),"
                % (ident, xo)
            )
            td.append('    "%s $RT, $RA, $RB", [(set i32:$RT, (%s i32:$RA, i32:$RB))]>;' % (name, intrinsic))
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrHasSideEffects]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "iii", "")' % builtin)
            word = (4 << 26) | (3 << 21) | (4 << 16) | (5 << 11) | xo
            test.append("// CHECK: %s 3, 4, 5" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 4, 5" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
        elif fields == ("RS", "RA", "RB"):
            td.append(
                "def %s : LSP_RRR<%d, (outs), (ins gprc:$RT, gprc:$RA, gprc:$RB),"
                % (ident, xo)
            )
            td.append('    "%s $RT, $RA, $RB", [(%s i32:$RT, i32:$RA, i32:$RB)]>;' % (name, intrinsic))
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrHasSideEffects]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "viii", "")' % builtin)
            word = (4 << 26) | (3 << 21) | (4 << 16) | (5 << 11) | xo
            test.append("// CHECK: %s 3, 4, 5" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 4, 5" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
        elif fields == ("RD", "RA", "UIMM"):
            td.append(
                "def %s : LSP_RI<%d, (outs gprc:$RT), (ins gprc:$RA, u5imm:$UIMM),"
                % (ident, xo)
            )
            td.append(
                '    "%s $RT, $RA, $UIMM", [(set i32:$RT, (%s i32:$RA, u5imm_timm:$UIMM))]>;'
                % (name, intrinsic)
            )
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrHasSideEffects, ImmArg<ArgIndex<1>>]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "iii", "")' % builtin)
            word = (4 << 26) | (3 << 21) | (4 << 16) | (1 << 11) | xo
            test.append("// CHECK: %s 3, 4, 1" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 4, 1" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
        elif fields == ("RS", "RA", "UIMM"):
            td.append(
                "def %s : LSP_RI<%d, (outs), (ins gprc:$RT, gprc:$RA, u5imm:$UIMM),"
                % (ident, xo)
            )
            td.append('    "%s $RT, $RA, $UIMM", [(%s i32:$RT, i32:$RA, u5imm_timm:$UIMM)]>;' % (name, intrinsic))
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[], [llvm_i32_ty, llvm_i32_ty, llvm_i32_ty], [IntrHasSideEffects, ImmArg<ArgIndex<2>>]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "viii", "")' % builtin)
            word = (4 << 26) | (3 << 21) | (4 << 16) | (1 << 11) | xo
            test.append("// CHECK: %s 3, 4, 1" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 4, 1" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
        elif fields == ("RD", "RA"):
            td.append(
                "def %s : LSP_RR<%d, %d, (outs gprc:$RT), (ins gprc:$RA),"
                % (ident, sub, xo)
            )
            td.append('    "%s $RT, $RA", [(set i32:$RT, (%s i32:$RA))]>;' % (name, intrinsic))
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrHasSideEffects]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "ii", "")' % builtin)
            word = (4 << 26) | (3 << 21) | (4 << 16) | (sub << 11) | xo
            test.append("// CHECK: %s 3, 4" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 4" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
        elif fields == ("RD", "SIMM"):
            td.append(
                "def %s : LSP_SIMM<%d, %d, (outs gprc:$RT), (ins s5imm:$SIMM),"
                % (ident, sub, xo)
            )
            td.append('    "%s $RT, $SIMM">;' % name)
            word = (4 << 26) | (3 << 21) | (1 << 16) | (sub << 11) | xo
            test.append("// CHECK: %s 3, 1" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 3, 1" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[llvm_i32_ty], [llvm_i32_ty], [IntrHasSideEffects, ImmArg<ArgIndex<0>>]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "ii", "")' % builtin)
        elif fields == ("crfD", "RA", "RB"):
            td.append(
                "def %s : LSP_CR<%d, %d, (outs crrc:$crD), (ins gprc:$RA, gprc:$RB),"
                % (ident, int(bf, 2), xo)
            )
            td.append('    "%s $crD, $RA, $RB">;' % name)
            word = (4 << 26) | (1 << 23) | (int(bf, 2) << 21) | (4 << 16) | (5 << 11) | xo
            test.append("// CHECK: %s 1, 4, 5" % name)
            test.append("// CHECK-SAME: encoding: [0x%02x,0x%02x,0x%02x,0x%02x]" % tuple(word.to_bytes(4, "big")))
            test.append("         %s 1, 4, 5" % name)
            test.append("// NOLSP: {{.*}}%s" % name)
            intr.append(
                '  def %s : ClangBuiltin<"%s">, Intrinsic<[llvm_i32_ty], [llvm_i32_ty, llvm_i32_ty], [IntrHasSideEffects]>;'
                % (intrinsic, builtin)
            )
            builtins.append('BUILTIN(%s, "iii", "")' % builtin)
        else:
            raise SystemExit("unhandled %s %s" % (name, fields))
    td.append("}")
    intr.append("}")
    open(td_path, "w", encoding="utf-8").write("\n".join(td) + "\n")
    open(intr_path, "w", encoding="utf-8").write("\n".join(intr) + "\n")
    open(builtin_path, "w", encoding="utf-8").write("\n".join(builtins) + "\n")
    open(test_path, "w", encoding="utf-8").write("\n".join(test) + "\n")
    print(len(parsed))


if __name__ == "__main__":
    main()
