#!/usr/bin/env python3
# Purpose: Read e200z760RM Tables 3-2 and 3-3 and emit the base-ISA rows that pair with an opcode.
# Rationale: The manual's base 32-bit index is the accept list for instructions that are not in a named extension chapter.
# Assumptions: pdftotext -layout keeps each instruction on one line, with a 6-bit primary opcode and an extended field of three groups.
# Constraints: A line that contains a primary opcode but does not match that shape is skipped and recorded. Dashes, slashes, and question marks stay as printed. No bit is invented.
# Reference: Req: SRS277, plans/2026-12-10_e200z760n3-core.md
# Reference: e200_references/cores/e200z760n3.pdf, Table 3-2 and Table 3-3

import re
import subprocess
import sys

ROW = re.compile(
    r"^\s*([A-Z?][A-Z0-9?]*)\s+([01]{6})\s+"
    r"((?:[01?/\-]{1,5}\s+){1,3}[01?/\-])\s+"
    r"([A-Za-z][A-Za-z0-9.]*)\s+\S"
)
PRIMARY = re.compile(r"[01]{6}")


def pdf_text(path):
    result = subprocess.run(
        ["pdftotext", "-layout", path, "-"],
        check=True,
        capture_output=True,
        text=True,
    )
    return result.stdout.splitlines()


def table_slice(lines, start_text, end_text):
    start = next(i for i, line in enumerate(lines) if start_text in line)
    end = next(i for i, line in enumerate(lines) if i > start and end_text in line)
    return lines[start:end]


def collect(lines, table, accepted, skipped):
    for line in lines:
        match = ROW.match(line)
        if match:
            accepted.append(
                (
                    table,
                    match.group(4),
                    match.group(1),
                    match.group(2),
                    match.group(3),
                )
            )
            continue
        if PRIMARY.search(line):
            skipped.append(f"{table}\t{line.strip()}")


def main():
    if len(sys.argv) != 4:
        sys.stderr.write(
            "usage: extract_e200z760_base.py <pdf> <checked-tsv> <skipped-txt>\n"
        )
        return 2
    lines = pdf_text(sys.argv[1])
    mnemonic = table_slice(
        lines,
        "Table 3-2. Instructions Sorted by Mnemonic",
        "Table 3-3 lists",
    )
    opcode = table_slice(
        lines,
        "Table 3-3. Instructions Sorted by Opcode",
        "Chapter 4",
    )
    accepted = []
    skipped = []
    collect(mnemonic, "3-2", accepted, skipped)
    collect(opcode, "3-3", accepted, skipped)
    by_mnemonic = {}
    for table, name, fmt, primary, extended in accepted:
        by_mnemonic.setdefault(name, set()).add(
            (primary, re.sub(r"\s+", "", extended), fmt)
        )
    conflicts = []
    kept = []
    seen = set()
    for table, name, fmt, primary, extended in accepted:
        patterns = by_mnemonic[name]
        if len({(item[0], item[1]) for item in patterns}) != 1:
            conflicts.append(name)
            continue
        identity = (name, primary, re.sub(r"\s+", "", extended))
        if identity in seen:
            continue
        seen.add(identity)
        kept.append((name, fmt, primary, extended, table))
    for name in sorted(set(conflicts)):
        skipped.append(f"conflict\t{name}")
    with open(sys.argv[2], "w", encoding="utf-8") as out:
        out.write("mnemonic\tformat\tprimary\textended\tsource\n")
        for name, fmt, primary, extended, table in kept:
            out.write(f"{name}\t{fmt}\t{primary}\t{extended}\t{table}\n")
    with open(sys.argv[3], "w", encoding="utf-8") as out:
        for line in skipped:
            out.write(line + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
