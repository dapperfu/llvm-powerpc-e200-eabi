#ifndef MULTICORE_SHARED_H
#define MULTICORE_SHARED_H

/* Address of the shared window in core 0 SRAM. MPC5748GDS Rev. 6 Table 4
   covers this byte. The other images use the address and do not link core 0. */
#define SHARED_BASE 0x4003F000u

#endif
