# Build the powerpc-vle-llvm Debian package.
#
#   make deb             configure, build, and pack the toolchain
#   make deb-dep         install Debian build dependencies
#   make clean           remove the build directory
#   make check-deb-name    check the package filename
#   make check-prefix-bin  check the install path and tool prefix
#   make check-pack-deb   check private shared libraries in the package
#
# The package installs at /opt/e200_toolchain. Executables in bin are named
# with the powerpc-unknown-eabi- prefix. JOBS is the parallel build count
# (nproc unless overridden). LINK_JOBS limits parallel links.
# DEB_TAG selects one tag when several tags point at HEAD.

ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))

override PREFIX := /opt/e200_toolchain
override TOOL_PREFIX := powerpc-unknown-eabi-
# Purpose: Cross-compile the e200 compiler-rt builtins into the package.
# Rationale: Clang looks up libclang_rt.builtins.a by the normalized triple. LLVM_ENABLE_RUNTIMES with no target list builds the host runtime, and this clang has only the PowerPC backend.
# Assumptions: The just-built clang accepts these flags, and the per-target runtime directory is lib/clang/<major>/lib/<triple>.
# Constraints: One hard-float e200z4251n3 archive. The triple does not encode the CPU, VLE, endianness, or float ABI, so those flags are explicit.
# Reference: Req: SRS133, plans/20261211_110105_deb-compiler-rt-builtins.md
# Reference: Req: SRS134, plans/20261211_110105_deb-compiler-rt-builtins.md
# Reference: Req: SRS178, plans/20261211_110105_deb-compiler-rt-builtins.md
BUILTIN_TRIPLE := powerpc-unknown-unknown-eabi
BUILTIN_CFLAGS := --target=$(BUILTIN_TRIPLE) -mcpu=e200z4251n3 -mbig-endian -mvle -mregnames -mhard-float -ffreestanding
BUILD_DIR ?= $(ROOT)/build/llvm
STAGE ?= $(ROOT)/build/deb/stage
DEB_DIR ?= $(ROOT)/build/deb
LINK_JOBS ?= 1
JOBS ?= $(shell nproc)
CMAKE ?= cmake

.DEFAULT_GOAL := deb

.PHONY: deb deb-dep clean check-deb-name check-prefix-bin check-pack-deb

deb:
	cd '$(ROOT)' && ./tools/deb/deb-name.sh >/dev/null
	'$(CMAKE)' -S '$(ROOT)/llvm' -B '$(BUILD_DIR)' -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX='$(PREFIX)' \
		-DLLVM_ENABLE_PROJECTS='clang;lld' \
		-DLLVM_TARGETS_TO_BUILD=PowerPC \
		-DLLVM_BUILTIN_TARGETS='$(BUILTIN_TRIPLE)' \
		-DBUILTINS_$(BUILTIN_TRIPLE)_COMPILER_RT_BAREMETAL_BUILD=ON \
		-DBUILTINS_$(BUILTIN_TRIPLE)_COMPILER_RT_BUILTINS_ENABLE_PIC=OFF \
		-DBUILTINS_$(BUILTIN_TRIPLE)_COMPILER_RT_INCLUDE_TESTS=OFF \
		-DBUILTINS_$(BUILTIN_TRIPLE)_CMAKE_SYSTEM_NAME=Generic \
		-DBUILTINS_$(BUILTIN_TRIPLE)_CMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY \
		-DBUILTINS_$(BUILTIN_TRIPLE)_CMAKE_C_FLAGS='$(BUILTIN_CFLAGS)' \
		-DBUILTINS_$(BUILTIN_TRIPLE)_CMAKE_CXX_FLAGS='$(BUILTIN_CFLAGS)' \
		-DBUILTINS_$(BUILTIN_TRIPLE)_CMAKE_ASM_FLAGS='$(BUILTIN_CFLAGS)' \
		-DLLVM_PARALLEL_LINK_JOBS='$(LINK_JOBS)'
	'$(CMAKE)' --build '$(BUILD_DIR)' --parallel '$(JOBS)'
	rm -rf '$(STAGE)'
	DESTDIR='$(STAGE)' '$(CMAKE)' --install '$(BUILD_DIR)'
	# Purpose: Rename staged executables so this bin directory does not shadow host clang, ld, or llvm tools.
	# Rationale: Clang treats powerpc-unknown-eabi-clang as the e200 target and looks up powerpc-unknown-eabi-ld before the host linker.
	# Assumptions: cmake --install has filled bin with the unprefixed LLVM names.
	# Constraints: The rename runs before the manifest, so the checksum list names the files the package installs.
	# Reference: plans/20261210_211313_deb-install-prefix.md
	'$(ROOT)/tools/deb/prefix-bin.sh' '$(STAGE)$(PREFIX)/bin' '$(TOOL_PREFIX)'
	install -D -m 644 '$(ROOT)/llvm/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/llvm/LICENSE.TXT'
	install -D -m 644 '$(ROOT)/clang/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/clang/LICENSE.TXT'
	install -D -m 644 '$(ROOT)/lld/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/lld/LICENSE.TXT'
	install -D -m 644 '$(ROOT)/compiler-rt/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/compiler-rt/LICENSE.TXT'
	@# Purpose: Record a SHA-256 checksum of every file installed into the package.
	@# Rationale: The package has to list each delivered file with a cryptographic checksum.
	@# Assumptions: The staged prefix is the set of files the package installs.
	@# Constraints: The manifest file itself is left out of its own list.
	@# Reference: Req: SRS179
	python3 '$(ROOT)/tools/e200/e200_manifest.py' \
		'$(STAGE)$(PREFIX)' \
		'$(STAGE)$(PREFIX)/manifest.sha256'
	'$(ROOT)/tools/deb/pack-deb.sh' '$(STAGE)' '$(PREFIX)' '$(DEB_DIR)'

deb-dep:
	'$(ROOT)/tools/deb/deb-dep.sh'

clean:
	rm -rf '$(ROOT)/build'

check-deb-name:
	'$(ROOT)/tools/deb/test-deb-name.sh'

check-prefix-bin:
	'$(ROOT)/tools/deb/test-prefix-bin.sh'

check-pack-deb:
	'$(ROOT)/tools/deb/test-pack-deb.sh'
