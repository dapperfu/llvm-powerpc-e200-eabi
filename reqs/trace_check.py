#!/usr/bin/env python3
"""Check the two-way links between the requirements and the files of this branch.

Every file that differs from the branch point recorded in BASELINE must have
a row in reqs/trace/file_register.tsv that names the requirements justifying
it, and every requirement must be reachable from a file through an "Implements: <UID>"
or "Verifies: <UID>" comment, or through a "[Req: <UID>]" comment. A
document-class row is a record of those links and is not itself a link. A
"[Req:]" comment counts as Implements outside test trees and as Verifies
under llvm/test, clang/test, lld/test, lldb/test, compiler-rt/test,
mlir/test, bolt/test, and flang/test. The older tokens keep the role they
name.

File rules (always errors):

  F1  a file that differs from the baseline has no register row;
  F2  a register row names a file that does not differ from the baseline;
  F3  a register row names a UID that does not exist, or one that a newer
      requirement of the same series has replaced;
  F4  a file of class "required" does not carry a link comment for a UID its
      row names;
  F5  a file carries a link comment for a UID its row does not name;
  F6  a row has no UID or no justification, or an unknown class.

Coverage rules (errors with --strict, otherwise reported as open):

  C1  a current SRS or IRS requirement has no Implements link;
  C2  a current SRS or IRS requirement qualified by Test has no Verifies link.

Accounting rules (always errors):

  A1  an open requirement (C1 or C2) has no row in
      reqs/trace/open_requirements.tsv saying how it will be closed;
  A2  a row there names a requirement that is no longer open, or names the
      wrong gaps, or uses an unknown disposition.

open_requirements.tsv columns: uid  gaps  disposition  note. Dispositions:
baseline (unmodified LLVM provides it; needs a link and a test), test (code is
linked; needs a test), code (needs new code), blocked-source (needs a source
document that is not in reference/), document (closed by a document or a
process record, not by code), too-much (feasible but large; the note says
what partial evidence is planned).

Register columns, tab separated, with a header line:

  path  class  uids  justification  deviation

A path ending in "/" covers every file below it and is meant for generated
output only. Classes: required (code or test; must carry the link comments),
build-dependency (needed by a required file, no requirement of its own),
tooling (requirements and build tooling), document (cannot carry a comment).
uids is a comma separated list. deviation is empty or names the requirement
the file breaches and why.

Usage: trace_check.py [--strict] [--matrix] <requirements directory>
Exit status: 0 when the applied rules hold, 1 otherwise.
"""

import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_reqs  # noqa: E402  (reuses the .sdoc parser)

# Checks that every requirement link comment resolves to a known UID.
# [Req: SRS177]
# [Req: SRS172]

# powerpc-unknown-eabi forked from upstream at this commit. The register
# covers files that differ from here. The previous pin, 369509affcce, sits
# 5710 upstream files earlier, so the check rejected the branch for files
# this history already contains.
BASELINE = "53764bb41498a56c9c4f7fd49c1f22bb2a5544dc"
DISPOSITIONS = ("baseline", "test", "code", "blocked-source", "document", "too-much")
CLASSES = ("required", "build-dependency", "tooling", "document")
OLD_LINK = re.compile(r"\b(Implements|Verifies): ((?:SSS|SRS|IRS|STD)\d+)\b")
REQ_LINK = re.compile(r"\[Req:\s*((?:SSS|SRS|IRS|STD)\d+)\]")
TEST_PREFIXES = (
    "llvm/test/",
    "clang/test/",
    "lld/test/",
    "lldb/test/",
    "compiler-rt/test/",
    "mlir/test/",
    "bolt/test/",
    "flang/test/",
)


# Defines req role for the e200 target.
def req_role(rel):
    """Return the trace role of a [Req:] comment in a repository-relative path."""
    rel = rel.replace("\\", "/")
    if rel.startswith(TEST_PREFIXES):
        return "Verifies"
    return "Implements"


# Defines git for the e200 target.
def git(root, *args):
    """Return the output lines of a git command run in root."""
    out = subprocess.run(
        ("git", "-C", root) + args, check=True, capture_output=True, text=True
    ).stdout
    return [line for line in out.split("\n") if line]


# Defines load requirements for the e200 target.
def load_requirements(reqs_dir):
    """Return ({uid: requirement}, set of UIDs replaced by a successor)."""
    by_uid = {}
    replaced = set()
    for dirpath, _, filenames in sorted(os.walk(reqs_dir)):
        for name in sorted(filenames):
            if name.endswith(".sdoc"):
                path = os.path.join(dirpath, name)
                with open(path, encoding="utf-8") as handle:
                    text = handle.read()
                for req in check_reqs.parse(path)[1]:
                    block = text.split("UID: %s\n" % req["uid"], 1)[1]
                    block = re.split(r"^\[", block, flags=re.M)[0]
                    req["test"] = "Qualification method: Test" in block
                    by_uid[req["uid"]] = req
    for uid, req in by_uid.items():
        for parent in req["parents"]:
            if check_reqs.series(parent) == check_reqs.series(uid):
                replaced.add(parent)
    return by_uid, replaced


# Defines load register for the e200 target.
def load_register(path, errors):
    """Return [(path, class, [uids], justification, deviation)]."""
    rows = []
    with open(path, encoding="utf-8") as handle:
        lines = handle.read().split("\n")
    for number, line in enumerate(lines[1:], 2):
        if not line or line.startswith("#"):
            continue
        cells = line.split("\t")
        if len(cells) != 5:
            errors.append("F6 register line %d: %d columns, not 5" % (number, len(cells)))
            continue
        uids = [uid for uid in cells[2].split(",") if uid]
        rows.append((cells[0], cells[1], uids, cells[3], cells[4]))
    return rows


