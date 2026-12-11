# Purpose: Report each file and ELF section whose SHA-256 differs from the manifest.
# Rationale: An image check has to name the section that changed, not only the file.
# Assumptions: Manifest lines are "<sha256>  <relative path>". ELF files yield one line per section.
# Constraints: A non-ELF file is checked as a whole file only. ELF64 is checked as a whole file only.
# Reference: [Req: SRS200], plans/2026-12-10_open-code-requirements.md
"""Verify files and ELF sections against a SHA-256 manifest."""

import os
import sys

from elf_image import ElfImage
from e200_manifest import checksum


def load_manifest(path):
    expected = {}
    with open(path, encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if not line:
                continue
            digest, rel = line.split(None, 1)
            expected[rel] = digest
    return expected


def check(root, manifest_path):
    expected = load_manifest(manifest_path)
    mismatches = []
    for rel, digest in sorted(expected.items()):
        path = os.path.join(root, rel)
        if not os.path.isfile(path):
            mismatches.append("%s missing" % rel)
            continue
        actual = checksum(path)
        if actual != digest:
            mismatches.append("%s file %s != %s" % (rel, actual, digest))
        with open(path, "rb") as handle:
            header = handle.read(5)
        if len(header) >= 5 and header[:4] == b"\x7fELF" and header[4] == 1:
            image = ElfImage(path)
            for section in image.sections:
                if not section["name"]:
                    continue
                key = "%s#%s" % (rel, section["name"])
                if key in expected and expected[key] != section["sha256"]:
                    mismatches.append(
                        "%s section %s" % (rel, section["name"])
                    )
    return mismatches


def main(argv):
    if len(argv) != 3:
        print("usage: e200_verify.py ROOT MANIFEST", file=sys.stderr)
        return 2
    bad = check(argv[1], argv[2])
    for line in bad:
        print(line)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
