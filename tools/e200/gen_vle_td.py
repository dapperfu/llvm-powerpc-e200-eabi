# Purpose: Generate the VLE TableGen fragment from the VLEPEM opcode table.
# Rationale: Assembler, disassembler, and printer have to share one encoding of each e_ and se_ instruction.
# Assumptions: vle_opcodes.tsv is the Appendix B table. Operand positions are the Appendix A diagrams. The seven D-form loads and stores already live in PPCInstrVLE.td.
# Constraints: A row that is not an e_ or se_ mnemonic stays in the classic decoder. A second opcode for one mnemonic is skipped. No encoding is invented for a form this script does not know.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A and Appendix B
# Reference: Req: SRS031, SRS049, SRS050, plans/20261210_213234_e200-all-llvm-tools.md
"""Generate PPCInstrVLEGen.td from tools/e200/vle_opcodes.tsv."""

import os
import sys

TABLE = os.path.join(os.path.dirname(__file__), "vle_opcodes.tsv")

EXISTING = {
    "e_lbz",
    "e_stb",
    "e_lha",
    "e_lhz",
    "e_lwz",
    "e_sth",
    "e_stw",
}
# Purpose: Give a D8 update form the tied base result Book E uses.
# Rationale: setDesc from stwu onto e_stwu drops the r1 definition unless e_stwu defines that base.
# Assumptions: Only these seven write rA. e_lmw and e_stmw do not.
# Constraints: A load's first result stays the data register. The tie is the address sub-operand.
# Reference: plans/20261216_224711_vle-r1-store-update.md
# Reference: Req: SRS061, SRS073
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.4.1
D8_UPDATE_LOAD = {"e_lbzu", "e_lhzu", "e_lhau", "e_lwzu"}
D8_UPDATE_STORE = {"e_stbu", "e_sthu", "e_stwu"}
WIDTH16 = {"C", "BD8", "SD4", "IM5", "OIM5", "IM7", "R", "RR"}
RC_BIT = {"SCI8": 20, "RR": 7, "OIM5": 6, "X": 31}
SCI8_LOGICAL = {"e_andi", "e_ori", "e_xori"}
SCI8_COMPARE = {"e_cmpi", "e_cmpli"}
I16_ARITH = {"e_add2i", "e_add2is", "e_mull2i"}
I16_UNSIGNED = {"e_cmpl16i", "e_cmphl16i"}
RR_COMPARE = {"se_cmp", "se_cmph", "se_cmphl", "se_cmpl"}
IM5_TEST = {"se_cmpi", "se_btsti"}
R_SOURCE = {"se_mtlr", "se_mtctr"}
X_COMPARE = {"e_cmph", "e_cmphl"}
X_REG = {"e_rlw"}
X_IMM = {"e_rlwi", "e_slwi", "e_srwi"}


def stem(mnemonic):
    return mnemonic.replace("[.]", "").replace("[l]", "").replace("[o]", "")


def base_name(asm):
    return asm[:-1] if asm.endswith(".") else asm


def variants(mnemonic):
    """Expand [.] and [l] into the mnemonics VLEPEM prints."""
    rc_opt = "[.]" in mnemonic
    lk_opt = "[l]" in mnemonic
    base = stem(mnemonic)
    found = []
    for rc in ((0, 1) if rc_opt else (None,)):
        for lk in ((0, 1) if lk_opt else (None,)):
            name = base
            if rc == 1:
                name += "."
            if lk == 1:
                if name.endswith("bc"):
                    name = name[:-1] + "cl"
                else:
                    name += "l"
            found.append((name, rc, lk))
    return found


def def_name(asm):
    text = asm.upper()
    if text.endswith("."):
        text = text[:-1] + "_rec"
    return text


def parse_word(text, width):
    if "-" in text:
        raw = int(text.replace("-", "0"), 16)
        if width == 16:
            return (raw >> 16) & 0xFFFF
        return raw
    return int(text, 16)


def set_ppc_bit(word, width, bit):
    return word | (1 << ((width - 1) - bit))


def field_value(word, width, hi, lo):
    nbits = lo - hi + 1
    return (word >> ((width - 1) - lo)) & ((1 << nbits) - 1)


def load_rows():
    rows = []
    with open(TABLE, encoding="utf-8") as handle:
        next(handle)
        for line in handle:
            mnemonic, form, opcode = line.rstrip("\n").split("\t")
            rows.append((mnemonic, form, opcode))
    return rows


