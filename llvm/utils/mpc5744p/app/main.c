/**
 * main is the freestanding entry named for the MPC5744P
 * lockstep core. Section 14.1 says Main Core_0 uses an
 * e200z4251n3 and Checker Core_0s, an e200z424, runs in
 * lock step with it. The function was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5744P Reference Manual [MPC5744PRM].pdf
 *     Document: MPC5744P Reference Manual
 *     Revision: Rev. 6
 *     Date: 06/2016
 *     Section: 14.1 Introduction
 *     Page: 355
 *     PDF Page: 717
 *     Main Core_0 uses an e200z4251n3 core. Checker Core_0s
 *     is an e200z424 and operates in lock step with Main
 *     Core_0. The chapter title on this page says e200z4d.
 *
 * Applicability:
 *   Chip: MPC5744P
 *   Silicon: unavailable
 *   Core: e200z4251n3. Checker e200z424.
 *   Restrictions: The function body stays as written.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_VERIFIED
 *
 * Verification:
 *   The function was not changed. This commit did not run a
 *   test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

volatile int app_sink;

// Defines main for the e200 target.
int main(void)
{
    app_sink = 1;
    return 0;
}
