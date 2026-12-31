# Packaging for the PowerPC e200/VLE LLVM toolchain.
#
#   make deb            build the toolchain and write
#                       powerpc-vle-llvm-<version>.deb
#                       (<llvm>~git<YYYYMMDD>.<commit>[.dirty])
#   make deb-toolchain  install the host packages that build needs, on
#                       Ubuntu 20.04, 22.04, 24.04 and any later 2x.04
#   make deb-deps       same as deb-toolchain: apt install every package
#                       needed to build LLVM and the package
#   make deb-clean      remove the package and its staging tree (keeps the build)
#   make clean          remove the build tree and the packages
#   make win            on Windows, build the toolchain and write the
#                       self-extracting $(WIN_OUT)/powerpc-vle-llvm-<version>-windows-x64.exe;
#                       see "Windows package" below
#   make win-deps       fetch the x64 Python and the SWIG "make win" needs
#   make win-clean      remove the .exe and its staging tree (keeps the build)
#   make windows-toolchain        build the Windows installer in a Windows
#                                 container; see "Windows installer" below
#   make windows-toolchain-clean  remove the installer and the zip
#
# The package holds clang, lld, lldb, the LLVM binutils, the compiler-rt
# builtins for the e200 cores and the EWL C library (third-party/e200_ewl2),
# which is compiled with that clang for each VLE runtime variant with hardware
# floating point. clang uses EWL by default through the configuration file
# beside it (plans/tools/e200_ewl.cfg), which names EWL relative to clang's
# own directory, so the installed tree can be moved. It installs to
# /opt/e200-toolchain and puts nothing else on the system except its
# copyright file, so "dpkg -r powerpc-vle-llvm" removes it completely.
#
# The tools in the bin directory of the package carry the target triple as
# a prefix (powerpc-unknown-eabi-clang, powerpc-unknown-eabi-ld.lld,
# powerpc-unknown-eabi-llvm-objdump, ...), so that directory can be put in
# PATH without hiding the clang, lld and llvm-* tools of the system. They
# are links to the LLVM install tree in lib/llvm of the package, whose bin
# directory has the same tools under their plain names; keep that one out
# of PATH.
#
# The clang, lld and binutils tools are linked statically (DEB_STATIC=ON).
# lldb cannot be linked statically, because liblldb is always a shared
# library. lldb and liblldb.so are therefore linked dynamically, the package
# ships liblldb.so, and it depends on the C library, the C++ standard library
# and libgcc_s of the build host. With DEB_STATIC=OFF only libstdc++ is
# linked statically and the package depends on the C library version of the
# build host.
#
# "make deb-toolchain" installs that host side on Ubuntu 20.04, 22.04, 24.04
# and any later Ubuntu 2x.04 release, and on a derivative of one of those.
# Linux Mint records the Ubuntu base in /etc/upstream-release/lsb-release.
# The packages are a C++ compiler, Ninja, Python 3.8 or newer with its
# headers and shared library (python3-dev), SWIG for the lldb Python
# bindings, Git, and the
# static zlib and zstd the link uses. The CMake in the Ubuntu archives before
# 26.04 is older than 3.31, which LLVM rejects, so when cmake is older than
# that the target adds the Kitware archive for the Ubuntu release and
# installs CMake from there. It needs root, or sudo.

DEB_NAME    ?= powerpc-vle-llvm
DEB_PREFIX  ?= /opt/e200-toolchain
# Default target of the tools and the prefix of their names in
# $(DEB_PREFIX)/bin. clang takes its target from this prefix.
DEB_TRIPLE  ?= powerpc-unknown-eabi
# The LLVM install tree, with the tools under their plain names.
DEB_LLVM_DIR ?= $(DEB_PREFIX)/lib/llvm
DEB_BUILD   ?= build-deb
DEB_STATIC  ?= ON
# Filename carries the Debian Version so artifacts sort by date, commit, dirty.
DEB_OUT     ?= $(DEB_NAME)-$(DEB_VERSION).deb
DEB_MAINTAINER ?= $(shell id -un) <$(shell id -un)@$(shell hostname)>
# Extra arguments for the LLVM configure step, e.g.
#   make deb DEB_CMAKE_ARGS="-DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DLLVM_USE_LINKER=lld"
DEB_CMAKE_ARGS ?=
# Compiler launcher for the LLVM build: ccache when it is on PATH. Set
# DEB_CCACHE= to build without it, or to another launcher such as sccache.
DEB_CCACHE ?= $(shell command -v ccache 2>/dev/null)

