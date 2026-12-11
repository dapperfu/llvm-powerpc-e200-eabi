# Purpose: Report every function whose code differs between two linked images.
# Rationale: A byte difference inside a function symbol is one changed instruction range.
# Assumptions: Both files are ELF32 and function symbols cover the code that should be compared.
# Constraints: A function present on only one side is reported as added or removed. Bytes outside symbols are not called instructions.
# Reference: [Req: SRS202], plans/2026-12-10_open-code-requirements.md
"""Compare function bytes of two ELF32 images."""

import sys

from elf_image import ElfImage


def by_name(image):
    found = {}
    for func in image.functions:
        if func["name"]:
            found[func["name"]] = func
    return found


def function_bytes(image, func):
    text = image.section(".text")
    if text is None:
        return b""
    start = func["addr"] - text["addr"]
    if start < 0 or start > len(text["data"]):
        return b""
    return text["data"][start : start + func["size"]]


def compare(left_path, right_path):
    left = ElfImage(left_path)
    right = ElfImage(right_path)
    left_fns = by_name(left)
    right_fns = by_name(right)
    lines = []
    names = sorted(set(left_fns) | set(right_fns))
    for name in names:
        if name not in left_fns:
            lines.append("%s added at 0x%x" % (name, right_fns[name]["addr"]))
            continue
        if name not in right_fns:
            lines.append("%s removed at 0x%x" % (name, left_fns[name]["addr"]))
            continue
        a = function_bytes(left, left_fns[name])
        b = function_bytes(right, right_fns[name])
        limit = max(len(a), len(b))
        for offset in range(limit):
            byte_a = a[offset] if offset < len(a) else None
            byte_b = b[offset] if offset < len(b) else None
            if byte_a != byte_b:
                lines.append(
                    "%s differs at 0x%x and 0x%x"
                    % (
                        name,
                        left_fns[name]["addr"] + offset,
                        right_fns[name]["addr"] + offset,
                    )
                )
    return lines


def main(argv):
    if len(argv) != 3:
        print("usage: e200_compare.py LEFT RIGHT", file=sys.stderr)
        return 2
    lines = compare(argv[1], argv[2])
    for line in lines:
        print(line)
    return 1 if lines else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
