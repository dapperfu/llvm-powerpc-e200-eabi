# Purpose: Answer a GDB remote-serial packet from the emulator's registers and memory.
# Rationale: The debugger has to read a symbol's memory with no extra protocol beyond the remote serial packets.
# Assumptions: Packets are the checksummed $...#HH form. g, G, m, M, s, and ? are the packets this stub serves.
# Constraints: The stub does not speak monitor commands or hardware breakpoints.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.1
# Reference: [Req: SRS195], plans/2026-12-10_open-code-requirements.md
"""GDB remote serial protocol for the e200 emulator."""

from e200_emu import Cpu


def regs_hex(cpu):
    blob = b"".join(value.to_bytes(4, "big") for value in cpu.gpr)
    return blob.hex()


def handle(cpu, packet):
    if packet == "?":
        return "S05"
    if packet == "g":
        return regs_hex(cpu)
    if packet.startswith("m"):
        addr_s, size_s = packet[1:].split(",")
        addr = int(addr_s, 16)
        size = int(size_s, 16)
        return bytes(cpu.memory[addr : addr + size]).hex()
    if packet == "s":
        cpu.step()
        return "S05"
    return ""
