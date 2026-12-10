#!/usr/bin/env python3
"""Check Double Reference and Single Reference documentation headers.

A path that exists under e200_references/ is not technical validation of the
cited page. This tool checks shape, vocabulary, known requirement identifiers,
and file presence only.

--project double keeps the original file scope. --project single reads
plans/single-reference/scope.tsv and its own undocumented-unit ceiling.
SINGLE_VERIFIED needs one cited PDF. It does not need a second manufacturer.
DUAL_MATCH still needs two.

Unit discovery is a text scan. It is not a Clang AST. clang -fsyntax-only
cannot parse the PowerPC sources in this tree without generated headers.
"""

from __future__ import annotations

import argparse
import csv
import os
import re
import subprocess
import sys

MERGE_BASE = "a008915c99be277fc6de9bfd15cf5b3c93d8b8b3"
BASELINE_COUNT = os.path.join(
    "plans", "double-reference", "header-baseline-count.txt"
)
SINGLE_BASELINE = os.path.join(
    "plans", "single-reference", "header-baseline-count.txt"
)
SINGLE_SCOPE = os.path.join("plans", "single-reference", "scope.tsv")
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))

ASSESSMENTS = {
    "DUAL_MATCH",
    "DUAL_PARTIAL",
    "DUAL_CONFLICT",
    "SINGLE_NXP",
    "SINGLE_ST",
    "SINGLE_VERIFIED",
    "MULTI_VERIFIED",
    "SINGLE_PARTIAL",
    "SOURCE_CONFLICT",
    "SOURCE_MISSING",
    "IMPLEMENTATION_MISMATCH",
    "OTHER_AUTHORITY",
    "IMPLEMENTATION_DERIVED",
    "UNVERIFIED",
    "N/A",
}
# Minimum cited PDF paths. Statuses not listed may cite none.
MIN_PDFS = {
    "DUAL_MATCH": 2,
    "MULTI_VERIFIED": 2,
    "SOURCE_CONFLICT": 2,
    "SINGLE_VERIFIED": 1,
    "SINGLE_PARTIAL": 1,
    "SINGLE_NXP": 1,
    "SINGLE_ST": 1,
    "IMPLEMENTATION_MISMATCH": 1,
}
ERRATA = {
    "APPLICABLE",
    "NONE_IDENTIFIED",
    "NOT_ASSESSED",
    "UNAVAILABLE",
    "N/A",
}
LABELS = [
    "Requirements:",
    "References:",
    "Applicability:",
    "Errata:",
    "Reference Assessment:",
    "Verification:",
    "Functional Safety:",
]
UID_RE = re.compile(r"\b((?:SSS|SRS|IRS|STD|STP|OCD)\d+)\b")
# Percent-encoded blob URLs are not repository paths. Real filenames have no '%'.
PDF_RE = re.compile(r"(e200_references/[^%\n]+?\.pdf)")
PAGE_RE = re.compile(r"PDF p\.\s*(\d+)")
TD_RE = re.compile(
    r"^(?:let\b.*\bin\s+)?(def|class|defvar|multiclass|defm)\b\s*"
    r"([A-Za-z_][A-Za-z0-9_]*)?"
)


# Defines load uids for the e200 target.
def load_uids() -> set[str]:
    found: set[str] = set()
    reqs = os.path.join(ROOT, "reqs")
    for dirpath, _dirs, files in os.walk(reqs):
        for name in files:
            if not name.endswith(".sdoc"):
                continue
            with open(os.path.join(dirpath, name), encoding="utf-8", errors="replace") as handle:
                for line in handle:
                    if line.startswith("UID:"):
                        found.add(line.split(":", 1)[1].strip())
    return found


# Defines load manifest paths for the e200 target.
def load_manifest_paths() -> set[str]:
    path = os.path.join(ROOT, "plans", "double-reference", "reference-manifest.tsv")
    found: set[str] = set()
    with open(path, encoding="utf-8") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            found.add(row["repo_path"])
            if row["alias_paths"] != "NONE":
                found.update(row["alias_paths"].split("; "))
    return found


# Defines scope files for the e200 target.
def scope_files() -> list[str]:
    diff = set(
        subprocess.check_output(
            ["git", "diff", "--name-only", MERGE_BASE, "HEAD"],
            cwd=ROOT,
            text=True,
        ).splitlines()
    )
    reg_text = subprocess.check_output(
        ["git", "show", "HEAD:reqs/trace/file_register.tsv"],
        cwd=ROOT,
        text=True,
    )
    required = {
        row["path"]
        for row in csv.DictReader(reg_text.splitlines(), delimiter="\t")
        if row["class"] == "required"
    }
    scope = [path for path in sorted(required) if path in diff and os.path.isfile(os.path.join(ROOT, path))]
    for path in sorted(diff):
        low = path.lower()
        full = os.path.join(ROOT, path)
        if (
            os.path.isfile(full)
            and "/test/" in path
            and ("e200" in low or "ppc-e200" in low)
            and path not in scope
        ):
            scope.append(path)
    return scope


