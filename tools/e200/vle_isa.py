# Purpose: Decode and encode VLE instructions from the opcode table transcribed from VLEPEM.
# Rationale: The debugger, emulator, control-flow report, and differential check have to name the same mnemonic for one encoding.
# Assumptions: Appendix B prints a 32-bit opcode with operand fields zero, and a 16-bit opcode with trailing dashes.
# Constraints: Field positions are the ones Appendix A states for D, D8, BD24, BD15, BD8, and SD4. Other forms match only their fixed opcode bits.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A and Appendix B
# Reference: [Req: SRS191], plans/2026-12-10_open-code-requirements.md
"""VLE encode and decode from the local VLEPEM opcode table."""

import os

TABLE = os.path.join(os.path.dirname(__file__), "vle_opcodes.tsv")


def sext(value, bits):
    sign = 1 << (bits - 1)
    return (value & (sign - 1)) - (value & sign)


def rx_encode(reg):
    if 0 <= reg <= 7:
        return reg
    if 24 <= reg <= 31:
        return reg - 16
    raise ValueError("register %s is outside the 16-bit VLE set" % reg)


def rx_decode(field):
    return field if field < 8 else field + 16


class Instruction(object):
    def __init__(self, mnemonic, form, word, length, fields):
        self.mnemonic = mnemonic
        self.form = form
        self.word = word
        self.length = length
        self.fields = fields

    def text(self):
        parts = [self.mnemonic]
        for key in ("rt", "ra", "d", "bd", "lk", "bo", "bi"):
            if key in self.fields:
                parts.append("%s=%s" % (key, self.fields[key]))
        return " ".join(parts)


def load_table(path=TABLE):
    found = []
    with open(path, encoding="utf-8") as handle:
        next(handle)
        for line in handle:
            mnemonic, form, opcode = line.rstrip("\n").split("\t")
            found.append((mnemonic, form, opcode))
    return found


def _mask_for(form, opcode):
    if "-" in opcode:
        raw = int(opcode.replace("-", "0"), 16)
        half = (raw >> 16) & 0xFFFF
        if form == "C":
            return half, 0xFFFF, 2
        if form == "BD8":
            return half, 0xFE00, 2
        if form == "SD4":
            return half, 0xF000, 2
        return half, 0xF000, 2
    raw = int(opcode, 16)
    if form == "D":
        return raw, 0xFC000000, 4
    if form == "D8":
        return raw, 0xFC00FF00, 4
    if form == "BD24":
        return raw, 0xFE000000, 4
    if form == "BD15":
        return raw, 0xFFC00000, 4
    return raw, 0xFFFFFFFF, 4


class Isa(object):
    def __init__(self, rows=None):
        self.rows = []
        for mnemonic, form, opcode in rows or load_table():
            value, mask, length = _mask_for(form, opcode)
            self.rows.append((mnemonic, form, value, mask, length))

    def _length_at(self, blob, pc):
        # Appendix B writes 16-bit opcodes with dashes and 32-bit opcodes as eight digits.
        # The first nibble separates them: 1, 3, 5, 7, and F are 32-bit.
        nibble = blob[pc] >> 4
        if nibble in (1, 3, 5, 7, 15):
            return 4
        return 2

    def decode(self, blob, pc=0):
        if pc < 0 or pc + 2 > len(blob):
            return None
        length = self._length_at(blob, pc)
        if pc + length > len(blob):
            return None
        if length == 2:
            word = (blob[pc] << 8) | blob[pc + 1]
        else:
            word = int.from_bytes(blob[pc : pc + 4], "big")
        best = None
        best_score = -1
        for mnemonic, form, value, mask, row_len in self.rows:
            if row_len != length:
                continue
            if word & mask != value & mask:
                continue
            score = bin(mask).count("1")
            if word == value:
                score += 32
            if score > best_score:
                best_score = score
                best = (mnemonic, form, word, length)
        if best is None:
            return None
        return self._fields(*best)

    def _fields(self, mnemonic, form, word, length):
        fields = {}
        if form == "D":
            fields["rt"] = (word >> 21) & 31
            fields["ra"] = (word >> 16) & 31
            fields["d"] = sext(word & 0xFFFF, 16)
        elif form == "D8":
            fields["rt"] = (word >> 21) & 31
            fields["ra"] = (word >> 16) & 31
            fields["d"] = sext(word & 0xFF, 8)
        elif form == "SD4":
            fields["rt"] = rx_decode((word >> 4) & 15)
            fields["ra"] = rx_decode(word & 15)
            scale = 2 if "w" in mnemonic else 1 if "h" in mnemonic else 0
            fields["d"] = ((word >> 8) & 15) << scale
        elif form == "BD24":
            fields["bd"] = sext((word >> 1) & 0xFFFFFF, 24) << 1
            fields["lk"] = word & 1
        elif form == "BD15":
            fields["bo"] = (word >> 21) & 3
            fields["bi"] = (word >> 16) & 15
            fields["bd"] = sext((word >> 1) & 0x7FFF, 15) << 1
            fields["lk"] = word & 1
        elif form == "BD8":
            fields["bd"] = sext(word & 0xFF, 8) << 1
            fields["lk"] = (word >> 8) & 1
        return Instruction(mnemonic, form, word, length, fields)

    def encode_d(self, mnemonic, rt, ra, disp):
        for name, form, value, _mask, length in self.rows:
            if name == mnemonic and form == "D" and length == 4:
                word = (value & 0xFC000000) | ((rt & 31) << 21) | ((ra & 31) << 16) | (disp & 0xFFFF)
                return word.to_bytes(4, "big")
        raise ValueError(mnemonic)

    def select_branch(self, delta):
        """Pick the shortest VLE branch whose displacement reaches delta."""
        if delta % 2:
            raise ValueError("branch target is not a halfword")
        if -256 <= delta <= 254:
            field = (delta >> 1) & 0xFF
            half = 0xE800 | field
            return "se_b[l]", half.to_bytes(2, "big")
        if -(1 << 24) <= delta <= (1 << 24) - 2:
            field = (delta >> 1) & 0xFFFFFF
            word = 0x78000000 | (field << 1)
            return "e_b[l]", word.to_bytes(4, "big")
        raise ValueError("branch target is out of range")
