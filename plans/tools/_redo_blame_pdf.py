#!/usr/bin/env python3
"""Rewrite documentation commits so git blame shows the PDF path and page.

The executable tokens of each file stay the same. Comment lines gain the
repository path of the PDF. Commit subjects gain that same path and page.
"""

from __future__ import annotations

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import double_reference_check as drc

ROOT = "/projects/llvm-project"
START = "eb36c62da161"
INDEX = "/tmp/redo-blame.index"
FOLDERS = ("cores/", "chips/", "instructions/")
PARTS = {
    "AN4802": "e200_references/cores/MPC57xx e200zx Core Differences [AN4802].pdf",
    "AN4341": "e200_references/cores/Using the Performance Monitor Unit on the e200z760n3 Power Architecture Core [AN4341].pdf",
    "e200z0CORERM": "e200_references/cores/e200z0 Power Architecture Core Reference Manual [e200z0CORERM].pdf",
    "e200z3coreRM": "e200_references/cores/e200z3 Power Architecture Core Reference Manual [e200z3coreRM].pdf",
    "UM0434": "e200_references/cores/e200z3 PowerPC Core Reference Manual [UM0434].pdf",
    "e200z4RM": "e200_references/cores/e200z4 Power Architecture Core Reference Manual [e200z4RM].pdf",
    "e200z6RM": "e200_references/cores/e200z6 PowerPC Core Reference Manual [e200z6RM].pdf",
    "e200z6RMAD1": "e200_references/cores/Addendum to the e200z6 PowerPC Core Reference Manual [e200z6RMAD1].pdf",
    "e200z6RMAD": "e200_references/cores/Errata to the e200z6 PowerPC Core Reference Manual [e200z6RMAD].pdf",
    "e200z759n3CRM": "e200_references/cores/e200z759n3 Core Reference Manual [e200z759n3CRM].pdf",
    "e200z760RM": "e200_references/cores/e200z760n3 Power Architecture Core Reference Manual [e200z760RM].pdf",
}
PARTS_SORTED = sorted(PARTS, key=len, reverse=True)
NONE_FILE = "none. No architecture PDF defines this object."
HEADERS = (
    "Requirements:",
    "References:",
    "Applicability:",
    "Errata:",
    "Reference Assessment:",
    "Verification:",
    "Functional Safety:",
)
SEE = (
    "References:\n"
    "  See the comment on this definition.\n"
    "\n"
    "Applicability:\n"
    "  See the comment on this definition.\n"
    "\n"
    "Errata:\n"
    "  NOT_ASSESSED or N/A, as written on the definition."
)


# Defines git bytes for the e200 target.
def git_bytes(args, env=None, input_bytes=None):
    proc = subprocess.run(
        ["git", *args],
        cwd=ROOT,
        env=env,
        input=input_bytes,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        check=False,
    )
    if proc.returncode != 0:
        raise SystemExit(
            "git %s failed\n%s" % (" ".join(args), proc.stderr.decode("utf-8", "replace"))
        )
    return proc.stdout


# Defines git text for the e200 target.
def git_text(args, env=None):
    return git_bytes(args, env=env).decode("utf-8")


# Defines show file for the e200 target.
def show_file(rev, path):
    return git_bytes(["show", "%s:%s" % (rev, path)])


# Reports whether is comment line holds for the e200 target.
def is_comment_line(line):
    s = line.lstrip(" \t")
    return s.startswith("//") or s.startswith("/*") or s.startswith("*")


# Defines prefix line for the e200 target.
def prefix_line(line):
    guard = 0
    while guard < 6:
        guard += 1
        changed = False
        for folder in FOLDERS:
            start = 0
            while True:
                idx = line.find(folder, start)
                if idx < 0:
                    break
                prior = line[max(0, idx - 17) : idx]
                if prior.endswith("e200_references/"):
                    start = idx + len(folder)
                    continue
                end = line.find(".pdf", idx)
                if end < 0:
                    break
                line = line[:idx] + "e200_references/" + line[idx:]
                changed = True
                start = idx + 17 + len(folder)
                break
            if changed:
                break
        if not changed:
            break
    return line