ROOT  := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
BUILD := $(abspath $(DEB_BUILD))
STAGE := $(BUILD)/deb-root
NINJA ?= ninja

# LLVM needs CMake 3.31 or newer. Take the first one that is new enough from
# CMAKE, PATH and ~/.local/share/cmake-*.
CMAKE_MIN := 3.31
CMAKE ?= $(shell for c in cmake $(wildcard $(HOME)/.local/share/cmake-*/bin/cmake); do \
	  v=$$($$c --version 2>/dev/null | sed -n '1s/[^0-9]*//p'); \
	  [ -n "$$v" ] || continue; \
	  if [ "$$(printf '%s\n' $(CMAKE_MIN) $$v | sort -V | head -n1)" = $(CMAKE_MIN) ]; then \
	    command -v $$c; break; fi; done)

# What goes in the package: the compiler, the linker, the debugger and the
# binutils. lldb is built with Python scripting, without Lua, curses and
# libedit, and with shared libxml2 so it can read GDB target XML. Its
# run-time libraries are the C library, the C++ standard library, libgcc_s,
# libxml2, the libpython3.X of the build host and liblldb.so, which the
# package ships with the lldb Python module (lldb-python-scripts).
DEB_COMPONENTS := clang clang-resource-headers lld lldb lldb-python-scripts \
	llvm-ar llvm-ranlib llvm-nm llvm-objdump llvm-objcopy llvm-strip \
	llvm-size llvm-readobj llvm-readelf llvm-strings llvm-cxxfilt \
	llvm-symbolizer llvm-addr2line llvm-dwarfdump llvm-mc llc opt
empty :=
space := $(empty) $(empty)

# deb_dep: "PACKAGE (>= VERSION)" for an installed package. The Debian
# revision is dropped, so a package built on a host with updates applied also
# installs on the Ubuntu release as it was first published.
deb_dep = $(1) (>= $(shell dpkg-query -W -f='$${Version}\n' $(1) | head -n1 | sed 's/-[^-]*$$//'))
# deb_owner: the package that owns a file.
deb_owner = $(shell dpkg-query -S "$$(realpath $(1))" | head -n1 | cut -d: -f1)
DEB_LIBC_DEPENDS = libc6 (>= $(shell getconf GNU_LIBC_VERSION | sed 's/.* //'))

ifeq ($(DEB_STATIC),ON)
LINK_ARGS := -DLLVM_BUILD_STATIC=ON -DZLIB_USE_STATIC_LIBS=ON \
	-DLLVM_USE_STATIC_ZSTD=ON
# lldb needs these libraries of the build host. Deferred (=) so that
# dpkg-query runs only in the deb recipe.
DEB_DEPENDS = $(DEB_LIBC_DEPENDS), $(call deb_dep,libstdc++6), $(call deb_dep,libgcc-s1), $(call deb_dep,$(DEB_LIBXML2_PKG)), $(DEB_PYTHON_DEPENDS)
else
LINK_ARGS := -DLLVM_STATIC_LINK_CXX_STDLIB=ON
DEB_DEPENDS = $(DEB_LIBC_DEPENDS), $(call deb_dep,$(DEB_LIBXML2_PKG)), $(DEB_PYTHON_DEPENDS)
endif

# <llvm version>~git<commit date>.<commit>[.dirty]
LLVM_VERSION := $(shell sed -n 's/^ *set(LLVM_VERSION_\(MAJOR\|MINOR\|PATCH\) \([0-9]*\))/\2/p' \
	$(ROOT)/cmake/Modules/LLVMVersion.cmake | paste -sd.)
