#!/usr/bin/env python3
"""Check the two-way links between the requirements and the files of this branch.

Every file that differs from the LLVM baseline must have a row in
reqs/trace/file_register.tsv that names the requirements justifying it, and
every requirement must be reachable from a file through an "Implements: <UID>"
or "Verifies: <UID>" comment.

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

  C1  a current SRS or IRS requirement has no "Implements:" comment;
  C2  a current SRS or IRS requirement qualified by Test has no "Verifies:"
      comment.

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

# Verifies: SRS177
# Verifies: SRS172

BASELINE = "ac97c618880d96084bdfedb0f87ef6f4be3030d6"
CLASSES = ("required", "build-dependency", "tooling", "document")
LINK = re.compile(r"\b(Implements|Verifies): ((?:SSS|SRS|IRS|STD)\d+)\b")


def git(root, *args):
    """Return the output lines of a git command run in root."""
    out = subprocess.run(
        ("git", "-C", root) + args, check=True, capture_output=True, text=True
    ).stdout
    return [line for line in out.split("\n") if line]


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


def links_in(path):
    """Return the set of (role, uid) link comments in a file."""
    try:
        with open(path, encoding="utf-8") as handle:
            return set(LINK.findall(handle.read()))
    except (UnicodeDecodeError, OSError):
        return set()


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
        # target of the links, never a carrier of them.
        found = set() if path.endswith(".sdoc") else links_in(os.path.join(root, path))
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

    if "--matrix" in flags:
        for uid in sorted(by_uid):
            if check_reqs.series(uid) in ("SRS", "IRS"):
                print("%s\tImplements\t%s" % (uid, ",".join(sorted(set(implements.get(uid, []))))))
                print("%s\tVerifies\t%s" % (uid, ",".join(sorted(set(verifies.get(uid, []))))))
    strict = "--strict" in flags
    for line in errors + (opened if strict else []):
        sys.stderr.write("trace_check: %s\n" % line)
    deviations = sum(1 for row in rows if row[4].strip())
    print(
        "trace_check: %d files, %d register rows, %d errors, %d open requirements, "
        "%d deviations" % (len(changed), len(rows), len(errors), len(opened), deviations)
    )
    return 1 if errors or (strict and opened) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
