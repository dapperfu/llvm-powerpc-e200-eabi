# Purpose: Assemble the shortest VLE branch by calling llvm-mc.
# Rationale: VLEPEM defines a 16-bit displacement and a 32-bit displacement for the same branch, and the bytes have to come from the assembler the other tools use.
# Assumptions: The displacement is a byte offset from the branch instruction and is a multiple of two. llvm-mc is build/bin/llvm-mc or LLVM_MC.
# Constraints: A target outside the 24-bit displacement is an error. se_b is used through 254 bytes and e_b after that.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.1.2
# Reference: Req: SRS031, SRS039, plans/20261210_213234_e200-all-llvm-tools.md
"""Shortest VLE branch encoding."""

import os
import re
import subprocess


def _llvm_mc():
    chosen = os.environ.get("LLVM_MC")
    if chosen:
        return chosen
    root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    candidate = os.path.join(root, "build", "bin", "llvm-mc")
    if os.path.isfile(candidate):
        return candidate
    return "llvm-mc"


def assemble_branch(delta):
    """Return the mnemonic and the bytes llvm-mc emits for a PC-relative branch."""
    if delta % 2:
        raise ValueError("branch target is not a halfword")
    if -256 <= delta <= 254:
        mnemonic = "se_b"
    elif -(1 << 24) <= delta <= (1 << 24) - 2:
        mnemonic = "e_b"
    else:
        raise ValueError("branch target is out of range")
    proc = subprocess.run(
        [
            _llvm_mc(),
            "-triple",
            "powerpc-unknown-eabi",
            "-mcpu",
            "e200z0",
            "-show-encoding",
        ],
        input="%s %d\n" % (mnemonic, delta),
        text=True,
        capture_output=True,
        check=False,
    )
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.strip() or "llvm-mc failed")
    found = re.search(r"encoding: \[([^\]]+)\]", proc.stdout)
    if not found:
        raise RuntimeError("llvm-mc did not print an encoding")
    raw = []
    for piece in found.group(1).split(","):
        piece = piece.strip()
        if not piece.startswith("0x"):
            raise RuntimeError("llvm-mc encoding is not an immediate")
        raw.append(int(piece, 16))
    return mnemonic, bytes(raw)