def contig(name, ty, width, hi, lo, role):
    return {
        "name": name,
        "ty": ty,
        "width": width,
        "slices": [(hi, lo)],
        "role": role,
    }


def split(name, ty, width, slices, role):
    return {
        "name": name,
        "ty": ty,
        "width": width,
        "slices": slices,
        "role": role,
    }


def layout(asm, form):
    """Return outs, ins fields, assembly text, itinerary, and flags for one mnemonic."""
    name = base_name(asm)
    fields = []
    flags = []
    itin = "IIC_IntGeneral"
    asm_ops = ""
    mem = None
    tied_base = None

    if form == "D":
        fields = [
            contig("RD", "gprc", 5, 6, 10, "out"),
            contig("RA", "gprc", 5, 11, 15, "in"),
            contig("SI", "s16imm", 16, 16, 31, "in"),
        ]
        asm_ops = "$RD, $RA, $SI"
    elif form == "D8":
        store = name.startswith("e_st")
        reg = "RS" if store else "RD"
        fields = [
            contig(reg, "gprc", 5, 6, 10, "in" if store else "out"),
            contig("D", "s8imm", 8, 24, 31, "in"),
            contig("RA", "gprc", 5, 11, 15, "in"),
        ]
        mem = "memri8"
        asm_ops = "$%s, $addr" % reg
        itin = "IIC_LdStStore" if store else "IIC_LdStLoad"
        flags.append("mayStore" if store else "mayLoad")
        if name in D8_UPDATE_LOAD:
            tied_base = "ea_result"
        elif name in D8_UPDATE_STORE:
            tied_base = "ea_res"
    elif form == "SCI8" and name in SCI8_COMPARE:
        fields = [
            contig("BF", "u2imm", 2, 9, 10, "in"),
            contig("RA", "gprc", 5, 11, 15, "in"),
            contig("IMM", "vlesci8", 11, 21, 31, "in"),
        ]
        asm_ops = "$BF, $RA, $IMM"
        itin = "IIC_BrCR"
    elif form == "SCI8" and name in SCI8_LOGICAL:
        fields = [
            contig("RS", "gprc", 5, 6, 10, "in"),
            contig("RA", "gprc", 5, 11, 15, "out"),
            contig("IMM", "vlesci8", 11, 21, 31, "in"),
        ]
        asm_ops = "$RA, $RS, $IMM"
    elif form == "SCI8":
        fields = [
            contig("RD", "gprc", 5, 6, 10, "out"),
            contig("RA", "gprc", 5, 11, 15, "in"),
            contig("IMM", "vlesci8", 11, 21, 31, "in"),
        ]
        asm_ops = "$RD, $RA, $IMM"
    elif form in ("I16A", "IA16") and name in I16_ARITH:
        fields = [
            contig("RA", "gprc", 5, 11, 15, "out"),
            split("SI", "vlesplit16d", 16, [(6, 10, 15, 11), (21, 31, 10, 0)], "in"),
        ]
        asm_ops = "$RA, $SI"
    elif form in ("I16A", "IA16"):
        imm_ty = "vlesplit16d_u" if name in I16_UNSIGNED else "vlesplit16d"
        imm = "UI" if name in I16_UNSIGNED else "SI"
        fields = [
            contig("RA", "gprc", 5, 11, 15, "in"),
            split(imm, imm_ty, 16, [(6, 10, 15, 11), (21, 31, 10, 0)], "in"),
        ]
        asm_ops = "$RA, $%s" % imm
        itin = "IIC_BrCR"
    elif form == "I16L":
        fields = [
            contig("RD", "gprc", 5, 6, 10, "out"),
            split("UI", "vlesplit16a_u", 16, [(11, 15, 15, 11), (21, 31, 10, 0)], "in"),
        ]
        asm_ops = "$RD, $UI"
    elif form == "LI20":
        fields = [
            contig("RD", "gprc", 5, 6, 10, "out"),
            split(
                "LI",
                "s20imm",
                20,
                [(17, 20, 19, 16), (11, 15, 15, 11), (21, 31, 10, 0)],
                "in",
            ),
        ]
        asm_ops = "$RD, $LI"
    elif form == "M":
        fields = [
            contig("RS", "gprc", 5, 6, 10, "in"),
            contig("RA", "gprc", 5, 11, 15, "out"),
            contig("SH", "u5imm", 5, 16, 20, "in"),
            contig("MB", "u5imm", 5, 21, 25, "in"),
            contig("ME", "u5imm", 5, 26, 30, "in"),
        ]
        asm_ops = "$RA, $RS, $SH, $MB, $ME"
    elif form == "BD24":
        fields = [contig("BD", "vlebr24", 24, 7, 30, "in")]
        asm_ops = "$BD"
        itin = "IIC_BrB"
        flags.extend(_branch_flags(name))
    elif form == "BD15":
        fields = [
            contig("BO", "u2imm", 2, 10, 11, "in"),
            contig("BI", "u4imm", 4, 12, 15, "in"),
            contig("BD", "vlebr15", 15, 16, 30, "in"),
        ]
        asm_ops = "$BO, $BI, $BD"
        itin = "IIC_BrB"
        flags.extend(_branch_flags(name))
    elif form == "X" and name in X_COMPARE:
        fields = [
            contig("CRD", "crrc", 3, 6, 8, "out"),
            contig("RA", "gprc", 5, 11, 15, "in"),
            contig("RB", "gprc", 5, 16, 20, "in"),
        ]
        asm_ops = "$CRD, $RA, $RB"
        itin = "IIC_BrCR"
    elif form == "X" and name in X_REG:
        fields = [
            contig("RS", "gprc", 5, 6, 10, "in"),
            contig("RA", "gprc", 5, 11, 15, "out"),
            contig("RB", "gprc", 5, 16, 20, "in"),
        ]
        asm_ops = "$RA, $RS, $RB"
    elif form == "X" and name in X_IMM:
        fields = [
            contig("RS", "gprc", 5, 6, 10, "in"),
            contig("RA", "gprc", 5, 11, 15, "out"),
            contig("SH", "u5imm", 5, 16, 20, "in"),
        ]
        asm_ops = "$RA, $RS, $SH"
    elif form == "XL" and name == "e_mcrf":
        fields = [
            contig("CRD", "crrc", 3, 6, 8, "out"),
            contig("CRS", "crrc", 3, 11, 13, "in"),
        ]
        asm_ops = "$CRD, $CRS"
        itin = "IIC_BrCR"
    elif form == "XL":
        fields = [
            contig("CRBD", "crbitrc", 5, 6, 10, "out"),
            contig("CRBA", "crbitrc", 5, 11, 15, "in"),
            contig("CRBB", "crbitrc", 5, 16, 20, "in"),
        ]
        asm_ops = "$CRBD, $CRBA, $CRBB"
        itin = "IIC_BrCR"
    elif form == "RR" and name == "se_mfar":
        fields = [
            contig("ARY", "vleary", 4, 8, 11, "in"),
            contig("RX", "vlerx", 4, 12, 15, "out"),
        ]
        asm_ops = "$RX, $ARY"
    elif form == "RR" and name == "se_mtar":
        fields = [
            contig("RY", "vlerx", 4, 8, 11, "in"),
            contig("ARX", "vleary", 4, 12, 15, "out"),
        ]
        asm_ops = "$ARX, $RY"
    elif form == "RR" and name in RR_COMPARE:
        fields = [
            contig("RX", "vlerx", 4, 12, 15, "in"),
            contig("RY", "vlerx", 4, 8, 11, "in"),
        ]
        asm_ops = "$RX, $RY"
        itin = "IIC_BrCR"
    elif form == "RR":
        fields = [
            contig("RX", "vlerx", 4, 12, 15, "out"),
            contig("RY", "vlerx", 4, 8, 11, "in"),
        ]
        asm_ops = "$RX, $RY"
    elif form == "R" and name in R_SOURCE:
        fields = [contig("RX", "vlerx", 4, 12, 15, "in")]
        asm_ops = "$RX"
    elif form == "R":
        fields = [contig("RX", "vlerx", 4, 12, 15, "out")]
        asm_ops = "$RX"
    elif form == "IM5" and name in IM5_TEST:
        fields = [
            contig("UI", "u5imm", 5, 7, 11, "in"),
            contig("RX", "vlerx", 4, 12, 15, "in"),
        ]
        asm_ops = "$RX, $UI"
        itin = "IIC_BrCR"
    elif form == "IM5":
        fields = [
            contig("RX", "vlerx", 4, 12, 15, "out"),
            contig("UI", "u5imm", 5, 7, 11, "in"),
        ]
        asm_ops = "$RX, $UI"
    elif form == "OIM5" and name == "se_cmpli":
        fields = [
            contig("UI", "vleoim5", 5, 7, 11, "in"),
            contig("RX", "vlerx", 4, 12, 15, "in"),
        ]
        asm_ops = "$RX, $UI"
        itin = "IIC_BrCR"
    elif form == "OIM5":
        fields = [
            contig("RX", "vlerx", 4, 12, 15, "out"),
            contig("UI", "vleoim5", 5, 7, 11, "in"),
        ]
        asm_ops = "$RX, $UI"
    elif form == "IM7":
        fields = [
            contig("RX", "vlerx", 4, 12, 15, "out"),
            contig("UI", "u7imm", 7, 5, 11, "in"),
        ]
        asm_ops = "$RX, $UI"
    elif form == "SD4":
        mem = {
            "se_lbz": "memsd4b",
            "se_stb": "memsd4b",
            "se_lhz": "memsd4h",
            "se_sth": "memsd4h",
            "se_lwz": "memsd4w",
            "se_stw": "memsd4w",
        }.get(name)
        if mem is None:
            return None
        store = name.startswith("se_st")
        fields = [
            contig("SD", "sd4", 4, 4, 7, "in"),
            contig("RZ", "vlerx", 4, 8, 11, "in" if store else "out"),
            contig("RX", "vlerx", 4, 12, 15, "in"),
        ]
        asm_ops = "$RZ, $addr"
        itin = "IIC_LdStStore" if store else "IIC_LdStLoad"
        flags.append("mayStore" if store else "mayLoad")
    elif form == "BD8" and name == "se_bc":
        fields = [
            contig("BO", "u1imm", 1, 5, 5, "in"),
            contig("BI", "u2imm", 2, 6, 7, "in"),
            contig("BD", "vlebr8", 8, 8, 15, "in"),
        ]
        asm_ops = "$BO, $BI, $BD"
        itin = "IIC_BrB"
        flags.append("isBranch")
    elif form == "BD8":
        fields = [contig("BD", "vlebr8", 8, 8, 15, "in")]
        asm_ops = "$BD"
        itin = "IIC_BrB"
        flags.extend(_branch_flags(name))
    elif form == "C":
        itin = "IIC_BrB" if name.startswith("se_b") or name.startswith("se_rf") or name == "se_sc" else "IIC_IntGeneral"
        flags.extend(_c_flags(name))
    else:
        return None

    return {
        "fields": fields,
        "asm": asm_ops,
        "itin": itin,
        "flags": flags,
        "mem": mem,
        "tied_base": tied_base,
    }


