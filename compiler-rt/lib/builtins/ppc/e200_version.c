/*
 * Purpose: Put the same revision identification in the runtime library that the version tool prints.
 * Rationale: A program can read the string from the linked runtime without asking the host tool.
 * Assumptions: The packager passes the revision and configuration as macros. Empty macros stay empty.
 * Constraints: The symbol is a constant string. It is not a qualification claim.
 * Reference: [Req: SRS157], plans/2026-12-10_open-code-requirements.md
 */
#ifndef E200_REVISION
#define E200_REVISION ""
#endif
#ifndef E200_CONFIG
#define E200_CONFIG ""
#endif

const char e200_runtime_version[] =
    "e200 " E200_REVISION " " E200_CONFIG;
