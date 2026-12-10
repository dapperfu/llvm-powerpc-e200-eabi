#!/usr/bin/env python3
"""Extract LSP opcode assignments from LSPAPURM Rev. 3 into a TSV.

Authority: e200_references/instructions/LSPAPURM.pdf
Tables: 15 (simple/MAC forms) and 1.6.7 (load/store forms).
"""

from __future__ import annotations

import argparse
import csv
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DEFAULT_PDF = ROOT / "e200_references/instructions/LSPAPURM.pdf"
DEFAULT_OUT = ROOT / "plans/lsp-encodings.tsv"

ROW_RE = re.compile(
    r"^\s*"
    r"(?P<mnem>z[a-z0-9]+)\s+"
    r"4\s+"
    r"(?P<rest>.+)$"
)

# Fixed 5-bit selector then 4+7 XO (unary / unpack / splat families).
IMM5_XO_RE = re.compile(
    r"(?<![01])(?P<imm5>[01]{5})\s+(?P<xo4>[01]{4})\s+(?P<xo7>[01]{7})(?![01])"
)
# Plain 4+7 XO after register columns.
XO_RE = re.compile(r"(?<![01])(?P<xo4>[01]{4})\s+(?P<xo7>[01]{7})(?![01])")


# Defines pdf to text for the e200 target.
def pdf_to_text(pdf: Path, txt: Path) -> None:
    txt.parent.mkdir(parents=True, exist_ok=True)
    subprocess.check_call(
        ["pdftotext", "-layout", str(pdf), str(txt)],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )


# Defines find body section for the e200 target.
def find_body_section(lines: list[str], start_pat: str, end_pat: str,
                      min_index: int = 10000) -> list[str]:
    start = None
    for i, line in enumerate(lines):
        if i < min_index:
            continue
        if re.search(start_pat, line):
            start = i
            break
    if start is None:
        raise SystemExit(f"section start not found after {min_index}: {start_pat}")
    end = len(lines)
    for i in range(start + 1, len(lines)):
        if re.search(end_pat, lines[i]):
            end = i
            break
    return lines[start:end]


# Parses rest for the e200 target.
def parse_rest(rest: str) -> dict:
    imm5 = None
    cr_lo = None  # bits 9-10 for compare forms (00/01)
    m = IMM5_XO_RE.search(rest)
    if m and ("SIMM" in rest.upper() or re.search(r"\bRA\b", rest[: m.start()], re.I)):
        # Prefer imm5+XO when a 5-bit field sits immediately before the XO.
        # Avoid matching a leading fragment of a longer bit string.
        xo_bits = m.group("xo4") + m.group("xo7")
        imm5 = m.group("imm5")
        before = rest[: m.start()]
    else:
        m = XO_RE.search(rest)
        if not m:
            raise ValueError(f"cannot find XO bits in: {rest!r}")
        xo_bits = m.group("xo4") + m.group("xo7")
        before = rest[: m.start()]
        # Detect compare style: crfD 01 RA RB
        cm = re.search(r"\bcrfD\s+([01]{2})\b", before, re.I)
        if cm:
            cr_lo = cm.group(1)

    xo = int(xo_bits, 2)
    fields = [t for t in before.split() if t not in ("—", "-", "–")]
    fields = [f for f in fields if not re.fullmatch(r"\d+", f)]
    # Drop the 2-bit compare discriminator from field list.
    if cr_lo:
        fields = [f for f in fields if f != cr_lo]

    ops = []
    for f in fields:
        u = f.upper().replace(",", "")
        if u in ("RD", "RT", "RS"):
            ops.append("RT")
        elif u in ("RA", "RB", "RC"):
            ops.append(u)
        elif u in ("CRFD", "CRD"):
            ops.append("crD")
        elif u in ("UIMM", "UIM", "D", "SI", "UI", "SIMM"):
            if u == "UIM":
                ops.append("UIMM")
            elif u == "SIMM":
                ops.append("SIMM")
            else:
                ops.append(u)
        elif re.fullmatch(r"[01]{5}", f):
            # leftover — treat as imm5 if not already set
            if imm5 is None:
                imm5 = f
            ops.append(f"imm5={f}")
        elif re.fullmatch(r"[01]{2}", f):
            continue
        else:
            ops.append(f)

    if imm5 is not None and not any(o.startswith("imm5=") for o in ops):
        ops.append(f"imm5={imm5}")

    if "UIMM" in ops or "SIMM" in ops or "D" in ops:
        form = "D"
    elif imm5 is not None:
        form = "X_imm"
    elif "crD" in ops or cr_lo is not None:
        form = "X_crD"
    else:
        form = "X"

    return {
        "xo": str(xo),
        "xo_bits": xo_bits,
        "ops": ",".join(ops),
        "form": form,
        "imm5": imm5 or "",
        "cr_lo": cr_lo or "",
        "raw": rest.strip(),
    }