# Defines pdfs in for the e200 target.
def pdfs_in(line):
    found = []
    start = 0
    while True:
        idx = line.find("e200_references/", start)
        if idx < 0:
            break
        end = line.find(".pdf", idx)
        if end < 0:
            break
        token = line[idx : end + 4]
        if "/blob/" not in token:
            found.append(token)
        start = end + 4
    return found


# Defines parts in for the e200 target.
def parts_in(line):
    found = []
    for part in PARTS_SORTED:
        start = 0
        while True:
            i = line.find(part, start)
            if i < 0:
                break
            before = line[i - 1] if i > 0 else ""
            after_at = i + len(part)
            after = line[after_at] if after_at < len(line) else ""
            before_ok = before == "" or not before.isalnum()
            after_ok = after == "" or not after.isalnum()
            if before_ok and after_ok:
                found.append(part)
                break
            start = i + 1
    return found


# Defines join pdf wraps for the e200 target.
def join_pdf_wraps(msg):
    ending = "\n" if msg.endswith("\n") else ""
    current = msg
    guard = 0
    while guard < 6:
        guard += 1
        lines = current.splitlines()
        out = []
        i = 0
        changed = False
        while i < len(lines):
            line = lines[i]
            if i + 1 < len(lines) and ".pdf" not in line:
                nxt = lines[i + 1]
                has_folder = False
                for folder in FOLDERS:
                    if folder in line or line.strip().startswith("Path:"):
                        has_folder = True
                if has_folder and ".pdf" in nxt and not is_field(nxt):
                    out.append(line.rstrip() + " " + nxt.strip())
                    i += 2
                    changed = True
                    continue
            out.append(line)
            i += 1
        current = "\n".join(out) + ending
        if not changed:
            break
    return current


# Reports whether is field holds for the e200 target.
def is_field(line):
    s = line.strip()
    if ":" not in s:
        return False
    head = s.split(":", 1)[0]
    if head == "":
        return False
    for ch in head:
        if not (ch.isalnum() or ch == " " or ch == "/"):
            return False
    return True


# Defines unwrap fields for the e200 target.
def unwrap_fields(msg):
    lines = msg.splitlines()
    out = []
    keys = ("Path:", "Page:", "PDF Page:", "Section:", "Table/Figure:", "Part Number:")
    for line in lines:
        if out:
            prev = out[-1].lstrip(" ")
            prev_key = False
            for key in keys:
                if prev.startswith(key):
                    prev_key = True
            if prev_key and line.startswith(" ") and not is_field(line):
                out[-1] = out[-1] + " " + line.strip()
                continue
        out.append(line)
    ending = "\n" if msg.endswith("\n") else ""
    return "\n".join(out) + ending


# Defines message blocks for the e200 target.
def message_blocks(msg):
    text = unwrap_fields(join_pdf_wraps(msg))
    blocks = []
    cur = {}

    # Defines flush for the e200 target.
    def flush():
        if cur.get("part") or cur.get("path"):
            if "path" not in cur and cur.get("part") in PARTS:
                cur["path"] = PARTS[cur["part"]]
            blocks.append(dict(cur))
        cur.clear()

    for line in text.splitlines():
        body = line.strip()
        if body.startswith("Reference:") or body.startswith("References:"):
            flush()
            continue
        if body.startswith("Part Number:"):
            if cur.get("part"):
                flush()
            cur["part"] = body.split(":", 1)[1].strip()
            continue
        if body.startswith("Path:"):
            cur["path"] = prefix_line(body.split(":", 1)[1].strip())
            continue
        if body.startswith("Section:"):
            cur["section"] = body.split(":", 1)[1].strip()
            continue
        if body.startswith("PDF Page:"):
            cur["pdf_page"] = body.split(":", 1)[1].strip()
            continue
    flush()
    return blocks


# Defines section numbers for the e200 target.
def section_numbers(text):
    found = []
    token = ""
    i = 0
    while i < len(text):
        ch = text[i]
        if ch.isdigit():
            token = ch
            i += 1
            saw_dot = False
            while i < len(text) and (text[i].isdigit() or text[i] == "."):
                if text[i] == ".":
                    saw_dot = True
                token += text[i]
                i += 1
            if saw_dot and token.endswith("."):
                token = token[:-1]
            if saw_dot and token not in found:
                found.append(token)
            continue
        i += 1
    return found