def _branch_flags(name):
    if name in ("e_bl", "se_bl", "e_bcl"):
        return ["isCall", "isBranch"]
    if name in ("e_b", "se_b"):
        return ["isBranch", "isTerminator", "isBarrier"]
    # Purpose: Keep a converted conditional branch at the end of its block.
    # Rationale: analyzeBranch does not recognize e_bc. Without the terminator flag the block is a fall-through and the verifier rejects the taken successor.
    # Assumptions: e_bc replaces Book E BCC. The untaken path still falls through, so e_bc is not a barrier.
    # Constraints: se_bc is left as a plain branch.
    # Reference: Req: SRS061, SRS073, plans/20261216_224711_vle-r1-store-update.md
    # Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3.2
    if name == "e_bc":
        return ["isBranch", "isTerminator"]
    if name == "se_bc":
        return ["isBranch"]
    return ["isBranch"]


def _c_flags(name):
    if name == "se_blr":
        return ["isReturn", "isTerminator", "isBarrier", "isBranch", "isIndirectBranch"]
    if name == "se_blrl":
        return ["isCall", "isTerminator", "isBarrier", "isIndirectBranch"]
    if name == "se_bctr":
        return ["isBranch", "isTerminator", "isBarrier", "isIndirectBranch"]
    if name == "se_bctrl":
        return ["isCall", "isTerminator", "isBarrier", "isIndirectBranch"]
    if name in ("se_rfi", "se_rfci", "se_rfdi", "se_rfmci"):
        return ["isReturn", "isTerminator", "isBarrier"]
    if name == "se_sc":
        return ["isCall"]
    if name == "se_illegal":
        return ["isTrap"]
    return []


