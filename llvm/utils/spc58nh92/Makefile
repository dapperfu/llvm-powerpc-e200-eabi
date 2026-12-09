# One ELF for the SPC58NH92 lockstep application core (e200z4256n3).
# Section 2.1.2 names a processing-shell e200z4256n3 paired with a
# safety checker in delayed lock-step. The page names SPC58xHx, not
# SPC58NH92. This line stays SPC58NH92 and e200z4256n3.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   STMicroelectronics:
#     chips/SPC58 H Line Reference Manual [RM0452].pdf
#     Document: RM0452
#     Revision: Rev 4
#     Date: June 2021
#     Section: 2.1.2 Core features
#     Page: 58
#     PDF Page: 58
#     The processing shell consists of dual e200z4256n3 CPUs, one
#     core being paired with a safety checker core in delayed
#     lock-step mode. The page names SPC58xHx.
#
# Applicability:
#   Chip: The opened page names SPC58xHx, not SPC58NH92.
#   Silicon: unavailable
#   Core: e200z4256n3
#   Restrictions: The names on this line stay as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SINGLE_PARTIAL
#
# Verification:
#   The names were not changed. This commit did not run a test.
#
# Functional Safety:
#   Objective: ASIL-D / SIL 4 tool qualification support.
#   Evidence: Device-to-core configuration traceability.
#   Review: AI-assisted reference check only. Independent human
#   review is outstanding.
# Memory and RCHW come from SPC58NH92RM Rev. 6.1.
# No file named SPC58NH92RM Rev. 6.1 is in the reference collection.
# RM0452 Rev 4 was not used as that document. This sentence stays
# as written and states no address.
#
# Requirements:
#   MISSING - Derived device-specific requirement requires formal
#   allocation.
#
# References:
#   Manufacturer unavailable. The named manual was not opened.
#     No file named SPC58NH92RM Rev. 6.1 was opened.
#     Document: SPC58NH92RM
#     Revision: Rev. 6.1, as written on this line
#     Date: unavailable
#     Section: unavailable
#     Page: unavailable
#     PDF Page: unavailable
#     The named manual was not opened. The collection file
#     chips/SPC58 H Line Reference Manual [RM0452].pdf is Rev 4
#     and was not used as a substitute.
#
# Applicability:
#   Chip: SPC58NH92, as written on this line
#   Silicon: unavailable
#   Core: unavailable from the named manual
#   Restrictions: The sentence stays as written.
#
# Errata:
#   UNAVAILABLE. No mask-set errata file was opened.
#
# Reference Assessment:
#   SOURCE_MISSING
#
# Verification:
#   The sentence was not changed. This commit did not run a test.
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

CPU := e200z4256n3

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
