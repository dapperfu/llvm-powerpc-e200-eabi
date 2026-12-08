# One ELF for the SPC58NH92 lockstep application core (e200z4256n3).
# Memory and RCHW come from SPC58NH92RM Rev. 6.1. Composition of multiple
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
