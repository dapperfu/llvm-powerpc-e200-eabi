# Purpose: Report basic blocks and branch targets of a VLE image.
# Rationale: A direct branch has a displacement in the instruction. A branch through LR or CTR does not.
# Assumptions: The image is a raw VLE instruction stream, which is the .text of a linked image.
# Constraints: A target that is not a displacement in the instruction is marked unresolved.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3
# Reference: [Req: SRS197], plans/2026-12-10_open-code-requirements.md
"""Control-flow report for a VLE instruction stream."""

from vle_isa import Isa


def report(blob):
    isa = Isa()
    pc = 0
    lines = ["function .text"]
    while pc < len(blob):
        inst = isa.decode(blob, pc)
        if inst is None:
            lines.append("unresolved 0x%x" % pc)
            pc += 2
            continue
        if inst.form in ("BD24", "BD15", "BD8"):
            if "bd" in inst.fields:
                lines.append("block 0x%x branch 0x%x" % (pc, (pc + inst.fields["bd"]) & 0xFFFFFFFF))
            else:
                lines.append("unresolved 0x%x" % pc)
        pc += inst.length
    return lines