# Defines links in for the e200 target.
def links_in(path, rel):
    """Return the set of (role, uid) link comments in a file."""
    try:
        with open(path, encoding="utf-8") as handle:
            text = handle.read()
    except (UnicodeDecodeError, OSError):
        return set()
    found = set(OLD_LINK.findall(text))
    role = req_role(rel)
    for uid in REQ_LINK.findall(text):
        found.add((role, uid))
    return found


# Defines main for the e200 target.
def main(argv):
    flags = set(arg for arg in argv[1:] if arg.startswith("--"))
    args = [arg for arg in argv[1:] if not arg.startswith("--")]
    if len(args) != 1 or flags - {"--strict", "--matrix"}:
        sys.stderr.write(__doc__)
        return 1
    reqs_dir = os.path.abspath(args[0])
    root = git(reqs_dir, "rev-parse", "--show-toplevel")[0]
    errors = []
    opened = []

    by_uid, replaced = load_requirements(reqs_dir)
    rows = load_register(os.path.join(reqs_dir, "trace", "file_register.tsv"), errors)
    changed = set(git(root, "diff", "--name-only", BASELINE, "--"))
    changed |= set(git(root, "ls-files", "--others", "--exclude-standard"))

    exact = {}
    prefixes = []
    for row in rows:
        path, cls, uids, justification, _ = row
        if path in exact:
            errors.append("F6 %s: two register rows" % path)
        exact[path] = row
        if path.endswith("/"):
            prefixes.append(path)
        if cls not in CLASSES:
            errors.append("F6 %s: unknown class '%s'" % (path, cls))
        if not uids or not justification.strip():
            errors.append("F6 %s: no UID or no justification" % path)
        for uid in uids:
            if uid not in by_uid:
                errors.append("F3 %s: unknown requirement %s" % (path, uid))
            elif uid in replaced:
                errors.append("F3 %s: %s has a successor" % (path, uid))

    covered = set()
    implements = {}
    verifies = {}
    for path in sorted(changed):
        row = exact.get(path)
        if row is None:
            prefix = [p for p in prefixes if path.startswith(p)]
            if not prefix:
                errors.append("F1 %s: no register row" % path)
            else:
                covered.add(prefix[0])
            continue
        covered.add(path)
        _, cls, uids, _, _ = row
        # A requirement document quotes link comments as examples; it is the
        # target of the links, never a carrier of them. Document-class rows
        # are the same kind of record: they discuss links, they do not add any.
        if path.endswith(".sdoc") or cls == "document":
            found = set()
        else:
            found = links_in(os.path.join(root, path), path)
        linked = set(uid for _, uid in found)
        if cls == "required":
            for uid in uids:
                if uid not in linked:
                    errors.append("F4 %s: no link comment for %s" % (path, uid))
        for uid in sorted(linked - set(uids)):
            errors.append("F5 %s: link comment for %s is not in the register" % (path, uid))
        for role, uid in found:
            (implements if role == "Implements" else verifies).setdefault(uid, []).append(path)
    for path in sorted(set(exact) - covered):
        errors.append("F2 %s: registered but unchanged from the baseline" % path)

    for uid in sorted(by_uid):
        if check_reqs.series(uid) not in ("SRS", "IRS") or uid in replaced:
            continue
        if uid not in implements:
            opened.append("C1 %s: no Implements comment" % uid)
        if by_uid[uid]["test"] and uid not in verifies:
            opened.append("C2 %s: no Verifies comment" % uid)

    gaps = {}
    for line in opened:
        gaps.setdefault(line.split()[1].rstrip(":"), []).append(line.split()[0])
    accounted = {}
    with open(os.path.join(reqs_dir, "trace", "open_requirements.tsv"), encoding="utf-8") as handle:
        for line in handle.read().split("\n")[1:]:
            if line:
                cells = line.split("\t")
                accounted[cells[0]] = cells
                if len(cells) != 4 or cells[2] not in DISPOSITIONS:
                    errors.append("A2 %s: bad row" % cells[0])
                elif cells[0] not in gaps:
                    errors.append("A2 %s: accounted for but no longer open" % cells[0])
                elif cells[1] != ",".join(sorted(gaps[cells[0]])):
                    errors.append("A2 %s: open gaps are %s" % (cells[0], ",".join(sorted(gaps[cells[0]]))))
    for uid in sorted(set(gaps) - set(accounted)):
        errors.append("A1 %s: open but not accounted for" % uid)
    tally = {}
    for cells in accounted.values():
        tally[cells[2]] = tally.get(cells[2], 0) + 1

    if "--matrix" in flags:
        for uid in sorted(by_uid):
            if check_reqs.series(uid) in ("SRS", "IRS"):
                print("%s\tImplements\t%s" % (uid, ",".join(sorted(set(implements.get(uid, []))))))
                print("%s\tVerifies\t%s" % (uid, ",".join(sorted(set(verifies.get(uid, []))))))
    strict = "--strict" in flags
    for line in errors + (opened if strict else []):
        sys.stderr.write("trace_check: %s\n" % line)
    deviations = sum(1 for row in rows if row[4].strip())
    print("trace_check: open by disposition: " + ", ".join("%s %d" % (k, tally[k]) for k in DISPOSITIONS if k in tally))
    print(
        "trace_check: %d files, %d register rows, %d errors, %d open requirements, "
        "%d deviations" % (len(changed), len(rows), len(errors), len(opened), deviations)
    )
    return 1 if errors or (strict and opened) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
