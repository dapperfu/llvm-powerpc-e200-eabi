# Build the powerpc-vle-llvm Debian package.
#
#   make deb             configure, build, and pack the toolchain
#   make deb-dep         install Debian build dependencies
#   make clean           remove the build directory
#   make check-deb-name  check the package filename
#
# PREFIX is the absolute path recorded in the package. LINK_JOBS limits
# parallel links. DEB_TAG selects one tag when several tags point at HEAD.

ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))

PREFIX ?= /opt/nxp/powerpc-vle-llvm
BUILD_DIR ?= $(ROOT)/build/llvm
STAGE ?= $(ROOT)/build/deb/stage
DEB_DIR ?= $(ROOT)/build/deb
LINK_JOBS ?= 1
CMAKE ?= cmake

.DEFAULT_GOAL := deb

.PHONY: deb deb-dep clean check-deb-name

deb:
	cd '$(ROOT)' && ./tools/deb/deb-name.sh >/dev/null
	'$(CMAKE)' -S '$(ROOT)/llvm' -B '$(BUILD_DIR)' -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX='$(PREFIX)' \
		-DLLVM_ENABLE_PROJECTS='clang;lld' \
		-DLLVM_TARGETS_TO_BUILD=PowerPC \
		-DLLVM_PARALLEL_LINK_JOBS='$(LINK_JOBS)'
	'$(CMAKE)' --build '$(BUILD_DIR)'
	rm -rf '$(STAGE)'
	DESTDIR='$(STAGE)' '$(CMAKE)' --install '$(BUILD_DIR)'
	install -D -m 644 '$(ROOT)/llvm/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/llvm/LICENSE.TXT'
	install -D -m 644 '$(ROOT)/clang/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/clang/LICENSE.TXT'
	install -D -m 644 '$(ROOT)/lld/LICENSE.TXT' \
		'$(STAGE)$(PREFIX)/licenses/lld/LICENSE.TXT'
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
