# Fetch the x64 Python and the SWIG that "make win" needs to build lldb, and
# unpack them into DepsDir. Nothing is installed on the system. The versions
# and their checksums are pinned here; a file that does not match is refused.
#
# Usage: win_deps.ps1 -DepsDir <dir>
#   <dir>\python\tools\python.exe        python.org CPython, from nuget.org
#   <dir>\swig\swig\data\bin\swig.exe    SWIG, from pypi.org
param([Parameter(Mandatory)][string]$DepsDir)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression.FileSystem

$packages = @(
  @{ Name = 'python'; Algorithm = 'SHA512'; Probe = 'tools\python.exe'
     Url = 'https://api.nuget.org/v3-flatcontainer/python/3.12.10/python.3.12.10.nupkg'
     Hash = 'BBDA4DCF688A94211B62D50968A91B38F305D0B8D1ECD90269F74A86F8A0A4FCEBB7CA162A0753A47691EB3DF0C964009BD3D8194C6FD19AFAE8D5FD01E1CC0F' },
  @{ Name = 'swig'; Algorithm = 'SHA256'; Probe = 'swig\data\bin\swig.exe'
     Url = 'https://files.pythonhosted.org/packages/f4/cb/271a977ec2e190c8391478fcd05af7dfc912fde330339dd8514e4104490b/swig-4.5.1-py3-none-win_amd64.whl'
     Hash = '0E9218AACD2F221BC6C29282CF9E0546EC68B6AAB826239F3D383FF975565914' }
)

$DepsDir = (New-Item -ItemType Directory -Force $DepsDir).FullName
foreach ($p in $packages) {
  $dir = Join-Path $DepsDir $p.Name
  # The checksum names the directory's contents, so a version change here
  # replaces what an earlier run unpacked.
  $stamp = Join-Path $DepsDir "$($p.Name).stamp"
  if ((Test-Path (Join-Path $dir $p.Probe)) -and (Test-Path $stamp) -and
      ((Get-Content $stamp) -eq $p.Hash)) {
    Write-Host "$($p.Name): already in $dir"
    continue
  }
  $file = Join-Path $DepsDir "$($p.Name).zip"
  Write-Host "$($p.Name): $($p.Url)"
  Invoke-WebRequest -UseBasicParsing -Uri $p.Url -OutFile $file
  $hash = (Get-FileHash -Algorithm $p.Algorithm $file).Hash
  if ($hash -ne $p.Hash) {
    Remove-Item $file
    throw "$($p.Url): $($p.Algorithm) is $hash, expected $($p.Hash)"
  }
  if (Test-Path $dir) { Remove-Item -Recurse -Force $dir }
  [IO.Compression.ZipFile]::ExtractToDirectory($file, $dir)
  Remove-Item $file
  if (-not (Test-Path (Join-Path $dir $p.Probe))) { throw "$dir has no $($p.Probe)" }
  Set-Content -Encoding ascii $stamp $p.Hash
}
