# Purpose: Name the general-purpose, condition, link, count, and machine-state registers.
# Rationale: VLEPEM uses the Book E register set and does not add a separate register file.
# Assumptions: The 32 GPRs are the registers the processor implements. SPE vector registers are not offered here.
# Constraints: A name outside this set is rejected.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 1.1
# Reference: [Req: SRS192], plans/2026-12-10_open-code-requirements.md
"""Register names for an e200 core."""

NAMES = ["r%d" % n for n in range(32)] + ["cr", "lr", "ctr", "xer", "msr"]


def lookup(name):
    if name not in NAMES:
        raise KeyError(name)
    return name
