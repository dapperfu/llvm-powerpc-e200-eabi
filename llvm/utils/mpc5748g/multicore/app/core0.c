/* The hook is built for core 0. Table 2-1 names Core0 as
 * Main Core 0, an e200z420. Section 12.1 calls that first
 * e200Z4204n3 instance Z4a or main core 0.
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
 *     Core0 is Main Core 0, an e200z420. Core1 is Main Core 1,
 *     an e200z420. Core2 is Peripheral Core_2, an e200z210.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 12.1 Introduction
 *     Page: 267
 *     PDF Page: 267
 *     The e200Z4204n3 is referred to as Z4. The first instance
 *     is Z4a or main core 0. The second is Z4b or main core 1.
 *     The e200z210n3 is referred to as Z2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core0 as Main Core 0, an e200z420.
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

/* The marker is 10. Table 2-1 names Main Core 0 and does
 * not print 10. The return value was not changed.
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
 *     Core0 is Main Core 0, an e200z420. The row does not
 *     print a marker value.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core0 as Main Core 0.
 *   Restrictions: The return value stays 10.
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
int core0_hook(void)
{
    return 10;
}
