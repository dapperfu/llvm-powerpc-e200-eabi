# Purpose: Recover the caller from the link register after a VLE call.
# Rationale: e_bl and se_bl store the next instruction address in LR, which is the return address of that frame.
# Assumptions: The leaf frame's return address is still in LR. A frame that saved LR elsewhere is reported as unresolved.
# Constraints: Only the link-register return is claimed. A missing LR is not replaced with a guessed address.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.3
# Reference: [Req: SRS194], plans/2026-12-10_open-code-requirements.md
"""Unwind one frame through LR."""


def unwind(lr):
    if lr is None:
        return "unresolved"
    return "caller 0x%x" % (lr & 0xFFFFFFFF)
