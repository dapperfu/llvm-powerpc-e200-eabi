#ifndef MULTICORE_SHARED_H
#define MULTICORE_SHARED_H

/* SHARED_BASE is 0x4003F000. Table 4 prints 128 KB from
 * 0x40020000 through 0x4003FFFF and does not print this
 * address or name Core 0. The macro was not changed.
 *
 * Requirements:
 *   MISSING - Derived device-specific requirement requires formal
 *   allocation.
 *
 * References:
 *   NXP:
 *     chips/MPC5748G Microcontroller Data Sheet [MPC5748G].pdf
 *     Document: MPC5748G
 *     Revision: Rev. 6
 *     Date: 11/2018
 *     Section: Table 4 RAM Memory Map
 *     Page: 8
 *     PDF Page: 8
 *     0x40020000 through 0x4003FFFF is 128 KB. The next row
 *     starts at 0x40040000. The footer names MPC5748G, not
 *     MPC5748GDS.
 *
 * Applicability:
 *   Chip: MPC5748G
 *   Silicon: unavailable
 *   Core: The RAM row does not name a core.
 *   Restrictions: The macro stays 0x4003F000.
 *
 * Errata:
 *   UNAVAILABLE. No mask-set errata file was opened.
 *
 * Reference Assessment:
 *   SINGLE_PARTIAL
 *
 * Verification:
 *   The macro was not changed. This commit did not run a test.
 *
 * Functional Safety:
 *   Objective: ASIL-D / SIL 4 tool qualification support.
 *   Evidence: Device-to-core configuration traceability.
 *   Review: AI-assisted reference check only. Independent human
 *   review is outstanding.
 */
#define SHARED_BASE 0x4003F000u

#endif