def covered_bits(fields):
    bits = set()
    for field in fields:
        for sl in field["slices"]:
            hi, lo = sl[0], sl[1]
            bits.update(range(hi, lo + 1))
    return bits


def fixed_ranges(width, variable, skip_through):
    ranges = []
    bit = 0
    while bit < width:
        if bit in variable or bit <= skip_through:
            bit += 1
            continue
        end = bit
        while (
            end + 1 < width
            and (end + 1) not in variable
            and (end + 1) > skip_through
        ):
            end += 1
        ranges.append((bit, end))
        bit = end + 1
    return ranges


def check_operand_bits(asm, word, width, spec):
    variable = covered_bits(spec["fields"])
    for bit in variable:
        if width == 32 and bit <= 5:
            raise SystemExit("field overlaps the primary opcode: %s bit %d" % (asm, bit))
        mask = 1 << ((width - 1) - bit)
        if word & mask:
            raise SystemExit("operand bit is set in the opcode word: %s bit %d" % (asm, bit))
    skip_through = 5 if width == 32 else -1
    accounted = set(variable)
    if width == 32:
        accounted.update(range(6))
    for hi, lo in fixed_ranges(width, variable, skip_through):
        accounted.update(range(hi, lo + 1))
    missing = [bit for bit in range(width) if bit not in accounted]
    if missing:
        raise SystemExit("%s does not assign bits %s" % (asm, missing))


