# Build the e200 toolchain as native x64 Windows executables and pack it into
# one self-extracting .exe. "make win" runs this; the options follow
# .github/workflows/e200-windows.yml, which publishes the same tree as a zip.
#
# Needs Visual Studio with the C++ tools, CMake, Ninja, NSIS and Git for
# Windows (its bash runs build_e200_runtimes.sh), and the Python and SWIG that
# win_deps.ps1 fetches. ccache is used when it is on PATH.
param(
  [Parameter(Mandatory)][string]$BuildDir,
  [Parameter(Mandatory)][string]$Output,    # the .exe to write
  [Parameter(Mandatory)][string]$Version,
  [Parameter(Mandatory)][string]$Python,    # x64 python.exe
  [Parameter(Mandatory)][string]$Swig,      # swig.exe
  [string]$Triple = 'powerpc-unknown-eabi',
  [string]$MakeNsis,
  [string]$Bash
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path

# Run a program and stop the build if it fails.
function Invoke-Tool {
  $exe, $rest = $args
  & $exe @rest
  if ($LASTEXITCODE -ne 0) { throw "$exe failed with exit code $LASTEXITCODE" }
}

# The full path of a program: the given one, else from PATH, else a usual place.
function Find-Tool($Name, $Given, $Fallback) {
  foreach ($c in $Given, $Name, $Fallback) {
    if ($c) {
      $cmd = Get-Command $c -CommandType Application -ErrorAction SilentlyContinue
      if ($cmd) { return @($cmd)[0].Source }
    }
    if ($Given) { break }
  }
  throw "make win: $Name was not found"
}

# --- Check everything up front, before a build that takes an hour or more.
$cmake = Find-Tool cmake
$ninja = Find-Tool ninja
$nsis = Find-Tool makensis $MakeNsis "${env:ProgramFiles(x86)}\NSIS\makensis.exe"
$git = Find-Tool git
if (-not $Bash) {
  # Not the bash on PATH: that can be WSL's or busybox, which cannot run the
  # runtimes script. Git for Windows has its own beside git.
  $dir = Split-Path (& $git --exec-path)
  while ($dir -and -not (Test-Path "$dir\bin\bash.exe")) { $dir = Split-Path $dir }
  if (-not $dir) { throw 'make win: Git for Windows bash was not found; set WIN_BASH' }
  $Bash = "$dir\bin\bash.exe"
}
$Bash = Find-Tool bash $Bash
foreach ($f in $Python, $Swig) {
  if (-not (Test-Path $f)) { throw "make win: $f was not found; run make win-deps" }
}
$Python = (Resolve-Path $Python).Path
$Swig = (Resolve-Path $Swig).Path
$pyHome = Split-Path $Python
if ((& $Python -c 'import struct; print(struct.calcsize(''P''))') -ne '8') {
  throw "make win: $Python is not a 64-bit Python"
}
if (-not (Test-Path "$pyHome\libs\python3*.lib")) {
  throw "make win: $pyHome has no libs\python3*.lib to link lldb with"
}
if (-not (Test-Path "$root\third-party\e200_ewl2\CMakeLists.txt")) {
  throw 'make win: run git submodule update --init third-party/e200_ewl2'
}
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$vs = if (Test-Path $vswhere) {
  & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
}
if (-not $vs) { throw 'make win: Visual Studio with the C++ x64 tools was not found' }
cmd /c "`"$vs\VC\Auxiliary\Build\vcvars64.bat`" >nul && set" | ForEach-Object {
  if ($_ -match '^([^=]+)=(.*)$') { Set-Item "env:$($Matches[1])" $Matches[2] }
}

# The SWIG of the Python package does not find its own library.
$swigLib = Get-ChildItem (Split-Path (Split-Path $Swig)) -Recurse -Filter swig.swg |
  Select-Object -First 1
if ($swigLib) { $env:SWIG_LIB = $swigLib.DirectoryName }

$BuildDir = (New-Item -ItemType Directory -Force $BuildDir).FullName
$stage = Join-Path $BuildDir 'win-root'
$Output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output)

# --- clang, lld, lldb and the binutils. The MSVC run-time library is linked
# statically, and there is no libxml2, zlib or zstd, so the only DLLs beside
# the tools are liblldb and the Python it embeds. LLDB_PYTHON_HOME is relative
# to liblldb.dll.
$components = 'clang', 'clang-resource-headers', 'lld', 'lldb', 'liblldb',
  'lldb-python-scripts', 'llvm-ar', 'llvm-ranlib', 'llvm-nm', 'llvm-objdump',
  'llvm-objcopy', 'llvm-strip', 'llvm-size', 'llvm-readobj', 'llvm-readelf',
  'llvm-strings', 'llvm-cxxfilt', 'llvm-symbolizer', 'llvm-addr2line',
  'llvm-dwarfdump', 'llvm-mc', 'llc', 'opt'
$launcher = if (Get-Command ccache -ErrorAction SilentlyContinue) {
  '-DCMAKE_C_COMPILER_LAUNCHER=ccache', '-DCMAKE_CXX_COMPILER_LAUNCHER=ccache'
} else {
  '-UCMAKE_C_COMPILER_LAUNCHER', '-UCMAKE_CXX_COMPILER_LAUNCHER'
}
# MSVC 14.52 miscompiles "x = c ? a : b" on small structs at /O2: it reads the
# stack copies of a and b but drops the stores that fill them. The clang it
# builds crashes in PPCDAGToDAGISel::foldBoolExts. Turning off this one copy
# propagation step avoids it. The switch is undocumented and a compiler that
# does not know it stops with an error, so ask the compiler first.
$release = '/O2 /Ob2 /DNDEBUG'
$workaround = '-d2mbcopyprop-multiuse-'
$probe = "$BuildDir\win-probe"
Set-Content -Encoding ascii "$probe.cpp" 'int main() { return 0; }'
cmd /c "cl /nologo /c /O2 $workaround `"$probe.cpp`" `"/Fo$probe.obj`" >nul 2>nul"
if ($LASTEXITCODE -eq 0) { $release += " $workaround" }
Write-Host "Release flags: $release"

$options = @(
  '-DCMAKE_BUILD_TYPE=Release'
  "-DCMAKE_C_FLAGS_RELEASE=$release", "-DCMAKE_CXX_FLAGS_RELEASE=$release"
  '-DCMAKE_C_COMPILER=cl', '-DCMAKE_CXX_COMPILER=cl'
  '-DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreaded'
  '-DCMAKE_MSVC_DEBUG_INFORMATION_FORMAT=Embedded'
  "-DCMAKE_INSTALL_PREFIX=$stage"
  '-DLLVM_ENABLE_PROJECTS=clang;lld;lldb'
  '-DLLVM_TARGETS_TO_BUILD=PowerPC'
  "-DLLVM_DEFAULT_TARGET_TRIPLE=$Triple"
  '-DLLVM_ENABLE_ASSERTIONS=OFF'
  "-DLLVM_DISTRIBUTION_COMPONENTS=$($components -join ';')"
  '-DLLVM_INCLUDE_TESTS=OFF', '-DLLVM_INCLUDE_EXAMPLES=OFF'
  '-DLLVM_INCLUDE_BENCHMARKS=OFF', '-DLLVM_INCLUDE_DOCS=OFF'
  '-DLLVM_ENABLE_BINDINGS=OFF', '-DLLVM_ENABLE_PLUGINS=OFF'
  '-DCLANG_PLUGIN_SUPPORT=OFF'
  '-DLLDB_ENABLE_PYTHON=ON', "-DPython3_EXECUTABLE=$Python"
  "-DSWIG_EXECUTABLE=$Swig"
  '-DLLDB_EMBED_PYTHON_HOME=ON', '-DLLDB_PYTHON_HOME=../python'
  '-DLLDB_ENABLE_LUA=OFF', '-DLLDB_ENABLE_CURSES=OFF'
  '-DLLDB_ENABLE_LIBEDIT=OFF', '-DLLDB_ENABLE_LIBXML2=OFF'
  '-DLLDB_INCLUDE_TESTS=OFF'
  '-DLLVM_ENABLE_LIBXML2=OFF', '-DLLVM_ENABLE_ZLIB=OFF'
  '-DLLVM_ENABLE_ZSTD=OFF', '-DLLVM_ENABLE_LIBEDIT=OFF'
  # The DIA reader of PDB files needs ATL, an optional part of Visual Studio,
  # and msdia140.dll at run time. The e200 tools use DWARF.
  '-DLLVM_ENABLE_DIA_SDK=OFF'
)
Invoke-Tool $cmake -G Ninja -S "$root\llvm" -B $BuildDir @launcher @options
Invoke-Tool $ninja -C $BuildDir distribution

# --- The runtimes: compiler-rt builtins and EWL, built with that clang.
$posixBuild = $BuildDir -replace '\\', '/'
Invoke-Tool $Bash "$root/plans/tools/build_e200_runtimes.sh".Replace('\', '/') $posixBuild "$posixBuild/e200-rt"

# --- Stage.
if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
Invoke-Tool $ninja -C $BuildDir install-distribution-stripped
Copy-Item -Recurse "$BuildDir\lib\clang-runtimes" "$stage\lib\"
# clang reads <normalized triple>.cfg beside itself: EWL by default.
$normalized = Invoke-Tool "$stage\bin\clang.exe" "--target=$Triple" -print-target-triple
Copy-Item "$root\plans\tools\e200_ewl.cfg" "$stage\bin\$normalized.cfg"
Copy-Item "$root\LICENSE.TXT" $stage
Set-Content -Encoding ascii "$stage\EWL-NOTICE.txt" @'
The EWL C library in lib/clang-runtimes is the Embedded Warrior
Library 15.1 of Freescale Semiconductor, now NXP, built from
third-party/e200_ewl2. Its copyright notices are those in its
source files, which carry no licence text.
'@

# The interpreter lldb links goes beside the tools; its standard library and
# extension modules are the Python home.
Copy-Item "$pyHome\python3*.dll", "$pyHome\vcruntime140*.dll" "$stage\bin\"
New-Item -ItemType Directory "$stage\python" | Out-Null
Copy-Item -Recurse "$pyHome\DLLs", "$pyHome\Lib" "$stage\python\"
Copy-Item "$pyHome\LICENSE.txt" "$stage\python\"
foreach ($d in 'site-packages', 'test', 'idlelib', 'tkinter', 'turtledemo', 'ensurepip') {
  if (Test-Path "$stage\python\Lib\$d") { Remove-Item -Recurse -Force "$stage\python\Lib\$d" }
}
Get-ChildItem "$stage\python" -Recurse -Directory -Filter __pycache__ |
  Remove-Item -Recurse -Force

# --- Smoke test: compile and link against EWL, and run Python in lldb, with
# only the staged tree and Windows on PATH.
$test = (New-Item -ItemType Directory -Force "$BuildDir\win-smoke").FullName
Set-Content -Encoding ascii "$test\smoke.c" @'
#include <stdio.h>
int main(void) { printf("hi\n"); return 0; }
'@
$path = $env:PATH
try {
  $env:PATH = "$env:SystemRoot\System32;$env:SystemRoot"
  Remove-Item env:PYTHONHOME, env:PYTHONPATH -ErrorAction SilentlyContinue
  Invoke-Tool "$stage\bin\clang.exe" -mcpu=e200z4251n3 "$test\smoke.c" -nostartfiles '-Wl,-e,main' -lhosted -o "$test\smoke.elf"
  $out = Invoke-Tool "$stage\bin\lldb.exe" -b -o 'script import sys; print(\"prefix=\" + sys.prefix)'
  if (-not ($out -match '^prefix=.*python')) { throw "make win: lldb does not run its Python: $out" }
} finally { $env:PATH = $path }

# --- Pack.
New-Item -ItemType Directory -Force (Split-Path $Output) | Out-Null
Invoke-Tool $nsis /V2 "/DSTAGE=$stage" "/DOUTFILE=$Output" "/DVERSION=$Version" "$root\plans\tools\e200_win.nsi"
Write-Host "wrote $Output"
