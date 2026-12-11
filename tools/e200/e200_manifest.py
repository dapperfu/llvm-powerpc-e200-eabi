# Purpose: Write a manifest that lists every file with a SHA-256 checksum.
# Rationale: The package requirement asks for a checksum of each installed file.
# Assumptions: The directory tree is the package contents. Symbolic links are recorded as links, not followed.
# Constraints: The manifest file itself is omitted when it is inside the tree. Section lines are written only for ELF32 images.
# Reference: [Req: SRS179], plans/2026-12-10_open-code-requirements.md
"""Write a SHA-256 manifest for a directory tree."""

import hashlib
import os
import sys

from elf_image import ElfImage


def files_of(root):
    found = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames.sort()
        for name in sorted(filenames):
            found.append(os.path.join(dirpath, name))
    return found


def checksum(path):
    digest = hashlib.sha256()
    with open(path, "rb") as handle:
        while True:
            block = handle.read(1 << 16)
            if not block:
                break
            digest.update(block)
    return digest.hexdigest()


def write_manifest(root, destination):
    lines = []
    for path in files_of(root):
        if os.path.abspath(path) == os.path.abspath(destination):
            continue
        rel = os.path.relpath(path, root)
        lines.append("%s  %s\n" % (checksum(path), rel))
        with open(path, "rb") as handle:
            header = handle.read(5)
        if len(header) >= 5 and header[:4] == b"\x7fELF" and header[4] == 1:
            for section in ElfImage(path).sections:
                if section["name"]:
                    lines.append(
                        "%s  %s#%s\n" % (section["sha256"], rel, section["name"])
                    )
    with open(destination, "w", encoding="utf-8") as handle:
        handle.writelines(lines)
    return len(lines)


def main(argv):
    if len(argv) != 3:
        print("usage: e200_manifest.py ROOT MANIFEST", file=sys.stderr)
        return 2
    count = write_manifest(argv[1], argv[2])
    print("%d files" % count)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