# Defines pages for part for the e200 target.
def pages_for_part(blocks, part, comment_text):
    numbers = section_numbers(comment_text)
    matched = []
    fallback_path = PARTS.get(part, "")
    same = []
    for block in blocks:
        bpath = block.get("path", "")
        if block.get("part") != part and part not in bpath:
            continue
        if not bpath and fallback_path:
            bpath = fallback_path
        if not bpath:
            continue
        same.append(block)
        section = block.get("section", "")
        page = block.get("pdf_page", "")
        hit = False
        for num in numbers:
            start = 0
            while True:
                at = section.find(num, start)
                if at < 0:
                    break
                after = section[at + len(num) : at + len(num) + 1]
                before = section[at - 1 : at] if at else ""
                after_ok = after not in "0123456789."
                before_ok = before not in "0123456789."
                if after_ok and before_ok:
                    hit = True
                    break
                start = at + len(num)
            if hit:
                break
        if hit and page:
            matched.append((bpath, page))
    if matched:
        return matched
    if numbers:
        if fallback_path:
            return [(fallback_path, "")]
        if same and same[0].get("path"):
            return [(same[0]["path"], "")]
        return []
    if len(same) == 1 and same[0].get("path"):
        return [(same[0]["path"], same[0].get("pdf_page", ""))]
    if fallback_path:
        return [(fallback_path, "")]
    return []


# Defines decomment line for the e200 target.
def decomment_line(line):
    s = line.strip()
    if s.startswith("//"):
        return s[2:].strip()
    return s


# Defines grab for the e200 target.
def grab(body, header):
    try:
        i = body.index(header)
    except ValueError:
        return None
    j = i + 1
    while j < len(body):
        if body[j] in HEADERS or body[j].startswith("Implements:"):
            break
        j += 1
    return body[i + 1 : j]


# Defines indent block for the e200 target.
def indent_block(rows):
    out = []
    for row in rows:
        if row == "":
            out.append("")
        else:
            out.append("  " + row)
    return "\n".join(out).strip("\n")


# Defines pairs from lines for the e200 target.
def pairs_from_lines(lines, blocks):
    pairs = []
    current = None
    comment_text = "\n".join(decomment_line(line) for line in lines)
    for line in lines:
        pl = prefix_line(line)
        found = pdfs_in(pl)
        for path in found:
            current = path
            pairs.append((path, ""))
        body = line.strip()
        if body.startswith("//"):
            body = decomment_line(line)
        if body.startswith("PDF Page:"):
            page = body.split(":", 1)[1].strip()
            if current:
                pairs.append((current, page))
        for page in page_numbers(line):
            if current:
                pairs.append((current, page))
        for part in parts_in(line):
            for path, page in pages_for_part(blocks, part, comment_text):
                current = path
                pairs.append((path, page))
    return pairs


# Defines strip file suffix for the e200 target.
def strip_file_suffix(line):
    newline = "\n" if line.endswith("\n") else ""
    s = line[:-1] if newline else line
    marker = " File: "
    idx = s.rfind(marker)
    if idx >= 0:
        tail = s[idx + len(marker) :].lstrip()
        if (
            tail.startswith("e200_references/")
            or tail.startswith("none.")
            or tail.startswith("cores/")
            or tail.startswith("chips/")
            or tail.startswith("instructions/")
        ):
            s = s[:idx]
    return s + newline


# Defines page numbers for the e200 target.
def page_numbers(line):
    found = []
    token = "PDF p. "
    start = 0
    while True:
        i = line.find(token, start)
        if i < 0:
            break
        j = i + len(token)
        k = j
        while k < len(line) and (line[k].isdigit()):
            k += 1
        if k > j:
            found.append(line[j:k])
        start = k
    return found


# Defines format cites for the e200 target.
def format_cites(pairs):
    order = []
    pages = {}
    for path, page in pairs:
        if path not in pages:
            order.append(path)
            pages[path] = []
        if page and page not in pages[path]:
            pages[path].append(page)
    bits = []
    for path in order:
        if pages[path]:
            bits.append(path + " PDF p. " + ", ".join(pages[path]))
        else:
            bits.append(path)
    return bits


