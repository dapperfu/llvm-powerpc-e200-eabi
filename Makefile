# Build the powerpc-vle-llvm Debian package.
#
#   make deb             configure, build, and pack the toolchain
#   make deb-dep         install Debian build dependencies
#   make clean           remove the build directory
#   make check-deb-name    check the package filename
#   make check-prefix-bin  check the install path and tool prefix
#   make check-pack-deb   check private shared libraries in the package
#
# The package installs at /opt/e200-toolchain. Executables in bin are named
# with the powerpc-unknown-eabi- prefix. JOBS is the parallel build count
# (nproc unless overridden). LINK_JOBS limits parallel links.
# DEB_TAG selects one tag when several tags point at HEAD.

ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))

override PREFIX := /opt/e200-toolchain
override TOOL_PREFIX := powerpc-unknown-eabi-
# Purpose: Keep the LLVM configure from building one unsuffixed builtins archive.
# Rationale: That archive would be found for every CPU. The per-variant archives are built by tools/deb/build-e200-runtimes.sh after clang is installed.
# Assumptions: An empty LLVM_BUILTIN_TARGETS clears a previous configure that named powerpc-unknown-unknown-eabi.
# Constraints: The script, not this configure, chooses the CPU, VLE, and float flags.
# Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
BUILD_DIR ?= $(ROOT)/build/llvm
STAGE ?= $(ROOT)/build/deb/stage
DEB_DIR ?= $(ROOT)/build/deb
LINK_JOBS ?= 1
JOBS ?= $(shell nproc)
CMAKE ?= cmake
# Purpose: Give clang and llc a default target whose backend is built.
# Rationale: LLVM sets the default triple only when the native target is built, so a PowerPC-only build defaulted to "unknown". The host triple has no backend here, so tests that generate code for the default target failed.
# Constraints: The installed tools are prefixed powerpc-unknown-eabi-, so clang takes its target from the name. This default covers unprefixed use and the test suites. The triple is written in its four-field normalized form, because lit appends an environment field to a three-field triple.
DEFAULT_TRIPLE ?= powerpc-unknown-unknown-eabi

.DEFAULT_GOAL := deb

.PHONY: deb deb-dep clean check-deb-name check-prefix-bin check-pack-deb

deb:
	cd '$(ROOT)' && ./tools/deb/deb-name.sh >/dev/null
	'$(CMAKE)' -S '$(ROOT)/llvm' -B '$(BUILD_DIR)' -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX='$(PREFIX)' \
		-DLLVM_ENABLE_PROJECTS='clang;lld' \
		-DLLVM_TARGETS_TO_BUILD=PowerPC \
		-DLLVM_DEFAULT_TARGET_TRIPLE='$(DEFAULT_TRIPLE)' \
		-DLLVM_BUILTIN_TARGETS='' \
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
	# Purpose: Install one builtins archive per working target, and EWL for each VLE hard-float variant.
	# Rationale: The staged clang is the compiler, and the manifest must list the archives the package delivers.
	# Assumptions: cmake --install has created the prefix, and build/llvm/bin/clang accepts the e200 processors.
	# Constraints: This runs before the manifest. DEVKIT is not modified.
	# Reference: [Req: SRS283], plans/20261211_111737_working-target-runtimes.md
	'$(ROOT)/tools/deb/build-e200-runtimes.sh' '$(BUILD_DIR)' '$(STAGE)$(PREFIX)' '$(JOBS)'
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
