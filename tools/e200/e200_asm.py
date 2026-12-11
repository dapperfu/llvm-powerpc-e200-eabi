# Purpose: Assemble a branch with the shortest VLE encoding that reaches the target.
# Rationale: VLEPEM defines a 16-bit displacement and a 32-bit displacement for the same branch.
# Assumptions: The displacement is a byte offset from the branch instruction and is a multiple of two.
# Constraints: A target outside the 24-bit displacement is an error. The search stops after the long form.
# Reference: e200_references/instructions/Variable-Length Encoding Programming Environments Manual [VLEPEM].pdf, section 2.1.2
# Reference: [Req: SRS039], plans/2026-12-10_open-code-requirements.md
"""Shortest VLE branch encoding."""

from vle_isa import Isa


def assemble_branch(delta):
    return Isa().select_branch(delta)
