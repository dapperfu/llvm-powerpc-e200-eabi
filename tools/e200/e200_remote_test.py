# Purpose: Speak the GDB remote serial protocol to the e200 emulator and check one step.
# Rationale: SRS195 connects the debugger to the emulator, and SRS193 reports the address after a step, a taken branch, and a branch that is not taken.
# Assumptions: The stub answers the packet body after the checksummed framing is removed. The image below is big-endian VLE.
# Constraints: The stub's g, m, s, and ? packets are the ones this test sends. No hardware breakpoint and no monitor command.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.1
# Reference: Req: SRS193, SRS195, plans/20261210_213234_e200-all-llvm-tools.md
"""Remote-protocol connection test for the e200 emulator."""

import os
import sys

sys.path.insert(0, os.path.dirname(__file__))

from e200_emu import Cpu
from e200_gdb import handle


def frame(body):
    total = sum(ord(ch) for ch in body) & 0xFF
    return "$%s#%02x" % (body, total)


def unframe(packet):
    mark = packet.rfind("#")
    body = packet[1:mark]
    expect = int(packet[mark + 1 :], 16)
    got = sum(ord(ch) for ch in body) & 0xFF
    if packet[0] != "$" or got != expect:
        raise AssertionError(packet)
    return body


def exchange(cpu, body):
    return handle(cpu, unframe(frame(body)))


def main():
    # e_add16i 3, 3, 1; se_mr 3, 3; se_bc not taken; se_b taken by 4.
    image = bytearray(
        [
            0x1C,
            0x63,
            0x00,
            0x01,
            0x01,
            0x33,
            0xE0,
            0x02,
            0xE8,
            0x02,
        ]
    )
    image.extend(b"\x00" * (0x20 - len(image)))
    image.extend(b"\x11\x22\x33\x44")
    cpu = Cpu(image, 0)
    if exchange(cpu, "?") != "S05":
        raise SystemExit("stop reply")
    if exchange(cpu, "g") != "00000000" * 32:
        raise SystemExit("register packet")
    if exchange(cpu, "m20,4") != "11223344":
        raise SystemExit("memory read")
    exchange(cpu, "s")
    if cpu.pc != 4:
        raise SystemExit("step landed at 0x%x" % cpu.pc)
    exchange(cpu, "s")
    if cpu.pc != 6:
        raise SystemExit("16-bit step landed at 0x%x" % cpu.pc)
    exchange(cpu, "s")
    if cpu.pc != 8:
        raise SystemExit("not-taken branch landed at 0x%x" % cpu.pc)
    exchange(cpu, "s")
    if cpu.pc != 12:
        raise SystemExit("taken branch landed at 0x%x" % cpu.pc)
    print("remote protocol ok")


if __name__ == "__main__":
    main()