GIT_STAMP := $(shell git -C $(ROOT) log -1 --date=format:%Y%m%d --format=%cd.%h 2>/dev/null)
GIT_DIRTY := $(shell git -C $(ROOT) diff --quiet HEAD -- llvm clang lld compiler-rt cmake \
	third-party/e200_ewl2 plans/tools/build_e200_runtimes.sh plans/tools/e200_ewl.cfg \
	2>/dev/null || echo .dirty)
DEB_VERSION ?= $(LLVM_VERSION)$(if $(GIT_STAMP),~git$(GIT_STAMP)$(GIT_DIRTY))
# Expanded only by the deb recipe: there is no dpkg on a Windows host.
DEB_ARCH = $(shell dpkg --print-architecture)

# Packages "make deb" configures and links against. CMake is separate: the
# Ubuntu package is too old before 26.04, so there it comes from Kitware.
DEB_HOST_PACKAGES := build-essential ninja-build python3 python3-dev swig git \
	zlib1g-dev libzstd-dev libxml2-dev ccache

# Python that lldb embeds: the system python3 of the build host. As with libxml2,
# LLVM_BUILD_STATIC would make FindPython3 take libpython3.X.a; pass the
# shared library, which the package depends on. Deferred (=) so python3 and
# dpkg-query run only in the deb recipe.
DEB_PYTHON ?= /usr/bin/python3
DEB_PYTHON_EXE = $(shell command -v $(DEB_PYTHON))
DEB_PYTHON_VER = $(shell $(DEB_PYTHON) -c 'import sys; print("%d.%d" % sys.version_info[:2])')
DEB_PYTHON_LIB = $(shell $(DEB_PYTHON) -c 'import sysconfig as s; print(s.get_config_var("LIBDIR") + "/" + s.get_config_var("LDLIBRARY"))')
DEB_PYTHON_INC = $(shell $(DEB_PYTHON) -c 'import sysconfig as s; print(s.get_paths()["include"])')
# The package that owns the real library: libpython3.12t64 on 24.04,
# libpython3.14 on 26.04.
DEB_PYTHON_PKG = $(call deb_owner,$(DEB_PYTHON_LIB))
DEB_PYTHON_DEPENDS = $(call deb_dep,$(DEB_PYTHON_PKG))
# LLVM_BUILD_STATIC removes shared suffixes from find_library, so CMake would
# link libxml2.a into liblldb. LLDB uses the shared library, which is what
# the package depends on. Keep the libxml2.so symlink, not the versioned
# file realpath would print. Deferred (=) so g++ runs only in the deb recipe.
LIBXML2_SHARED = $(shell p=$$(g++ -print-file-name=libxml2.so); echo "$$(dirname "$$(realpath "$$p")")/$$(basename "$$p")")
# The package that owns it: libxml2 up to 24.04, libxml2-16 on 26.04.
DEB_LIBXML2_PKG = $(call deb_owner,$(LIBXML2_SHARED))

