# Purpose: Transcribe the VLE opcode table from the manual stored in this repository.
# Rationale: The emulator, disassembler, and instruction selector must use the same opcodes the manual lists.
# Assumptions: pdftotext preserves the appendix order Form, opcode, category, mnemonic.
# Constraints: Only e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf is read. Opcodes that text extraction cannot pair with a mnemonic are skipped.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, Appendix B
# Reference: [Req: SRS061], plans/2026-12-10_open-code-requirements.md
"""Extract Appendix B opcode rows from the local VLEPEM PDF."""

import subprocess
import sys

PDF = (
    "e200_references/instructions/"
    "Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf"
)
MNEMONIC = set("abcdefghijklmnopqrstuvwxyz0123456789_.[]")


def rows_from_text(text):
    lines = [line.strip() for line in text.splitlines()]
    start = 0
    for index, line in enumerate(lines):
        if line == "VLE Instruction Set Sorted by Mnemonic":
            start = index
            break
    rows = []
    index = start
    while index < len(lines):
        line = lines[index]
        if len(line) == 8 and all(ch in "0123456789ABCDEFabcdef-" for ch in line) and any(ch in "0123456789" for ch in line):
            opcode = line
            mnemonic = ""
            form = ""
            back = index - 1
            while back >= 0 and not lines[back]:
                back -= 1
            if back >= 0:
                form = lines[back]
            for look in range(index + 1, min(index + 12, len(lines))):
                cand = lines[look]
                if cand and all(ch in MNEMONIC for ch in cand) and any(ch.isalpha() for ch in cand):
                    if cand not in ("vle", "b", "sr", "ct", "m", "p"):
                        mnemonic = cand
                        break
            if mnemonic and form and " " not in form and len(form) <= 8:
                rows.append((mnemonic, form, opcode))
        index += 1
    return rows


def main(argv):
    pdf = argv[1] if len(argv) > 1 else PDF
    text = subprocess.check_output(["pdftotext", pdf, "-"], text=True, errors="replace")
    seen = set()
    print("mnemonic\tform\topcode")
    for mnemonic, form, opcode in rows_from_text(text):
        key = (mnemonic, opcode)
        if key in seen:
            continue
        seen.add(key)
        print("%s\t%s\t%s" % (mnemonic, form, opcode))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
