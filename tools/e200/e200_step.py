# Purpose: Single-step one VLE instruction and report the next address.
# Rationale: A breakpoint stop and a step both have to land on the instruction boundary the decoder reports.
# Assumptions: The memory image is the bytearray the emulator executes.
# Constraints: A reserved encoding raises the illegal-instruction exception instead of skipping a guessed length.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix A
# Reference: [Req: SRS193], plans/2026-12-10_open-code-requirements.md
"""Step one instruction."""

from e200_emu import Cpu


def step_one(memory, pc, gpr=None):
    cpu = Cpu(bytearray(memory), pc)
    if gpr:
        cpu.gpr = list(gpr)
    inst = cpu.step()
    return cpu.pc, inst.text()