# Defines reference group for the e200 target.
def reference_group(lines):
    text = "".join(lines)
    if ".pdf" in text or "Reference Part Number:" in text:
        return True
    if "Reference Assessment:" in text or "References:" in text:
        return True
    for part in PARTS_SORTED:
        if part in text:
            return True
    return False


# Defines expand comments for the e200 target.
def expand_comments(lines, refs_by_part):
    if not reference_group(lines):
        return lines, []
    lines = [strip_file_suffix(line) for line in lines]
    text = "".join(lines)
    pairs = pairs_from_lines(lines, refs_by_part)
    summary_bits = format_cites(pairs)
    if not summary_bits:
        if "Reference Part Number:" in text:
            print("no PDF for a part-number comment", flush=True)
            return lines, []
        if "Reference Assessment:" not in text and "References:" not in text:
            return lines, []
        summary = NONE_FILE
        summary_bits = [NONE_FILE]
    else:
        summary = "; ".join(summary_bits)
    out = []
    suffix = " File: " + summary
    for line in lines:
        if line.strip() == "" or not is_comment_line(line):
            out.append(line)
            continue
        stamped = prefix_line(line)
        if stamped.endswith("\n"):
            base = stamped[:-1]
            newline = "\n"
        else:
            base = stamped
            newline = "\n" if line.endswith("\n") else ""
        if suffix in base:
            out.append(base + newline)
        else:
            out.append(base + suffix + newline)
    return out, summary_bits


# Defines expand group for the e200 target.
def expand_group(lines, refs_by_part):
    out = []
    cites = []
    buf = []

    # Defines flush for the e200 target.
    def flush():
        if not buf:
            return
        commentish = True
        saw_comment = False
        for item in buf:
            if item.strip() == "":
                continue
            if is_comment_line(item):
                saw_comment = True
            else:
                commentish = False
        if commentish and saw_comment:
            expanded, found = expand_comments(buf, refs_by_part)
            out.extend(expanded)
            cites.extend(found)
        else:
            out.extend(buf)
        buf.clear()

    for line in lines:
        if is_comment_line(line) or (buf and line.strip() == ""):
            buf.append(line)
        else:
            flush()
            out.append(line)
    flush()
    return out, cites


# Defines canon for the e200 target.
def canon(line):
    s = line.replace("\n", "")
    marker = " File: "
    idx = s.rfind(marker)
    if idx >= 0:
        tail = s[idx + len(marker) :].lstrip()
        if ".pdf" in tail or tail.startswith("none."):
            s = s[:idx]
    return s.replace("e200_references/", "")


# Reports whether is stamp line holds for the e200 target.
def is_stamp_line(line):
    s = line.lstrip(" \t")
    if not s.startswith("// File:"):
        return False
    return canon(line).strip() == "//"


# Defines align for the e200 target.
def align(orig_lines, our_lines, commit, path):
    mapping = {}
    oi = 0
    for ui, line in enumerate(our_lines):
        if oi >= len(orig_lines):
            raise SystemExit(
                "align extra %s %s our=%r" % (commit, path, line[:120])
            )
        if canon(line) != canon(orig_lines[oi]):
            raise SystemExit(
                "align mismatch %s %s\norig=%r\nour=%r"
                % (commit, path, orig_lines[oi][:160], line[:160])
            )
        mapping[oi] = ui
        oi += 1
    if oi != len(orig_lines):
        raise SystemExit("align short %s %s %d/%d" % (commit, path, oi, len(orig_lines)))
    return mapping


# Defines split keep for the e200 target.
def split_keep(text):
    if text == b"":
        return []
    s = text.decode("utf-8")
    parts = s.split("\n")
    if s.endswith("\n"):
        return [item + "\n" for item in parts[:-1]]
    return [item + "\n" for item in parts[:-1]] + [parts[-1]]


# Defines join lines for the e200 target.
def join_lines(lines):
    return "".join(lines).encode("utf-8")


# Defines opcodes for the e200 target.
def opcodes(a, b):
    import difflib

    sm = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
    return sm.get_opcodes()


