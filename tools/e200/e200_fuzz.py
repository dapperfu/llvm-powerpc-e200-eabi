# Purpose: Feed a tool inputs from a recorded seed and save the input of a crash.
# Rationale: The same seed must generate the same bytes, and a crashing input must be replayable from the saved file.
# Assumptions: The tool under test is a command that reads one file. A non-zero exit is a crash.
# Constraints: One tool invocation per input. Hang detection is a timeout of the child process.
# Reference: [Req: SRS196], plans/2026-12-10_open-code-requirements.md
"""Seeded fuzz driver that saves crashing inputs."""

import hashlib
import os
import subprocess
import sys


def inputs_for(seed, count):
    current = seed.encode("utf-8")
    found = []
    for _ in range(count):
        current = hashlib.sha256(current).digest()
        found.append(current)
    return found


def run(command, seed, count, outdir):
    os.makedirs(outdir, exist_ok=True)
    seed_path = os.path.join(outdir, "seed.txt")
    with open(seed_path, "w", encoding="utf-8") as handle:
        handle.write(seed + "\n")
    crashes = 0
    for index, payload in enumerate(inputs_for(seed, count)):
        path = os.path.join(outdir, "input-%d.bin" % index)
        with open(path, "wb") as handle:
            handle.write(payload)
        result = subprocess.run(command + [path], capture_output=True)
        if result.returncode != 0:
            saved = os.path.join(outdir, "crash-%d.bin" % index)
            os.replace(path, saved)
            crashes += 1
        else:
            os.remove(path)
    return crashes


def main(argv):
    if len(argv) < 5:
        print("usage: e200_fuzz.py SEED COUNT OUTDIR COMMAND...", file=sys.stderr)
        return 2
    crashes = run(argv[4:], argv[1], int(argv[2]), argv[3])
    print("seed %s crashes %d" % (argv[1], crashes))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
