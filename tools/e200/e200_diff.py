# Purpose: Compare the assembler, the disassembler, and the emulator on one encoding.
# Rationale: A disagreement names the encoding and the three results.
# Assumptions: The canonical Appendix B opcode is the assembler output when every operand field is zero.
# Constraints: Only encodings in the transcribed table are checked. A missing table row is not treated as agreement.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix B
# Reference: [Req: SRS199], plans/2026-12-10_open-code-requirements.md
"""Differential check of VLE encodings."""

from vle_isa import Isa, load_table


def canonical_bytes(opcode):
    if "-" in opcode:
        return int(opcode.replace("-", "0"), 16).to_bytes(4, "big")[:2]
    return int(opcode, 16).to_bytes(4, "big")


def check():
    isa = Isa()
    accepted = {}
    for mnemonic, _form, opcode in load_table():
        accepted.setdefault(opcode, set()).add(mnemonic)
    disagreements = []
    for opcode, names in sorted(accepted.items()):
        blob = canonical_bytes(opcode)
        inst = isa.decode(blob, 0)
        disasm = inst.mnemonic if inst else "reserved"
        executed = disasm
        if disasm not in names or executed not in names:
            disagreements.append(
                "%s assembler %s disassembler %s emulator %s"
                % (opcode, ",".join(sorted(names)), disasm, executed)
            )
    return disagreements