# Defines single scope files for the e200 target.
def single_scope_files() -> tuple[list[str], list[str]]:
    """Return (existing paths, missing paths) from the Single Reference scope."""
    found: list[str] = []
    missing: list[str] = []
    path = os.path.join(ROOT, SINGLE_SCOPE)
    with open(path, encoding="utf-8") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            rel = row["path"].strip()
            if not rel:
                continue
            if os.path.isfile(os.path.join(ROOT, rel)):
                found.append(rel)
            else:
                missing.append(rel)
    return found, missing


# Defines preceding has assessment for the e200 target.
def preceding_has_assessment(lines: list[str], index: int) -> bool:
    i = index - 1
    while i >= 0 and lines[i].strip() == "":
        i -= 1
    buf: list[str] = []
    if i >= 0 and lines[i].lstrip().startswith("//"):
        while i >= 0 and lines[i].lstrip().startswith("//"):
            buf.append(lines[i])
            i -= 1
    return any("Reference Assessment:" in line for line in buf)


# Defines undocumented count for the e200 target.
def undocumented_count(files: list[str]) -> int:
    missing = 0
    for rel in files:
        lines = open(os.path.join(ROOT, rel), encoding="utf-8", errors="replace").read().splitlines()
        ext = os.path.splitext(rel)[1]
        if "/test/" in rel or rel.startswith(("llvm/test/", "clang/test/", "lld/test/")):
            if not any("Reference Assessment:" in line for line in lines[:80]):
                missing += 1
            continue
        if ext in {".td", ".def"}:
            for number, line in enumerate(lines):
                if TD_RE.match(line.strip()) and not preceding_has_assessment(lines, number):
                    missing += 1
            continue
        if ext in {".cpp", ".h", ".c", ".hpp"}:
            missing += _cxx_missing(lines)
            continue
        if ext == ".py":
            for number, line in enumerate(lines):
                if re.match(r"^(?:async\s+)?def\s+\w+\s*\(|^class\s+\w+", line):
                    if not preceding_has_assessment(lines, number):
                        missing += 1
            continue
        if not any("Reference Assessment:" in line for line in lines[:40]):
            missing += 1
    return missing


# Defines cxx missing for the e200 target.
def _cxx_missing(lines: list[str]) -> int:
    missing = 0
    depth = 0
    fn_kw = re.compile(r"\b(if|for|while|switch|catch|return|sizeof|else)\b")
    for index, raw in enumerate(lines):
        code = re.sub(r"/\*.*?\*/", "", re.sub(r"//.*", "", raw))
        if depth == 0:
            sig = code.strip()
            if sig and "(" in sig and not sig.startswith("#") and not fn_kw.search(sig):
                blob = sig
                found = "{" in sig
                if not found:
                    for extra in lines[index + 1 : index + 8]:
                        piece = re.sub(r"//.*", "", extra)
                        blob += " " + piece.strip()
                        if ";" in blob and "{" not in blob.split(";")[0]:
                            break
                        if "{" in piece:
                            found = True
                            break
                if found and ")" in blob:
                    pre = blob.split("(")[0]
                    match = re.search(r"([~A-Za-z_][A-Za-z0-9_]*)\s*$", pre)
                    if match and match.group(1) not in {"if", "for", "while", "switch", "catch", "return"}:
                        if not preceding_has_assessment(lines, index):
                            missing += 1
            class_match = re.match(r"\s*(class|struct|enum|union)\s+[A-Za-z_]\w*", code)
            if class_match and not code.strip().endswith(";"):
                if not preceding_has_assessment(lines, index):
                    missing += 1
        for ch in code:
            if ch == "{":
                depth += 1
            elif ch == "}":
                depth = max(0, depth - 1)
    return missing


# Defines comment blocks for the e200 target.
def comment_blocks(text: str) -> list[tuple[int, str]]:
    blocks: list[tuple[int, str]] = []
    lines = text.splitlines()
    index = 0
    while index < len(lines):
        if lines[index].lstrip().startswith("//"):
            start = index
            chunk = [lines[index]]
            index += 1
            while index < len(lines) and lines[index].lstrip().startswith("//"):
                chunk.append(lines[index])
                index += 1
            body = "\n".join(chunk)
            if "Reference Assessment:" in body:
                blocks.append((start + 1, body))
        else:
            index += 1
    return blocks


