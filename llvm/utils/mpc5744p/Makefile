# One ELF for the MPC5744P lockstep application core (e200z4251n3).
# Chapter 7.2 names Main Core_0 as an e200z425n3 and Checker Core_0s
# as an e200z424 in lock step. The addendum names the e200z4251n3.
# This line stays e200z4251n3.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   NXP:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual
#     Revision: Rev. 6
#     Date: 06/2016
#     Section: 7.2 Core modules
#     Page: 173
#     PDF Page: 535
#     The Main Core_0 uses an e200z425n3 core. Checker Core_0s
#     uses an e200z424 core in lock step.
#   NXP:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual Addendum
#     Revision: Rev. 2
#     Date: 10/2017
#     Section: Core Detailed Description
#     Page: 118
#     PDF Page: 119
#     The e200z4251n3 and e200z424 are dual-issue, 32-bit Power
#     VLE compliant designs.
#
# Applicability:
#   Chip: MPC5744P
#   Silicon: unavailable
#   Core: e200z4251n3 as written on this line
#   Restrictions: The core token stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The core token was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# Memory and RCHW come from MPC5744PRM Rev. 6.1.
# The opened file footer prints Rev. 6, 06/2016, and the addendum
# footer prints Rev. 2, 10/2017. Table 2-6 is the device memory map,
# and section 56.4.5.2 describes the RCHW. This sentence stays
# Rev. 6.1 and states no address.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   NXP:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual Addendum
#     Revision: Rev. 2
#     Date: 10/2017
#     Section: Table 2-6 Overview memory map
#     Page: 77
#     PDF Page: 78
#     The table shows the device memory map for the MPC5744P.
#   NXP:
#     reference/chips/MPC5744P/MPC5744PRM-6.1.pdf
#     Document: MPC5744P Reference Manual
#     Revision: Rev. 6
#     Date: 06/2016
#     Section: 56.4.5.2 Reset Configuration Half-Word
#     Page: 2233
#     PDF Page: 2595
#     Each boot sector contains the RCHW at offset 00h.
#
# Applicability:
#   Chip: MPC5744P
#   Silicon: unavailable
#   Core: the core named on the line above
#   Restrictions: The revision token stays Rev. 6.1.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The revision token was not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# Composition of multiple
# ELFs with srec_cat is not required for this lockstep part; flash.srec is
# produced with llvm-objcopy. If a multi-image merge is needed elsewhere,
# srec_cat is currently absent from PATH in this environment.

HERE := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
OUT ?= $(HERE)/out

CLANG ?= clang
LLD ?= ld.lld
OBJCOPY ?= llvm-objcopy
SREC_CAT ?= srec_cat

CPU := e200z4251n3

CFLAGS := --target=powerpc-unknown-eabi -std=c89 -pedantic -g0 \
	-ffreestanding -fno-builtin -fno-common -nostdlib \
	-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables \
	-ffunction-sections -fdata-sections -msdata=eabi -G 8 \
	-Wall -Wextra -Werror -Wno-missing-multilib -I$(HERE)/app

LDFLAGS := -m elf32ppc --gc-sections --orphan-handling=error

.DELETE_ON_ERROR:

.PHONY: app flash clean check-srec-cat

app: $(OUT)/app.elf
flash: $(OUT)/flash.srec

check-srec-cat:
	@command -v $(SREC_CAT) >/dev/null 2>&1 || { \
	  printf '%s\n' "srec_cat is not on PATH; multi-ELF composition is blocked"; \
	  exit 1; \
	}

$(OUT)/main.o: $(HERE)/app/main.c
	mkdir -p $(dir $@)
	$(CLANG) $(CFLAGS) -mcpu=$(CPU) -c $< -o $@

$(OUT)/startup.o: $(HERE)/startup.S
	mkdir -p $(dir $@)
	$(CLANG) $(CFLAGS) -mcpu=$(CPU) -c $< -o $@

$(OUT)/boot.o: $(HERE)/boot_header.S
	mkdir -p $(dir $@)
	$(CLANG) $(CFLAGS) -mcpu=$(CPU) -c $< -o $@

$(OUT)/app.elf: $(OUT)/startup.o $(OUT)/boot.o $(OUT)/main.o \
		$(HERE)/app.ld $(HERE)/sections.ldinc
	$(LLD) $(LDFLAGS) -T $(HERE)/app.ld -o $@ \
		$(OUT)/startup.o $(OUT)/boot.o $(OUT)/main.o

$(OUT)/app.srec: $(OUT)/app.elf
	$(OBJCOPY) -O srec $< $@

$(OUT)/flash.srec: $(OUT)/app.srec
	mkdir -p $(dir $@)
	cp $< $@

clean:
	rm -rf $(OUT)
