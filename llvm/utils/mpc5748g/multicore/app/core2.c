/* The hook is built for core 2. Table 2-1 names Core2 as
 * Peripheral Core_2, an e200z210. Section 12.1 calls the
 * e200z210n3 Z2 and does not print main core 2.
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
 *     Core2 is Peripheral Core_2, an e200z210.
 *     chips/MPC5748G Reference Manual [MPC5748GRM].pdf
 *     Document: MPC5748G Reference Manual
 *     Revision: Rev. 7.1
 *     Date: 01/2019
 *     Section: 12.1 Introduction
 *     Page: 267
 *     PDF Page: 267
 *     The e200z210n3 is referred to as Z2 or e200Z2. The
 *     page names main core 0 and main core 1, not main core 2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core2 as Peripheral Core_2, an e200z210.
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

/* The marker is 12. Table 2-1 names Peripheral Core_2 and
 * does not print 12. The return value was not changed.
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
 *     Core2 is Peripheral Core_2, an e200z210. The row does
 *     not print a marker value.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core2 as Peripheral Core_2.
 *   Restrictions: The return value stays 12.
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
int core2_hook(void)
{
    return 12;
}
