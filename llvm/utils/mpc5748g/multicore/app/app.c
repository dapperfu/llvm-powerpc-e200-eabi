/* The file provides one entry for each of three cores.
 * Page 111 says this device has three application processor
 * cores. The manual does not describe these link entries.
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
 *     Section: 2.1 Introduction
 *     Page: 111
 *     PDF Page: 111
 *     There are three application processor cores. Table 2-1
 *     names Core0, Core1, and Core2.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names three cores.
 *   Restrictions: No function was changed.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   No function was changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */

#include "shared.h"

extern float core_add(float left, float right);
extern int core0_hook(void);
extern int core1_hook(void);
extern int core2_hook(void);

int core_mark = 1;
volatile int core_log[4] = {1, 2, 3, 4};
volatile float core_sink;
int core_gap;

/* Defines keep add for the e200 target. */
static void keep_add(void)
{
    core_sink = core_add(1.0f, 2.0f);
    core_log[0] = core_mark;
}

/* This entry is for core 0. Table 2-1 names Core0 as Main
 * Core 0, an e200z420. The manual does not describe this
 * entry function.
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
 *     Core0 is Main Core 0, an e200z420.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core0 as Main Core 0.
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
int main0(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core0_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 1u;
    return 0;
}

/* This entry is for core 1. Table 2-1 names Core1 as Main
 * Core 1, an e200z420. The manual does not describe this
 * entry function.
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
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core1 as Main Core 1.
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
int main1(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core1_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 2u;
    return 0;
}

/* This entry is for core 2. Table 2-1 names Core2 as
 * Peripheral Core_2, an e200z210. The manual does not
 * describe this entry function.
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
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: Table 2-1 names Core2 as Peripheral Core_2.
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
int main2(void)
{
    volatile unsigned *shared;

    keep_add();
    core_log[1] = core2_hook();
    core_log[2] = core_gap;
    shared = (volatile unsigned *)SHARED_BASE;
    *shared = 3u;
    return 0;
}