# Parses tables for the e200 target.
def parse_tables(lines: list[str]) -> list[dict]:
    sections = [
        (
            "arith",
            find_body_section(
                lines,
                r"Table 15\.\s*LSP opcode assignments\b",
                r"1\.6\.7\s+Load/store instruction forms",
            ),
        ),
        (
            "ldst",
            find_body_section(
                lines,
                r"1\.6\.7\s+Load/store instruction forms",
                r"1\.7\s+Document revision history",
            ),
        ),
    ]

    rows: list[dict] = []
    seen = set()
    for table, sec in sections:
        prev = None
        for line in sec:
            s = line.rstrip()
            m = ROW_RE.match(s)
            if not m and prev and re.match(r"^\s*4\s+", s):
                if re.fullmatch(r"z[a-z0-9]+", prev):
                    m = ROW_RE.match(prev + " " + s.strip())
            if not m:
                if re.fullmatch(r"\s*z[a-z0-9]+\s*", s):
                    prev = s.strip()
                else:
                    prev = None
                continue
            prev = None
            mnem = m.group("mnem")
            try:
                info = parse_rest(m.group("rest"))
            except ValueError:
                continue
            key = (mnem, info["xo"], info["imm5"], info["cr_lo"])
            if mnem in seen:
                # Same mnemonic twice — keep first.
                continue
            seen.add(mnem)
            base = (4 << 26) | (int(info["xo"]) & 0x7FF)
            if info["imm5"]:
                base |= int(info["imm5"], 2) << 11
            rows.append(
                {
                    "mnemonic": mnem,
                    "table": table,
                    "form": info["form"],
                    "primary": "4",
                    "xo": info["xo"],
                    "xo_bits": info["xo_bits"],
                    "operands": info["ops"],
                    "imm5": info["imm5"],
                    "cr_lo": info["cr_lo"],
                    "base_encoding": f"0x{base:08X}",
                    "acc": "0",
                    "spefscr": "0",
                    "raw": info["raw"],
                }
            )
    return rows


# Defines annotate side effects for the e200 target.
def annotate_side_effects(rows: list[dict]) -> None:
    for r in rows:
        m = r["mnemonic"]
        if m.startswith(("zm", "zvm", "zvdot")) or "dot" in m:
            r["acc"] = "1"
            r["spefscr"] = "1"
        if any(x in m for x in ("sat", "div", "rnd")) or m.endswith(("ss", "us")):
            r["spefscr"] = "1"
        if r["table"] == "ldst":
            r["acc"] = "0"


# Defines main for the e200 target.
def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--pdf", type=Path, default=DEFAULT_PDF)
    ap.add_argument("--txt", type=Path, default=None)
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT)
    args = ap.parse_args(argv)

    txt = args.txt
    if txt is None:
        txt = Path("/tmp/LSPAPURM.txt")
        if not txt.exists() or args.pdf.stat().st_mtime > txt.stat().st_mtime:
            if not args.pdf.exists():
                print(f"missing PDF: {args.pdf}", file=sys.stderr)
                return 1
            pdf_to_text(args.pdf, txt)

    lines = txt.read_text(errors="replace").splitlines()
    rows = parse_tables(lines)
    annotate_side_effects(rows)
    rows.sort(
        key=lambda r: (r["table"], int(r["xo"]), r["imm5"], r["cr_lo"], r["mnemonic"])
    )

    args.out.parent.mkdir(parents=True, exist_ok=True)
    fields = [
        "mnemonic",
        "table",
        "form",
        "primary",
        "xo",
        "xo_bits",
        "operands",
        "imm5",
        "cr_lo",
        "base_encoding",
        "acc",
        "spefscr",
        "raw",
    ]
    with args.out.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields, delimiter="\t")
        w.writeheader()
        for r in rows:
            w.writerow({k: r[k] for k in fields})

    by_table = {}
    for r in rows:
        by_table[r["table"]] = by_table.get(r["table"], 0) + 1
    print(f"wrote {len(rows)} opcodes {by_table} to {args.out}", file=sys.stderr)

    # Decode uniqueness: (xo, imm5, cr_lo) must be unique.
    keys = [(r["xo"], r["imm5"], r["cr_lo"]) for r in rows]
    if len(keys) != len(set(keys)):
        from collections import Counter

        c = Counter(keys)
        dups = [k for k, n in c.items() if n > 1]
        print(f"error: {len(dups)} non-unique decode keys, e.g. {dups[:5]}",
              file=sys.stderr)
        return 1

    expect = {
        "zaddwgui": ("10001100000", "", ""),
        "zldd": ("01100000001", "", ""),
        "zmhegui": ("10100000000", "", ""),
        "zvunpkhgwsf": ("10001111000", "00000", ""),
        "zabsw": ("01000111111", "10110", ""),
        "zvcmpgths": ("01000110000", "", "01"),
    }
    by_m = {r["mnemonic"]: r for r in rows}
    for mnem, (bits, imm5, cr_lo) in expect.items():
        if mnem not in by_m:
            print(f"error: missing {mnem}", file=sys.stderr)
            return 1
        r = by_m[mnem]
        if r["xo_bits"] != bits or r["imm5"] != imm5 or r["cr_lo"] != cr_lo:
            print(
                f"error: {mnem} got xo={r['xo_bits']} imm5={r['imm5']!r} "
                f"cr_lo={r['cr_lo']!r}",
                file=sys.stderr,
            )
            return 1
    if len(rows) < 600:
        print(f"error: expected ~677, got {len(rows)}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
