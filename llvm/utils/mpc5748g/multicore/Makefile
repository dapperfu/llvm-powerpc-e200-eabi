# Implements: SRS224
# Implements: SRS225
# Implements: SRS228
# One application, three links. flash.srec is an srec_cat merge, not an ELF.

HERE := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
OUT ?= $(HERE)/out

CLANG ?= clang
LLD ?= ld.lld
OBJCOPY ?= llvm-objcopy
SREC_CAT ?= srec_cat

CPU0 := e200z4204n3
CPU1 := e200z4204n3
CPU2 := e200z210n3

ifneq ($(origin E200_CPU),undefined)
ifeq ($(strip $(E200_CPU)),)
$(error E200_CPU is empty)
endif
endif

CFLAGS := --target=powerpc-unknown-eabi -std=c89 -pedantic \
	-ffreestanding -fno-builtin -fno-common \
	-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables \
	-ffunction-sections -fdata-sections -msdata=eabi -G 8 \
	-Wall -Wextra -Werror -I$(HERE)/app

LDFLAGS := -m elf32ppc --gc-sections --orphan-handling=error

.DELETE_ON_ERROR:

.PHONY: core0 core1 core2 flash clean

core0: $(OUT)/core0/core0.elf
core1: $(OUT)/core1/core1.elf
core2: $(OUT)/core2/core2.elf
flash: $(OUT)/flash.srec

define assert_cpu
	if [ "$(origin E200_CPU)" = "undefined" ]; then :; \
	elif [ "$(E200_CPU)" = "$(1)" ]; then :; \
	else printf '%s\n' "E200_CPU=$(E200_CPU) is not $(1)"; exit 1; fi
endef

define compile_c
	$(call assert_cpu,$(2))
	mkdir -p $(dir $@)
	$(CLANG) $(CFLAGS) -mcpu=$(2) -c $(1) -o $@
endef

define compile_s
	$(call assert_cpu,$(2))
	mkdir -p $(dir $@)
	$(CLANG) $(CFLAGS) -mcpu=$(2) $(3) -c $(1) -o $@
endef

$(OUT)/core0/app.o: $(HERE)/app/app.c
	$(call compile_c,$(HERE)/app/app.c,$(CPU0))
$(OUT)/core0/add.o: $(HERE)/app/add.c
	$(call compile_c,$(HERE)/app/add.c,$(CPU0))
$(OUT)/core0/hook.o: $(HERE)/app/core0.c
	$(call compile_c,$(HERE)/app/core0.c,$(CPU0))
$(OUT)/core0/startup.o: $(HERE)/startup.S
	$(call compile_s,$(HERE)/startup.S,$(CPU0),-DMAIN=main0 -DRELEASE_CORES)
$(OUT)/core0/softfloat.o: $(HERE)/softfloat.S
	$(call compile_s,$(HERE)/softfloat.S,$(CPU0),)
$(OUT)/core0/boot.o: $(HERE)/boot_header.S
	$(call compile_s,$(HERE)/boot_header.S,$(CPU0),)
$(OUT)/core0/core0.elf: $(OUT)/core0/startup.o $(OUT)/core0/boot.o \
		$(OUT)/core0/app.o $(OUT)/core0/add.o $(OUT)/core0/hook.o \
		$(OUT)/core0/softfloat.o $(HERE)/core0.ld $(HERE)/sections.ldinc
	$(call assert_cpu,$(CPU0))
	$(LLD) $(LDFLAGS) -T $(HERE)/core0.ld -o $@ \
		$(OUT)/core0/startup.o $(OUT)/core0/boot.o \
		$(OUT)/core0/app.o $(OUT)/core0/add.o $(OUT)/core0/hook.o \
		$(OUT)/core0/softfloat.o
$(OUT)/core0/core0.srec: $(OUT)/core0/core0.elf
	$(OBJCOPY) -O srec $< $@

$(OUT)/core1/app.o: $(HERE)/app/app.c
	$(call compile_c,$(HERE)/app/app.c,$(CPU1))
$(OUT)/core1/add.o: $(HERE)/app/add.c
	$(call compile_c,$(HERE)/app/add.c,$(CPU1))
$(OUT)/core1/hook.o: $(HERE)/app/core1.c
	$(call compile_c,$(HERE)/app/core1.c,$(CPU1))
$(OUT)/core1/startup.o: $(HERE)/startup.S
	$(call compile_s,$(HERE)/startup.S,$(CPU1),-DMAIN=main1)
$(OUT)/core1/softfloat.o: $(HERE)/softfloat.S
	$(call compile_s,$(HERE)/softfloat.S,$(CPU1),)
$(OUT)/core1/core1.elf: $(OUT)/core1/startup.o $(OUT)/core1/app.o \
		$(OUT)/core1/add.o $(OUT)/core1/hook.o $(OUT)/core1/softfloat.o \
		$(HERE)/core1.ld $(HERE)/sections.ldinc
	$(call assert_cpu,$(CPU1))
	$(LLD) $(LDFLAGS) -T $(HERE)/core1.ld -o $@ \
		$(OUT)/core1/startup.o $(OUT)/core1/app.o \
		$(OUT)/core1/add.o $(OUT)/core1/hook.o $(OUT)/core1/softfloat.o
$(OUT)/core1/core1.srec: $(OUT)/core1/core1.elf
	$(OBJCOPY) -O srec $< $@

$(OUT)/core2/app.o: $(HERE)/app/app.c
	$(call compile_c,$(HERE)/app/app.c,$(CPU2))
$(OUT)/core2/add.o: $(HERE)/app/add.c
	$(call compile_c,$(HERE)/app/add.c,$(CPU2))
$(OUT)/core2/hook.o: $(HERE)/app/core2.c
	$(call compile_c,$(HERE)/app/core2.c,$(CPU2))
$(OUT)/core2/startup.o: $(HERE)/startup.S
	$(call compile_s,$(HERE)/startup.S,$(CPU2),-DMAIN=main2)
$(OUT)/core2/softfloat.o: $(HERE)/softfloat.S
	$(call compile_s,$(HERE)/softfloat.S,$(CPU2),)
$(OUT)/core2/core2.elf: $(OUT)/core2/startup.o $(OUT)/core2/app.o \
		$(OUT)/core2/add.o $(OUT)/core2/hook.o $(OUT)/core2/softfloat.o \
		$(HERE)/core2.ld $(HERE)/sections.ldinc
	$(call assert_cpu,$(CPU2))
	$(LLD) $(LDFLAGS) -T $(HERE)/core2.ld -o $@ \
		$(OUT)/core2/startup.o $(OUT)/core2/app.o \
		$(OUT)/core2/add.o $(OUT)/core2/hook.o $(OUT)/core2/softfloat.o
$(OUT)/core2/core2.srec: $(OUT)/core2/core2.elf
	$(OBJCOPY) -O srec $< $@

$(OUT)/flash.srec: $(OUT)/core0/core0.srec $(OUT)/core1/core1.srec \
		$(OUT)/core2/core2.srec
	@command -v $(SREC_CAT) >/dev/null 2>&1 || { \
	  printf '%s\n' "srec_cat is not on PATH; flash composition is blocked"; \
	  exit 1; \
	}
	mkdir -p $(dir $@)
	$(SREC_CAT) $(OUT)/core0/core0.srec $(OUT)/core1/core1.srec \
		$(OUT)/core2/core2.srec -o $@

clean:
	rm -rf $(OUT)