def render(asm, form, word, width, spec):
    opcode = (word >> 26) & 0x3F
    out_text = [
        "%s:$%s" % (field["ty"], field["name"])
        for field in spec["fields"]
        if field["role"] == "out"
    ]
    ins_text = []
    if spec["mem"] == "memri8":
        stored = [
            field
            for field in spec["fields"]
            if field["name"] in ("RD", "RS") and field["role"] == "in"
        ]
        ins_text.extend("gprc:$%s" % field["name"] for field in stored)
        ins_text.append("(memri8 $D, $RA):$addr")
    elif spec["mem"] in ("memsd4b", "memsd4h", "memsd4w"):
        stored = [
            field
            for field in spec["fields"]
            if field["name"] == "RZ" and field["role"] == "in"
        ]
        ins_text.extend("vlerx:$RZ" for _field in stored)
        ins_text.append("(%s $SD, $RX):$addr" % spec["mem"])
    else:
        ins_text = [
            "%s:$%s" % (field["ty"], field["name"])
            for field in spec["fields"]
            if field["role"] == "in"
        ]
    tied = spec.get("tied_base")
    if tied == "ea_result":
        out_text.append("ptr_rc_nor0:$ea_result")
    elif tied == "ea_res":
        out_text.insert(0, "ptr_rc_nor0:$ea_res")
    text = '"%s%s"' % (asm, (" " + spec["asm"]) if spec["asm"] else "")
    constraint = ""
    if tied:
        constraint = ', RegConstraint<"$addr.reg = $%s">' % tied
    if width == 32:
        header = "def %s : VLE32<%d, (outs %s), (ins %s), %s, %s>%s {" % (
            def_name(asm),
            opcode,
            ", ".join(out_text),
            ", ".join(ins_text),
            text,
            spec["itin"],
            constraint,
        )
        skip_through = 5
    else:
        header = "def %s : VLE16<(outs %s), (ins %s), %s, %s> {" % (
            def_name(asm),
            ", ".join(out_text),
            ", ".join(ins_text),
            text,
            spec["itin"],
        )
        skip_through = -1
    body = [header]
    for field in spec["fields"]:
        body.append("  bits<%d> %s;" % (field["width"], field["name"]))
    variable = covered_bits(spec["fields"])
    fixed_i = 0
    for hi, lo in fixed_ranges(width, variable, skip_through):
        value = field_value(word, width, hi, lo)
        if hi == lo:
            body.append("  let Inst{%d} = %d;" % (hi, value))
        else:
            name = "Fixed%d" % fixed_i
            fixed_i += 1
            body.append("  bits<%d> %s = %d;" % (lo - hi + 1, name, value))
            body.append("  let Inst{%d...%d} = %s;" % (hi, lo, name))
    for field in spec["fields"]:
        if len(field["slices"]) == 1 and len(field["slices"][0]) == 2:
            hi, lo = field["slices"][0]
            if hi == lo:
                body.append("  let Inst{%d} = %s;" % (hi, field["name"]))
            else:
                body.append(
                    "  let Inst{%d...%d} = %s;" % (hi, lo, field["name"])
                )
        else:
            for hi, lo, field_hi, field_lo in field["slices"]:
                if hi == lo:
                    body.append(
                        "  let Inst{%d} = %s{%d};" % (hi, field["name"], field_hi)
                    )
                else:
                    body.append(
                        "  let Inst{%d...%d} = %s{%d...%d};"
                        % (hi, lo, field["name"], field_hi, field_lo)
                    )
    if spec["mem"]:
        body.append("  let MemriOp = 1;")
    for flag in spec["flags"]:
        body.append("  let %s = 1;" % flag)
    body.append("}")
    return "\n".join(body)