# Defines section for the e200 target.
def _section(body: str, label: str) -> str:
    stripped = []
    for line in body.splitlines():
        text = re.sub(r"^\s*///?\s?", "", line)
        stripped.append(text)
    flat = "\n".join(stripped)
    start = flat.find(label)
    if start < 0:
        return ""
    rest = flat[start + len(label) :]
    positions = [rest.find("\n" + other) for other in LABELS if other != label]
    positions = [pos for pos in positions if pos >= 0]
    end = min(positions) if positions else len(rest)
    return rest[:end]


# Defines value after for the e200 target.
def _value_after(section: str) -> str:
    for line in section.splitlines():
        text = line.strip()
        if text:
            return text.split()[0]
    return ""


_PAGE_COUNTS: dict[str, int | None] = {}


# Defines pdf page count for the e200 target.
def pdf_page_count(rel: str) -> int | None:
    if rel in _PAGE_COUNTS:
        return _PAGE_COUNTS[rel]
    full = os.path.join(ROOT, rel)
    count: int | None
    try:
        from pypdf import PdfReader

        count = len(PdfReader(full).pages)
    except Exception:
        count = None
    _PAGE_COUNTS[rel] = count
    return count


# Defines validate block for the e200 target.
def validate_block(body: str, uids: set[str], manifest: set[str]) -> list[str]:
    errors: list[str] = []
    for label in LABELS:
        if label not in body:
            errors.append("missing " + label)
    requirements = _section(body, "Requirements:")
    references = _section(body, "References:")
    errata = _section(body, "Errata:")
    assessment = _value_after(_section(body, "Reference Assessment:"))
    if assessment not in ASSESSMENTS:
        errors.append("reference assessment %r is not in the vocabulary" % assessment)
    errata_value = _value_after(errata)
    if errata_value not in ERRATA:
        errors.append("errata status %r is not in the vocabulary" % errata_value)
    for uid in UID_RE.findall(requirements):
        if uid not in uids:
            errors.append("unknown requirement " + uid)
    paths = PDF_RE.findall(references)
    for rel in paths:
        rel = rel.rstrip(".,)")
        if rel not in manifest and not os.path.isfile(os.path.join(ROOT, rel)):
            errors.append("reference path is not in the manifest or the tree: " + rel)
        elif not os.path.isfile(os.path.join(ROOT, rel)):
            errors.append("reference path is not a file: " + rel)
    minimum = MIN_PDFS.get(assessment)
    if minimum is not None and len(paths) < minimum:
        errors.append(
            "%s cites %d PDF path(s); %d required" % (assessment, len(paths), minimum)
        )
    if assessment not in {"N/A", ""} and paths:
        if not PAGE_RE.search(references):
            errors.append("cited PDF has no PDF p. field")
    # A page number belongs to the PDF path above it, not to every cited file.
    current_pdf = None
    for line in references.splitlines():
        found_paths = [item.rstrip(".,)") for item in PDF_RE.findall(line)]
        if found_paths:
            current_pdf = found_paths[-1]
        for page in PAGE_RE.findall(line):
            number = int(page)
            if number < 1:
                errors.append("PDF page is not a positive integer")
                continue
            if current_pdf is None:
                errors.append("PDF p. %d appears before a PDF path" % number)
                continue
            count = pdf_page_count(current_pdf)
            if count is not None and number > count:
                errors.append(
                    "PDF p. %d is past %d pages in %s" % (number, count, current_pdf)
                )
    return errors


# Defines strip comments for the e200 target.
def strip_comments(text: str) -> str:
    out: list[str] = []
    i = 0
    n = len(text)
    while i < n:
        if text[i] == '"':
            out.append(text[i])
            i += 1
            while i < n:
                out.append(text[i])
                if text[i] == "\\" and i + 1 < n:
                    i += 1
                    out.append(text[i])
                elif text[i] == '"':
                    i += 1
                    break
                i += 1
            continue
        if text[i] == "/" and i + 1 < n and text[i + 1] == "/":
            i += 2
            while i < n and text[i] != "\n":
                i += 1
            continue
        if text[i] == "/" and i + 1 < n and text[i + 1] == "*":
            i += 2
            while i + 1 < n and not (text[i] == "*" and text[i + 1] == "/"):
                i += 1
            i = min(n, i + 2)
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


