# Purpose: Disassemble VLE bytes with llvm-mc.
# Rationale: The debugger display has to match the assembler and the disassembler, which is one PowerPC target rather than a second opcode table.
# Assumptions: The bytes are a big-endian VLE instruction stream. llvm-mc is build/bin/llvm-mc or LLVM_MC.
# Constraints: The Python opcode table is not consulted. A 16-bit or 32-bit step still follows the primary-opcode nibble so each printed line has an address.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.2
# Reference: Req: SRS053, plans/20261210_213234_e200-all-llvm-tools.md
"""Disassemble VLE bytes with llvm-mc."""

import os
import subprocess
import sys


def find_llvm_mc():
    chosen = os.environ.get("LLVM_MC")
    if chosen:
        return chosen
    root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    candidate = os.path.join(root, "build", "bin", "llvm-mc")
    if os.path.isfile(candidate):
        return candidate
    return "llvm-mc"


def disassemble(blob):
    """Return one 'address: text' line per instruction llvm-mc prints."""
    tool = find_llvm_mc()
    payload = " ".join("0x%02x" % byte for byte in blob) + "\n"
    proc = subprocess.run(
        [
            tool,
            "-disassemble",
            "-triple",
            "powerpc-unknown-eabi",
            "-mcpu",
            "e200z0",
        ],
        input=payload,
        text=True,
        capture_output=True,
        check=False,
    )
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.strip() or "llvm-mc failed")
    lines = []
    pc = 0
    for raw in proc.stdout.splitlines():
        text = raw.strip()
        if not text or text.startswith("."):
            continue
        lines.append("0x%x: %s" % (pc, text))
        if pc >= len(blob):
            break
        nibble = blob[pc] >> 4
        pc += 4 if nibble in (1, 3, 5, 7, 15) else 2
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