.PHONY: deb deb-deps deb-toolchain deb-clean clean
deb:
	@[ -n "$(CMAKE)" ] || { echo "make deb: need CMake >= $(CMAKE_MIN); set CMAKE=/path/to/cmake" >&2; exit 1; }
	@[ -f $(ROOT)/third-party/e200_ewl2/CMakeLists.txt ] || { echo "make deb: third-party/e200_ewl2 is not checked out; run git submodule update --init third-party/e200_ewl2" >&2; exit 1; }
	@[ -f "$(LIBXML2_SHARED)" ] || { echo "make deb: shared libxml2 was not found ($(LIBXML2_SHARED))" >&2; exit 1; }
	@[ -n "$(DEB_LIBXML2_PKG)" ] && [ -n "$(DEB_PYTHON_PKG)" ] || { echo "make deb: no package owns the shared libxml2 or libpython, so Depends cannot name it" >&2; exit 1; }
	@[ -f "$(DEB_PYTHON_LIB)" ] && [ -f "$(DEB_PYTHON_INC)/Python.h" ] || { echo "make deb: Python $(DEB_PYTHON_VER) headers or shared library not found; run make deb-deps" >&2; exit 1; }
	@command -v swig >/dev/null 2>&1 || { echo "make deb: swig was not found; run make deb-deps" >&2; exit 1; }
	$(CMAKE) -G Ninja -S $(ROOT)/llvm -B $(BUILD) \
	  -DCMAKE_BUILD_TYPE=Release \
	  -DCMAKE_INSTALL_PREFIX=$(DEB_LLVM_DIR) \
	  -DLLVM_ENABLE_PROJECTS="clang;lld;lldb" \
	  -DLLVM_TARGETS_TO_BUILD=PowerPC \
	  -DLLVM_DEFAULT_TARGET_TRIPLE=$(DEB_TRIPLE) \
	  -DLLVM_ENABLE_ASSERTIONS=OFF \
	  -DLLVM_INSTALL_TOOLCHAIN_ONLY=OFF \
	  "-DLLVM_DISTRIBUTION_COMPONENTS=$(subst $(space),;,$(strip $(DEB_COMPONENTS)))" \
	  -DLLVM_INCLUDE_TESTS=OFF -DLLVM_INCLUDE_EXAMPLES=OFF \
	  -DLLVM_INCLUDE_BENCHMARKS=OFF -DLLVM_INCLUDE_DOCS=OFF \
	  -DLLVM_ENABLE_BINDINGS=OFF -DLLVM_ENABLE_PLUGINS=OFF \
	  -DCLANG_PLUGIN_SUPPORT=OFF \
	  -DLLDB_ENABLE_PYTHON=ON -DPython3_EXECUTABLE=$(DEB_PYTHON_EXE) \
	  -DPython3_LIBRARY=$(DEB_PYTHON_LIB) -DPython3_INCLUDE_DIR=$(DEB_PYTHON_INC) \
	  -DLLDB_ENABLE_LUA=OFF \
	  -DLLDB_ENABLE_CURSES=OFF -DLLDB_ENABLE_LIBEDIT=OFF \
	  -DLLDB_ENABLE_LIBXML2=ON -DLIBXML2_LIBRARY=$(LIBXML2_SHARED) \
	  -DLLDB_INCLUDE_TESTS=OFF \
	  -DLLVM_ENABLE_LIBXML2=ON -DLLVM_ENABLE_LIBEDIT=OFF \
	  -DLLVM_ENABLE_LIBPFM=OFF \
	  $(if $(DEB_CCACHE),-DCMAKE_C_COMPILER_LAUNCHER=$(DEB_CCACHE) -DCMAKE_CXX_COMPILER_LAUNCHER=$(DEB_CCACHE),-UCMAKE_C_COMPILER_LAUNCHER -UCMAKE_CXX_COMPILER_LAUNCHER) \
	  $(LINK_ARGS) $(DEB_CMAKE_ARGS)
	$(NINJA) -C $(BUILD) distribution
	rm -rf $(STAGE)
	DESTDIR=$(STAGE) $(NINJA) -C $(BUILD) install-distribution-stripped
	# compiler-rt builtins for each e200 multilib variant, and EWL for the
	# VLE variants with hardware floating point, built with the clang that
	# was just built.
	PATH="$(dir $(CMAKE)):$$PATH" $(ROOT)/plans/tools/build_e200_runtimes.sh \
	  $(BUILD) $(BUILD)/e200-rt
	cp -a $(BUILD)/lib/clang-runtimes $(STAGE)$(DEB_LLVM_DIR)/lib/
	# $(DEB_PREFIX)/bin: every executable as <triple>-<tool>, a relative
	# link into the LLVM install tree. Replace that directory on every
	# run so a name left by an earlier staging cannot stop the links.
	# The .cfg file beside the tools is not a tool.
	rm -rf $(STAGE)$(DEB_PREFIX)/bin
	mkdir -p $(STAGE)$(DEB_PREFIX)/bin
	for tool in $(STAGE)$(DEB_LLVM_DIR)/bin/*; do \
	  if [ -L "$$tool" ] || { [ -f "$$tool" ] && [ -x "$$tool" ]; }; then \
	    ln -sfnr "$$tool" "$(STAGE)$(DEB_PREFIX)/bin/$(DEB_TRIPLE)-$${tool##*/}" || exit 1; \
	  fi; \
	done
	# EWL by default: clang reads <normalized triple>.cfg from its own
	# directory for its target, by whatever name it is run.
	# Implements: SRS230
	triple=$$($(BUILD)/bin/clang --target=$(DEB_TRIPLE) -print-target-triple 2>/dev/null) && \
	  [ -n "$$triple" ] && \
	  install -m 644 $(ROOT)/plans/tools/e200_ewl.cfg $(STAGE)$(DEB_LLVM_DIR)/bin/$$triple.cfg
	# The check copies the staged tree; on one file system that is links.
	TMPDIR=$(BUILD) $(ROOT)/plans/tools/check_e200_ewl.sh $(STAGE)$(DEB_PREFIX)
	install -D -m 644 $(ROOT)/LICENSE.TXT \
	  $(STAGE)/usr/share/doc/$(DEB_NAME)/copyright
	{ echo; \
	  echo "The EWL C library in $(DEB_LLVM_DIR)/lib/clang-runtimes (the"; \
	  echo "headers in ewl/include and the libc99.a, libm.a, librt.a,"; \
	  echo "libhosted.a and libuart_e200.a archives) is the Embedded Warrior"; \
	  echo "Library 15.1 of Freescale Semiconductor, now NXP, built from"; \
	  echo "third-party/e200_ewl2. Its copyright notices are those in its"; \
	  echo "source files, which carry no licence text."; \
	} >> $(STAGE)/usr/share/doc/$(DEB_NAME)/copyright
	chmod -R u+rwX,go+rX,go-w $(STAGE)
	mkdir -p $(STAGE)/DEBIAN
	{ echo "Package: $(DEB_NAME)"; \
	  echo "Version: $(DEB_VERSION)"; \
	  echo "Architecture: $(DEB_ARCH)"; \
	  echo "Maintainer: $(DEB_MAINTAINER)"; \
	  echo "Installed-Size: $$(du -sk --exclude=DEBIAN $(STAGE) | cut -f1)"; \
	  $(if $(DEB_DEPENDS),echo "Depends: $(DEB_DEPENDS)";) \
	  echo "Section: devel"; \
	  echo "Priority: optional"; \
	  echo "Homepage: https://llvm.org/"; \
	  echo "Description: LLVM toolchain for PowerPC e200 cores with VLE"; \
	  echo " clang, lld, lldb and the LLVM binutils for bare-metal PowerPC EABI,"; \
	  echo " with the compiler-rt builtins for the NXP e200 cores in Book E"; \
	  echo " and VLE encodings, and the EWL C library for the VLE cores with"; \
	  echo " hardware floating point, which clang uses by default. Installed"; \
	  echo " in $(DEB_PREFIX); the tools are in $(DEB_PREFIX)/bin as"; \
	  echo " $(DEB_TRIPLE)-clang, $(DEB_TRIPLE)-ld.lld,"; \
	  echo " $(DEB_TRIPLE)-llvm-objdump and so on."; \
	} > $(STAGE)/DEBIAN/control
	# xz: read by every dpkg, unlike the zstd default of newer Ubuntu.
	dpkg-deb --root-owner-group -Zxz --build $(STAGE) $(DEB_OUT)
	@echo "wrote $(DEB_OUT) ($(DEB_NAME) $(DEB_VERSION) $(DEB_ARCH))"

