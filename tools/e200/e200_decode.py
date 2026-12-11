# Purpose: Print the mnemonic and operands of a Book E or VLE encoding.
# Rationale: The debugger display has to match the disassembler for the same bytes.
# Assumptions: The bytes are a big-endian VLE instruction stream from a VLE page.
# Constraints: An encoding absent from Appendix B is reported as reserved, which is the manual's illegal opcode.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix B
# Reference: [Req: SRS191], plans/2026-12-10_open-code-requirements.md
"""Disassemble VLE bytes."""

import sys

from vle_isa import Isa


def disassemble(blob):
    isa = Isa()
    pc = 0
    lines = []
    while pc < len(blob):
        inst = isa.decode(blob, pc)
        if inst is None:
            lines.append("0x%x: reserved" % pc)
            pc += 2
            continue
        lines.append("0x%x: %s" % (pc, inst.text()))
        pc += inst.length
    return lines


def main(argv):
    if len(argv) != 2:
        print("usage: e200_decode.py FILE", file=sys.stderr)
        return 2
    with open(argv[1], "rb") as handle:
        for line in disassemble(handle.read()):
            print(line)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