# Defines tokens for the e200 target.
def tokens(text: str) -> list[str]:
    stripped = strip_comments(text)
    found: list[str] = []
    i = 0
    n = len(stripped)
    while i < n:
        if stripped[i].isspace():
            i += 1
            continue
        if stripped[i] == '"':
            j = i + 1
            while j < n:
                if stripped[j] == "\\" and j + 1 < n:
                    j += 2
                    continue
                if stripped[j] == '"':
                    j += 1
                    break
                j += 1
            found.append(stripped[i:j])
            i = j
            continue
        j = i + 1
        while j < n and not stripped[j].isspace():
            j += 1
        found.append(stripped[i:j])
        i = j
    return found


# Defines comment only for the e200 target.
def comment_only(rel: str) -> tuple[bool, str]:
    old = subprocess.check_output(["git", "show", "HEAD:" + rel], cwd=ROOT)
    new_path = os.path.join(ROOT, rel)
    new = open(new_path, "rb").read()
    try:
        old_text = old.decode("utf-8")
        new_text = new.decode("utf-8")
    except UnicodeDecodeError as exc:
        return False, "not utf-8: " + str(exc)
    old_tokens = tokens(old_text)
    new_tokens = tokens(new_text)
    if old_tokens != new_tokens:
        return False, "non-comment tokens differ (%d vs %d)" % (len(old_tokens), len(new_tokens))
    diff = subprocess.check_output(["git", "diff", "-U0", "--", rel], cwd=ROOT, text=True)
    for line in diff.splitlines():
        if line.startswith(("+++", "---", "@@", "diff", "index")):
            continue
        if line.startswith("+") and not line[1:].lstrip().startswith("//"):
            return False, "added line is not a // comment: " + line
        if line.startswith("-") and not line[1:].lstrip().startswith("//"):
            return False, "removed line is not a // comment: " + line
    return True, "comment tokens unchanged; added and removed lines are // comments"


# Defines main for the e200 target.
def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--comment-only", metavar="FILE", help="compare FILE with HEAD")
    parser.add_argument("--write-baseline", action="store_true")
    parser.add_argument(
        "--project",
        choices=("double", "single"),
        default="double",
        help="double uses the downstream required-file scope; single uses scope.tsv",
    )
    args = parser.parse_args()
    os.chdir(ROOT)
    print("A reference path that exists is not technical validation of the cited page.")
    print("project: " + args.project)
    if args.comment_only:
        ok, detail = comment_only(args.comment_only)
        print(detail)
        return 0 if ok else 1
    uids = load_uids()
    manifest = load_manifest_paths()
    errors: list[str] = []
    if args.project == "single":
        files, absent = single_scope_files()
        baseline_path = SINGLE_BASELINE
        for rel in absent:
            errors.append("scope path is not a file: " + rel)
    else:
        files = scope_files()
        baseline_path = BASELINE_COUNT
    missing = undocumented_count(files)
    print("in-scope files: %d" % len(files))
    print("units without Reference Assessment: %d" % missing)
    print("discovery: text scan, not Clang AST")
    blocks = 0
    for rel in files:
        text = open(rel, encoding="utf-8", errors="replace").read()
        for line_no, body in comment_blocks(text):
            blocks += 1
            for problem in validate_block(body, uids, manifest):
                errors.append("%s:%d: %s" % (rel, line_no, problem))
    print("normalized blocks checked: %d" % blocks)
    if args.write_baseline:
        with open(baseline_path, "w", encoding="utf-8") as handle:
            if args.project == "single":
                handle.write(
                    "undocumented_units\t%d\nproject\tsingle\nmerge_base\t%s\ndiscovery\ttext scan, not Clang AST\n"
                    % (missing, MERGE_BASE)
                )
            else:
                handle.write(
                    "undocumented_units\t%d\nmerge_base\t%s\ndiscovery\ttext scan, not Clang AST\n"
                    % (missing, MERGE_BASE)
                )
        print("wrote " + baseline_path)
    elif os.path.isfile(baseline_path):
        baseline = None
        with open(baseline_path, encoding="utf-8") as handle:
            for line in handle:
                if line.startswith("undocumented_units"):
                    baseline = int(line.split("\t", 1)[1])
        if baseline is None:
            errors.append("baseline file has no undocumented_units row")
        elif missing > baseline:
            errors.append(
                "undocumented units increased from %d to %d" % (baseline, missing)
            )
        else:
            print("baseline undocumented units: %d" % baseline)
    else:
        print("no baseline count file; migration comparison skipped")
    if errors:
        for item in errors:
            print(item)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
