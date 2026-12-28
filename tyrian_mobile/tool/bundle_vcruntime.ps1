# Puts the Visual C++ runtime beside the .exe, so the game does not depend on
# the one installed on the player's PC: a missing one keeps it from starting,
# and one older than the toolset that built us can crash it without a word.
# App-local deployment is allowed by the Visual C++ redistributable licence.
#
#   flutter build windows --release
#   pwsh tool/bundle_vcruntime.ps1
#
# The DLLs come from Visual Studio's own redist folder, not from System32,
# which on a build machine can be older than the compiler.
param([string]$Dir = "build\windows\x64\runner\Release")
$ErrorActionPreference = 'Stop'

$exe = Get-ChildItem $Dir -Filter '*.exe' | Select-Object -First 1
if (-not $exe) { throw "no .exe in $Dir" }

# The linker version in the PE header is the toolset's: 14.52 and so on.
$b = [IO.File]::ReadAllBytes($exe.FullName)
$pe = [BitConverter]::ToInt32($b, 0x3C)
$need = [version]"$($b[$pe + 26]).$($b[$pe + 27])"

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$roots = & $vswhere -all -prerelease -products * -property installationPath
$crt = $roots |
    ForEach-Object { Get-ChildItem (Join-Path $_ 'VC\Redist\MSVC\*\x64\Microsoft.VC*.CRT\msvcp140.dll') -ErrorAction SilentlyContinue } |
    Sort-Object { [version]$_.VersionInfo.FileVersionRaw } | Select-Object -Last 1
if (-not $crt) { throw 'no x64 CRT in any Visual Studio redist folder' }

$have = [version]$crt.VersionInfo.FileVersionRaw
if ([version]"$($have.Major).$($have.Minor)" -lt $need) {
    throw "the runtime $have is older than the toolset $need"
}

# All of them: which ones the plugins need changes with the toolset.
Copy-Item (Join-Path $crt.DirectoryName '*.dll') $Dir -Force
foreach ($dll in 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll') {
    if (-not (Test-Path (Join-Path $Dir $dll))) { throw "missing $dll" }
}
Write-Host "Visual C++ runtime $have beside $($exe.Name), built with $need"