def collect():
    defs = []
    skipped = []
    shared = 0
    seen = set()
    used_words = {}
    for mnemonic, form, opcode in load_rows():
        base = stem(mnemonic)
        if not (base.startswith("e_") or base.startswith("se_")):
            shared += 1
            continue
        key = (base, opcode)
        if key in seen:
            skipped.append(
                "%s\t%s\t%s\tduplicate opcode row" % (mnemonic, form, opcode)
            )
            continue
        seen.add(key)
        width = 16 if form in WIDTH16 or "-" in opcode else 32
        word = parse_word(opcode, width)
        prior = used_words.get((width, word))
        if prior is not None and prior != base:
            skipped.append(
                "%s\t%s\t%s\topcode already used by %s" % (mnemonic, form, opcode, prior)
            )
            continue
        used_words[(width, word)] = base
        if base in EXISTING:
            skipped.append(
                "%s\t%s\t%s\talready defined in PPCInstrVLE.td" % (mnemonic, form, opcode)
            )
            continue
        produced = False
        for asm, rc, lk in variants(mnemonic):
            spec = layout(asm, form)
            if spec is None:
                skipped.append(
                    "%s\t%s\t%s\tform has no field map" % (mnemonic, form, opcode)
                )
                break
            shaped = word
            if rc == 1:
                shaped = set_ppc_bit(shaped, width, RC_BIT[form])
            if lk == 1:
                lk_bit = 31 if width == 32 else 7
                shaped = set_ppc_bit(shaped, width, lk_bit)
            check_operand_bits(asm, word, width, spec)
            defs.append(render(asm, form, shaped, width, spec))
            produced = True
        if form == "C" and base in ("se_blr", "se_bctr"):
            linked = base + "l"
            spec = layout(linked, form)
            linked_word = word | 1
            check_operand_bits(linked, linked_word, width, spec)
            defs.append(render(linked, form, linked_word, width, spec))
            skipped.append(
                "%s\tC\t%04X\tLK=1 form is printed in VLEPEM section 3 and was absent from the table"
                % (linked, linked_word)
            )
            produced = True
        if not produced and not any(row.startswith(mnemonic) for row in skipped):
            skipped.append("%s\t%s\t%s\tnot emitted" % (mnemonic, form, opcode))
    return defs, skipped, shared


def td_text(defs):
    lines = [
        "// Purpose: Describe every e_ and se_ encoding from VLEPEM except the seven D-form loads and stores.",
        "// Rationale: The assembler, disassembler, and printer include this fragment from PPCInstrVLE.td so they share one decoder namespace.",
        "// Assumptions: Field positions are Appendix A. The surrounding let sets DecoderNamespace VLE and Predicates HasVLE. VLE32 and VLE16 are defined by the including file.",
        "// Constraints: Patterns are empty. A row that is not e_ or se_ is not in this file. The duplicate e_or2is row is not in this file.",
        "// Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A and Appendix B",
        "// Reference: Req: SRS031, SRS049, SRS050, plans/20261210_213234_e200-all-llvm-tools.md",
        "",
    ]
    lines.extend(defs)
    lines.append("")
    return "\n".join(lines)


def main():
    mode = sys.argv[1]
    dest = sys.argv[2]
    defs, skipped, shared = collect()
    if mode == "td":
        text = td_text(defs)
    elif mode == "skip":
        text = (
            "mnemonic\tform\topcode\treason\n"
            + "\n".join(skipped)
            + "\n# shared Book E rows left in the classic decoder: %d\n" % shared
            + "# VLE definitions emitted: %d\n" % len(defs)
        )
    else:
        raise SystemExit("usage: gen_vle_td.py td|skip DEST")
    with open(dest, "w", encoding="utf-8") as handle:
        handle.write(text)
    print("%s %d" % (mode, len(defs) if mode == "td" else len(skipped)))


if __name__ == "__main__":
    main()