# Defines replay for the e200 target.
def replay(our_bytes, orig_parent, orig_child, refs_by_part, commit, path):
    if orig_parent == orig_child:
        return our_bytes, [], []
    orig_lines = split_keep(orig_parent)
    child_lines = split_keep(orig_child)
    our_lines = split_keep(our_bytes)
    mapping = align(orig_lines, our_lines, commit, path)
    inserts = {}
    deletes = set()
    raw_comments = []
    cites = []
    for tag, i1, i2, j1, j2 in opcodes(orig_lines, child_lines):
        if tag == "equal":
            continue
        if i1 == len(orig_lines):
            at = len(our_lines)
        else:
            at = mapping[i1]
        if tag == "insert":
            expanded, found = expand_group(child_lines[j1:j2], refs_by_part)
            inserts.setdefault(at, []).extend(expanded)
            cites.extend(found)
            raw_comments.extend(child_lines[j1:j2])
        elif tag == "delete":
            end = mapping[i2 - 1]
            start = mapping[i1]
            for ui in range(start, end + 1):
                deletes.add(ui)
        elif tag == "replace":
            end = mapping[i2 - 1]
            start = mapping[i1]
            for ui in range(start, end + 1):
                deletes.add(ui)
            expanded, found = expand_group(child_lines[j1:j2], refs_by_part)
            inserts.setdefault(start, []).extend(expanded)
            cites.extend(found)
            raw_comments.extend(child_lines[j1:j2])
        else:
            raise SystemExit("unknown opcode " + tag)
    out = []
    for idx, line in enumerate(our_lines):
        if idx in inserts:
            out.extend(inserts[idx])
        if idx not in deletes:
            out.append(line)
    if len(our_lines) in inserts:
        out.extend(inserts[len(our_lines)])
    return join_lines(out), cites, raw_comments


# Defines rewrite message for the e200 target.
def rewrite_message(msg, cites, raw_comments):
    original = msg
    summary_bits = []
    seen = set()
    for bit in cites:
        if bit not in seen:
            seen.add(bit)
            summary_bits.append(bit)
    summary = "; ".join(summary_bits)
    if SEE in msg:
        body = [decomment_line(line) for line in raw_comments]
        refs = grab(body, "References:")
        appl = grab(body, "Applicability:")
        err = grab(body, "Errata:")
        if refs is not None and appl is not None and err is not None:
            replacement = (
                "References:\n"
                + indent_block(refs)
                + "\n\nApplicability:\n"
                + indent_block(appl)
                + "\n\nErrata:\n"
                + indent_block(err)
            )
            msg = msg.replace(SEE, replacement)
        elif summary:
            msg = msg.replace(
                "See the comment on this definition.",
                summary,
            )
        msg = msg.replace(
            "Prompt: Complete the plan.",
            "Prompt: Redo all of it so when git blame runs you can see exactly the file.",
        )
    msg = join_pdf_wraps(msg)
    ending = "\n" if msg.endswith("\n") else ""
    msg = "\n".join(prefix_line(line) for line in msg.splitlines()) + ending
    if summary:
        lines = msg.splitlines()
        if summary not in lines[0]:
            lines[0] = lines[0] + " | " + summary
        msg = "\n".join(lines) + ending
    if not msg.endswith("\n"):
        msg += "\n"
    if summary == "" and SEE not in original and msg == (original if original.endswith("\n") else original + "\n"):
        return original if original.endswith("\n") else original + "\n"
    return msg


# Defines file mode for the e200 target.
def file_mode(rev, path):
    text = git_text(["ls-tree", rev, "--", path]).strip()
    if text == "":
        return "100644"
    return text.split(" ", 1)[0]


