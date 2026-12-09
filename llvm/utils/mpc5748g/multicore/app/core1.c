/* The hook is built for core 1. Table 2-1 names Core1 as
 * Main Core 1, an e200z420. Section 12.1 calls that second
 * e200Z4204n3 instance Z4b or main core 1.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 2-1 Processor cores
 *     Page: 111
 *     PDF Page: 111
 *     Core1 is Main Core 1, an e200z420.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 12.1 Introduction
 *     Page: 267
 *     PDF Page: 267
 *     The second Z4 instance is Z4b or main core 1.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core1 as Main Core 1, an e200z420.
 *   Restrictions: The function was not changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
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

/* The marker is 11. Table 2-1 names Main Core 1 and does
 * not print 11. The return value was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: Table 2-1 Processor cores
 *     Page: 111
 *     PDF Page: 111
 *     Core1 is Main Core 1, an e200z420. The row does not
 *     print a marker value.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core1 as Main Core 1.
 *   Restrictions: The return value stays 11.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The return value was not changed. This commit did not
 *   run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
int core1_hook(void)
{
    return 11;
}
