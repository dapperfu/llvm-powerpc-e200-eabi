# MPC5748G image. The processor is the full core name. There is no e200z4
# default. The runtime library is not compiled: reference/MPC5748G.md has
# not recorded an implemented-instruction list, so no compiler-rt unit can
# be translated yet. The image is the label in start.S.
# Implements: SRS208

ifeq ($(origin E200_CPU), undefined)
$(error MPC5748G image requires E200_CPU=e200z4204n3 or E200_CPU=e200z210n3)
endif
ifeq ($(strip $(E200_CPU)),)
$(error MPC5748G image requires E200_CPU=e200z4204n3 or E200_CPU=e200z210n3)
endif
ifneq ($(E200_CPU),e200z4204n3)
ifneq ($(E200_CPU),e200z210n3)
$(error MPC5748G image rejects E200_CPU=$(E200_CPU))
endif
endif

HERE := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

.PHONY: image
image: image.elf

image.elf: $(HERE)start.S
	$(MC) -triple=powerpc-unknown-eabi -mcpu=$(E200_CPU) -filetype=obj $(HERE)start.S -o start.o
	$(LD) -m elf32ppc -e _start -o $@ start.o