deb-deps: deb-toolchain

# Ubuntu 2x.04, or a derivative of one. Kitware publishes CMake per codename.
deb-toolchain:
	@set -eu; \
	. /etc/os-release; \
	ubuntu_version=; \
	ubuntu_codename=; \
	if [ "$${ID:-}" = ubuntu ]; then \
	  ubuntu_version=$${VERSION_ID:-}; \
	  ubuntu_codename=$${VERSION_CODENAME:-$${UBUNTU_CODENAME:-}}; \
	fi; \
	if [ -z "$$ubuntu_version" ] && [ -r /etc/upstream-release/lsb-release ]; then \
	  . /etc/upstream-release/lsb-release; \
	  if [ "$${DISTRIB_ID:-}" = Ubuntu ]; then \
	    ubuntu_version=$${DISTRIB_RELEASE:-}; \
	    ubuntu_codename=$${DISTRIB_CODENAME:-}; \
	  fi; \
	fi; \
	if [ -z "$$ubuntu_version" ] && [ -n "$${UBUNTU_CODENAME:-}" ]; then \
	  case "$${VERSION_ID:-}" in \
	    2*.04) ubuntu_version=$${VERSION_ID:-}; ubuntu_codename=$$UBUNTU_CODENAME ;; \
	  esac; \
	fi; \
	case "$$ubuntu_version" in \
	  2*.04) ;; \
	  *) echo "make deb-toolchain: need Ubuntu 20.04, 22.04, 24.04 or a later 2x.04 release (this is $${PRETTY_NAME:-unknown})" >&2; exit 1 ;; \
	esac; \
	[ -n "$$ubuntu_codename" ] || { echo "make deb-toolchain: could not tell the Ubuntu codename" >&2; exit 1; }; \
	if [ "$$(id -u)" -eq 0 ]; then SUDO=; else \
	  command -v sudo >/dev/null 2>&1 || { echo "make deb-toolchain: need root or sudo" >&2; exit 1; }; \
	  SUDO=sudo; \
	fi; \
	apt() { $$SUDO env DEBIAN_FRONTEND=noninteractive apt-get "$$@"; }; \
	cmake_ok() { \
	  command -v cmake >/dev/null 2>&1 || return 1; \
	  v=$$(cmake --version 2>/dev/null | sed -n '1s/[^0-9]*//p'); \
	  [ -n "$$v" ] || return 1; \
	  [ "$$(printf '%s\n' $(CMAKE_MIN) "$$v" | sort -V | head -n1)" = $(CMAKE_MIN) ]; \
	}; \
	apt update; \
	apt install -y ca-certificates gpg wget $(DEB_HOST_PACKAGES); \
	if ! cmake_ok; then \
	  case "$$ubuntu_codename" in \
	    focal|jammy|noble|resolute) ;; \
	    *) echo "make deb-toolchain: Ubuntu $$ubuntu_version ($$ubuntu_codename) has no Kitware CMake archive; install CMake >= $(CMAKE_MIN) and re-run" >&2; exit 1 ;; \
	  esac; \
	  key=/usr/share/keyrings/kitware-archive-keyring.gpg; \
	  if [ ! -f /usr/share/doc/kitware-archive-keyring/copyright ]; then \
	    tmp=$$(mktemp); \
	    trap 'rm -f "$$tmp" "$$tmp.gpg"' EXIT; \
	    wget -nv -O "$$tmp" https://apt.kitware.com/keys/kitware-archive-latest.asc; \
	    gpg --batch --yes --dearmor -o "$$tmp.gpg" "$$tmp"; \
	    $$SUDO tee "$$key" < "$$tmp.gpg" >/dev/null; \
	    rm -f "$$tmp" "$$tmp.gpg"; \
	    trap - EXIT; \
	  fi; \
	  line="deb [signed-by=$$key] https://apt.kitware.com/ubuntu/ $$ubuntu_codename main"; \
	  list=/etc/apt/sources.list.d/kitware.list; \
	  if ! grep -qxF "$$line" "$$list" 2>/dev/null; then \
	    echo "$$line" | $$SUDO tee "$$list" >/dev/null; \
	  fi; \
	  apt update; \
	  if [ ! -f /usr/share/doc/kitware-archive-keyring/copyright ]; then \
	    $$SUDO rm -f "$$key"; \
	    apt install -y kitware-archive-keyring; \
	  fi; \
	  apt install -y cmake; \
	fi; \
	cmake_ok || { \
	  echo "make deb-toolchain: cmake on PATH is older than $(CMAKE_MIN) or is not installed" >&2; \
	  exit 1; }; \
	command -v ninja >/dev/null 2>&1 || { echo "make deb-toolchain: ninja was not installed" >&2; exit 1; }; \
	command -v g++ >/dev/null 2>&1 || { echo "make deb-toolchain: g++ was not installed" >&2; exit 1; }; \
	gv=$$(g++ -dumpversion); \
	[ "$$(printf '%s\n' 7.4 "$$gv" | sort -V | head -n1)" = 7.4 ] || { \
	  echo "make deb-toolchain: g++ $$gv is older than 7.4" >&2; exit 1; }; \
	python3 -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 8) else 1)' || { \
	  echo "make deb-toolchain: python3 must be 3.8 or newer" >&2; exit 1; }; \
	[ -f "$$(python3 -c 'import sysconfig; print(sysconfig.get_paths()["include"])')/Python.h" ] || { \
	  echo "make deb-toolchain: Python.h was not installed (python3-dev)" >&2; exit 1; }; \
	command -v swig >/dev/null 2>&1 || { echo "make deb-toolchain: swig was not installed" >&2; exit 1; }; \
	command -v git >/dev/null 2>&1 || { echo "make deb-toolchain: git was not installed" >&2; exit 1; }; \
	command -v dpkg-deb >/dev/null 2>&1 || { echo "make deb-toolchain: dpkg-deb was not found" >&2; exit 1; }; \
	for lib in libz.a libzstd.a libstdc++.a libc.a libgcc.a; do \
	  p=$$(g++ -print-file-name=$$lib); \
	  [ -f "$$p" ] || { echo "make deb-toolchain: $$lib was not found" >&2; exit 1; }; \
	done; \
	echo "make deb-toolchain: cmake $$(cmake --version | sed -n '1s/^cmake version //p'), ninja $$(ninja --version), g++ $$gv (Ubuntu $$ubuntu_version)"

