# Purpose: Print a version that includes the source revision and the build configuration.
# Rationale: The release record is the git revision plus the configuration name supplied at build time.
# Assumptions: E200_REVISION and E200_CONFIG are set by the packager. Absent values stay empty rather than invented.
# Constraints: This is the identification string. It does not claim an ISO 26262 qualification.
# Reference: [Req: SRS157], plans/2026-12-10_open-code-requirements.md
"""Print the e200 toolchain revision and configuration."""

import os
import sys


def version_text():
    revision = os.environ.get("E200_REVISION", "")
    config = os.environ.get("E200_CONFIG", "")
    return "e200 %s %s" % (revision, config)


def main(argv):
    if len(argv) > 1 and argv[1] not in ("-v", "--version"):
        print("usage: e200_version.py --version", file=sys.stderr)
        return 2
    print(version_text())
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