# Defines main for the e200 target.
def main():
    start = sys.argv[1] if len(sys.argv) > 1 else START
    start_parent = git_text(["rev-parse", start + "^"]).strip()
    expected = git_text(["rev-parse", "HEAD"]).strip()
    commits = [
        item
        for item in git_text(["rev-list", "--reverse", start_parent + ".." + expected]).splitlines()
        if item
    ]
    print("commits %d from %s" % (len(commits), expected[:12]), flush=True)
    if os.path.exists(INDEX):
        os.remove(INDEX)
    index_env = os.environ.copy()
    index_env["GIT_INDEX_FILE"] = INDEX
    git_bytes(["read-tree", start_parent], env=index_env)
    our_files = {}
    new_parent = start_parent
    changed_messages = 0

    # Defines replay one for the e200 target.
    def replay_one(commit, new_parent):
        nonlocal changed_messages
        parents = git_text(["rev-list", "--parents", "-n", "1", commit]).split()
        if len(parents) != 2:
            raise SystemExit("not a single-parent commit " + commit)
        orig_parent = parents[1]
        msg = git_text(["log", "-1", "--format=%B", commit])
        refs_by_part = message_blocks(msg)
        all_cites = []
        raw_comments = []
        status = git_bytes(
            ["diff-tree", "-r", "--no-commit-id", "--name-status", "-z", commit]
        ).split(b"\0")
        i = 0
        touched = []
        while i + 1 < len(status):
            kind = status[i].decode("utf-8")
            path = status[i + 1].decode("utf-8")
            if kind.startswith("R") or kind.startswith("C"):
                raise SystemExit("rename in " + commit)
            touched.append((kind, path))
            i += 2
        for kind, path in touched:
            if kind.startswith("D"):
                our_files.pop(path, None)
                git_bytes(["update-index", "--force-remove", "--", path], env=index_env)
                continue
            orig_child = show_file(commit, path)
            if kind.startswith("A"):
                orig_p = b""
            else:
                orig_p = show_file(orig_parent, path)
            if path in our_files:
                our_p = our_files[path]
            else:
                our_p = orig_p
            if b"\0" in orig_child:
                our_c = orig_child
                cites = []
                raw = []
            else:
                our_c, cites, raw = replay(
                    our_p, orig_p, orig_child, refs_by_part, commit, path
                )
                if drc.tokens(our_c.decode("utf-8")) != drc.tokens(orig_child.decode("utf-8")):
                    raise SystemExit("token mismatch %s %s" % (commit, path))
            our_files[path] = our_c
            blob = git_bytes(["hash-object", "-w", "--stdin"], input_bytes=our_c).decode().strip()
            mode = file_mode(commit, path)
            git_bytes(
                ["update-index", "--add", "--cacheinfo", mode, blob, path],
                env=index_env,
            )
            all_cites.extend(cites)
            raw_comments.extend(raw)
        new_msg = rewrite_message(msg, all_cites, raw_comments)
        if new_msg != (msg if msg.endswith("\n") else msg + "\n"):
            changed_messages += 1
        tree = git_text(["write-tree"], env=index_env).strip()
        ident = git_text(
            ["log", "-1", "--format=%an%x00%ae%x00%aI%x00%cn%x00%ce%x00%cI", commit]
        ).rstrip("\n").split("\0")
        env = os.environ.copy()
        env["GIT_AUTHOR_NAME"] = ident[0]
        env["GIT_AUTHOR_EMAIL"] = ident[1]
        env["GIT_AUTHOR_DATE"] = ident[2]
        env["GIT_COMMITTER_NAME"] = ident[3]
        env["GIT_COMMITTER_EMAIL"] = ident[4]
        env["GIT_COMMITTER_DATE"] = ident[5]
        new_parent = git_bytes(
            ["commit-tree", tree, "-p", new_parent],
            env=env,
            input_bytes=new_msg.encode("utf-8"),
        ).decode().strip()
        return new_parent

    for nth, commit in enumerate(commits, 1):
        new_parent = replay_one(commit, new_parent)
        if nth % 25 == 0:
            print("replayed %d" % nth, flush=True)
    print("replayed %d, messages changed %d, tip %s" % (len(commits), changed_messages, new_parent), flush=True)
    for path, data in our_files.items():
        try:
            old = show_file(expected, path)
        except SystemExit:
            continue
        if b"\0" in old:
            continue
        if drc.tokens(data.decode("utf-8")) != drc.tokens(old.decode("utf-8")):
            raise SystemExit("final token mismatch " + path)
    # Defines tokens match for the e200 target.
    def tokens_match(tip):
        for path, data in our_files.items():
            try:
                old = show_file(tip, path)
            except SystemExit:
                continue
            if b"\0" in old or b"\0" in data:
                continue
            if drc.tokens(data.decode("utf-8")) != drc.tokens(old.decode("utf-8")):
                raise SystemExit("final token mismatch " + path)

    while True:
        now = git_text(["rev-parse", "HEAD"]).strip()
        if now != expected:
            extras = [
                item
                for item in git_text(["rev-list", "--reverse", expected + ".." + now]).splitlines()
                if item
            ]
            print("absorbing %d commits landed during rewrite" % len(extras), flush=True)
            for commit in extras:
                new_parent = replay_one(commit, new_parent)
            expected = now
            commits.extend(extras)
            continue
        tokens_match(expected)
        git_bytes(["update-ref", "refs/backup/pre-blame-redo", expected])
        proc = subprocess.run(
            ["git", "update-ref", "refs/heads/powerpc-unknown-eabi", new_parent, expected],
            cwd=ROOT,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            check=False,
        )
        if proc.returncode == 0:
            break
        print(proc.stderr.decode("utf-8", "replace"), flush=True)
    print("branch now %s" % new_parent, flush=True)
    porcelain = git_text(["status", "--porcelain"])
    blocked = []
    for line in porcelain.splitlines():
        if line.startswith("??"):
            continue
        path = line[3:].strip()
        if path == "e200_references":
            continue
        blocked.append(line)
    if blocked:
        print("tracked edits left in place; branch pointer moved")
        for line in blocked:
            print(line)
        return 0
    git_bytes(["reset", "--hard", "HEAD"])
    print("worktree reset to rewritten tip", flush=True)
    return 0