deb-clean:
	rm -rf $(STAGE) $(DEB_OUT)
	rm -f $(ROOT)/$(DEB_NAME).deb $(ROOT)/$(DEB_NAME)-*.deb

# The build tree holds the Ninja build, the staged package and the e200
# runtimes. Refuse a DEB_BUILD that is the source tree or the root.
clean: deb-clean win-clean windows-toolchain-clean
	@case "$(BUILD)" in \
	  ""|"/"|"$(ROOT)") echo "make clean: refusing to remove '$(BUILD)'" >&2; exit 1;; \
	esac
	rm -rf "$(BUILD)"

# Windows package
#
# "make win" builds the toolchain natively, without a container, and packs it
# into one self-extracting .exe, default folder C:\e200-toolchain. /S unpacks
# without a window and /D=<folder>, last and unquoted, chooses the folder. It
# holds what the .deb holds, with the tools under their plain names in bin,
# and it changes nothing outside its folder.
#
# It needs Visual Studio with the C++ tools, CMake, Ninja, NSIS and Git for
# Windows. "make win-deps" fetches the rest, an x64 Python and SWIG, into
# $(WIN_DEPS) and installs nothing. Run make from any shell; it needs a POSIX
# sh on PATH, such as the one of Git for Windows or w64devkit.

