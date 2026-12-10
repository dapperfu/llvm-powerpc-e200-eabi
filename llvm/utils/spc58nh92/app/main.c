/**
 * main is the freestanding entry named for the SPC58NH92
 * lockstep core. RM0452 says one e200z4256n3 is paired with
 * a safety checker in delayed lock-step, and DS12304 lists
 * SPC58NH92 as an e200z4 device. The function was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   STMicroelectronics:
 *     chips/SPC58 H Line Reference Manual [RM0452].pdf
 *     Document: RM0452
 *     Revision: Rev 4
 *     Date: June 2021
 *     Section: 2.1.2 Core features
 *     Page: 58
 *     PDF Page: 58
 *     One e200z4256n3 is paired with a safety checker in
 *     delayed lock-step. This page names SPC58xHx and does
 *     not print SPC58NH92.
 *     chips/SPC58EHx and SPC58NHx H Line Data Sheet [DS12304].pdf
 *     Document: DS12304
 *     Revision: Rev 5
 *     Date: June 2021
 *     Section: Features; ordering information
 *     Page: 1, 2
 *     PDF Page: 1, 2
 *     The features list says e200z4. The ordering table
 *     includes SPC58NH92.
 *
 * Applicability:
 *   Chip: SPC58xHx in RM0452. DS12304 lists SPC58NH92.
 *   Silicon: unavailable
 *   Core: e200z4256n3 on the RM0452 page. DS12304 says e200z4.
 *   Restrictions: The function body stays as written.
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

volatile int app_sink;

// Defines main for the e200 target.
int main(void)
{
    app_sink = 1;
    return 0;
}