# Defines blame shas for the e200 target.
def blame_shas(path):
    raw = git_text(["blame", "-p", "--", path])
    shas = []
    for line in raw.splitlines():
        if line.startswith("\t"):
            continue
        if len(line) >= 40 and line[0] in "0123456789abcdef" and line[8] in "0123456789abcdef":
            parts = line.split()
            if len(parts) >= 3 and len(parts[0]) == 40:
                shas.append(parts[0])
    return shas


# Defines stamp file for the e200 target.
def stamp_file(path):
    full = os.path.join(ROOT, path)
    with open(full, "r", encoding="utf-8") as handle:
        original = handle.read()
    if "Reference Part Number:" not in original and "e200_references/" not in original:
        return False
    lines = split_keep(original.encode("utf-8"))
    shas = blame_shas(path)
    if len(shas) != len(lines):
        print("blame length %s %d vs %d" % (path, len(shas), len(lines)), flush=True)
        return False
    messages = {}
    out = []
    i = 0
    changed = False
    while i < len(lines):
        line = lines[i]
        if not is_comment_line(line):
            out.append(line)
            i += 1
            continue
        j = i
        buf = []
        while j < len(lines) and (is_comment_line(lines[j]) or lines[j].strip() == ""):
            if lines[j].strip() == "" and j + 1 < len(lines) and not is_comment_line(lines[j + 1]):
                break
            buf.append(lines[j])
            j += 1
        if not reference_group(buf):
            out.extend(buf)
            i = j
            continue
        sha = shas[i]
        if sha not in messages:
            messages[sha] = git_text(["log", "-1", "--format=%B", sha])
        expanded, _cites = expand_comments(buf, message_blocks(messages[sha]))
        if expanded != buf:
            changed = True
        out.extend(expanded)
        i = j
    if not changed:
        return False
    new_text = "".join(out)
    if drc.tokens(new_text) != drc.tokens(original):
        print("token mismatch, skipped " + path, flush=True)
        return False
    with open(full, "w", encoding="utf-8") as handle:
        handle.write(new_text)
    print("stamped " + path, flush=True)
    return True


# Defines stamp clean files for the e200 target.
def stamp_clean_files():
    dirty = set()
    for line in git_text(["status", "--porcelain"]).splitlines():
        if line.startswith("??"):
            continue
        dirty.add(line[3:].strip())
    names = git_text(["ls-files", "*.td", "*.h", "*.cpp", "*.c"]).splitlines()
    stamped = []
    for path in names:
        if path in dirty:
            continue
        if stamp_file(path):
            stamped.append(path)
    print("stamped %d files" % len(stamped), flush=True)
    return stamped


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "stamp":
        sys.exit(0 if stamp_clean_files() or True else 1)
    sys.exit(main())