WIN_BUILD   ?= build-win
WIN_DEPS    ?= build-win-deps
WIN_EXE     ?= $(WIN_OUT)/$(DEB_NAME)-$(DEB_VERSION)-windows-x64.exe
WIN_PYTHON  ?= $(WIN_DEPS)/python/tools/python.exe
WIN_SWIG    ?= $(WIN_DEPS)/swig/swig/data/bin/swig.exe
# makensis.exe and the bash.exe of Git for Windows, when they are not found.
WIN_NSIS    ?=
WIN_BASH    ?=
POWERSHELL  ?= powershell -NoProfile -ExecutionPolicy Bypass

.PHONY: win win-deps win-clean
win:
	$(POWERSHELL) -File plans/tools/build_win.ps1 -BuildDir "$(WIN_BUILD)" \
	  -Output "$(WIN_EXE)" -Version "$(DEB_VERSION)" -Triple $(DEB_TRIPLE) \
	  -Python "$(WIN_PYTHON)" -Swig "$(WIN_SWIG)" \
	  $(if $(WIN_NSIS),-MakeNsis "$(WIN_NSIS)") $(if $(WIN_BASH),-Bash "$(WIN_BASH)")

win-deps:
	$(POWERSHELL) -File plans/tools/win_deps.ps1 -DepsDir "$(WIN_DEPS)"

win-clean:
	rm -rf $(WIN_BUILD)/win-root $(WIN_BUILD)/win-smoke
	rm -f $(WIN_OUT)/$(DEB_NAME)-*-windows-x64.exe

# Windows installer
#
# "make windows-toolchain" builds the image in utils/e200-windows and runs it
# on this checkout. It writes
#   $(WIN_OUT)/e200-toolchain-<version>-win64-setup.exe  self-extracting
#                                 installer, default folder C:\e200-toolchain
#   $(WIN_OUT)/e200-toolchain-<version>-win64.zip        the same tree
# It needs a Windows host with Docker in Windows containers mode and a make
# with a POSIX shell (Git Bash, MSYS2). See utils/e200-windows/README.md.

# Where the installer and the zip go.
WIN_OUT     ?= dist
WIN_IMAGE   ?= e200-toolchain-win
# Docker volume that keeps the build tree between runs.
WIN_VOLUME  ?= e200-build
# Limits of the container. With Hyper-V isolation the defaults (1 GB, two
# processors) are too small to link clang.
WIN_MEMORY  ?= 16g
WIN_CPUS    ?= $(or $(NUMBER_OF_PROCESSORS),$(shell nproc 2>/dev/null),4)
# <llvm version>-git<commit date>.<commit>[.dirty]
WIN_VERSION ?= $(LLVM_VERSION)$(if $(GIT_STAMP),-git$(GIT_STAMP)$(GIT_DIRTY))
# Extra arguments for docker build, e.g.
#   WIN_BUILD_ARGS="--build-arg BASE_IMAGE=mcr.microsoft.com/windows/servercore:ltsc2025"
WIN_BUILD_ARGS ?=
DOCKER      ?= docker

WIN_BASE  = $(WIN_OUT)/e200-toolchain-$(WIN_VERSION)-win64
# docker wants C:/... paths for the mounts, not the /c/... of an MSYS shell.
win_path  = $(shell cygpath -m '$(1)' 2>/dev/null || echo '$(1)')

.PHONY: windows-toolchain windows-toolchain-clean
# MSYS must not rewrite the C:\... container paths.
windows-toolchain: export MSYS_NO_PATHCONV = 1
windows-toolchain: export MSYS2_ARG_CONV_EXCL = *
windows-toolchain:
	@os=$$($(DOCKER) info --format '{{.OSType}}') || exit 1; \
	[ "$$os" = windows ] || { \
	  echo "make windows-toolchain: docker runs $$os containers; this needs a Windows host with Docker in Windows containers mode" >&2; \
	  exit 1; }
	$(DOCKER) build -t $(WIN_IMAGE) $(WIN_BUILD_ARGS) '$(call win_path,$(ROOT)/utils/e200-windows)'
	mkdir -p $(WIN_OUT)
	$(DOCKER) run --rm --memory $(WIN_MEMORY) --cpus $(WIN_CPUS) \
	  -v '$(call win_path,$(ROOT)):C:\src' \
	  -v '$(WIN_VOLUME):C:\build' \
	  -v '$(call win_path,$(abspath $(WIN_OUT))):C:\out' \
	  -e E200_VERSION=$(WIN_VERSION) \
	  $(WIN_IMAGE)
	@test -f $(WIN_BASE)-setup.exe || { \
	  echo "make windows-toolchain: $(WIN_BASE)-setup.exe was not written" >&2; exit 1; }
	@echo "wrote $(WIN_BASE)-setup.exe and $(WIN_BASE).zip"

windows-toolchain-clean:
	rm -f $(WIN_OUT)/e200-toolchain-*-win64-setup.exe \
	  $(WIN_OUT)/e200-toolchain-*-win64.zip
