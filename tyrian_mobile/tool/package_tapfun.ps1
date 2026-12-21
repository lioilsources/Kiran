# Packs the TapFun build: Kirian-tapfun-<version>.zip holding one folder,
# Kirian\Kirian.exe and what it needs. See docs/TAPFUN.md.
#
#   flutter build windows --release --dart-define=TAPFUN=true
#   pwsh tool/package_tapfun.ps1 -Version 3.10.7
#
# The folder and exe names never change between builds (TapFun's form keeps
# the path); only the ZIP carries the version.
param(
    [Parameter(Mandatory = $true)][string]$Version,
    [string]$Source = "build\windows\x64\runner\Release",
    [string]$OutDir = "build\tapfun"
)
$ErrorActionPreference = 'Stop'

$stage = Join-Path $OutDir 'Kirian'
if (Test-Path $OutDir) { Remove-Item $OutDir -Recurse -Force }
New-Item -ItemType Directory -Path $stage | Out-Null
Copy-Item -Path (Join-Path $Source '*') -Destination $stage -Recurse

# Flutter names the binary after CMake's BINARY_NAME (kirian.exe).
$exe = Get-ChildItem $stage -Filter '*.exe' | Select-Object -First 1
if (-not $exe) { throw "no .exe in $Source" }
if ($exe.Name -cne 'Kirian.exe') {
    Rename-Item $exe.FullName 'tmp-kirian.exe'
    Rename-Item (Join-Path $stage 'tmp-kirian.exe') 'Kirian.exe'
}

# The skin fonts must be inside: this build may not download them.
foreach ($font in 'PressStart2P-Regular.ttf', 'VT323-Regular.ttf', 'ShareTechMono-Regular.ttf') {
    $f = Join-Path $stage "data\flutter_assets\assets\google_fonts\$font"
    if (-not (Test-Path $f)) { throw "font not bundled: $font" }
}

# The VC++ runtime beside the exe, so a clean Windows needs no redistributable
# (app-local deployment, allowed by the Visual C++ redistributable licence).
foreach ($dll in 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll') {
    $from = Join-Path $env:WINDIR "System32\$dll"
    if (-not (Test-Path $from)) { throw "missing $from" }
    Copy-Item $from $stage -Force
}

# Nothing that is not the game: debug symbols, link leftovers, Steam files,
# secrets.
$banned = '*.pdb', '*.lib', '*.exp', '*.ilk', 'steam_api*.dll', 'steam_appid.txt', '.env*', '*.p12', '*.jks'
foreach ($pattern in $banned) {
    Get-ChildItem $stage -Recurse -Force -Filter $pattern | Remove-Item -Force
}
$left = Get-ChildItem $stage -Recurse -Force | Where-Object {
    $n = $_.Name; ($banned | Where-Object { $n -like $_ }).Count -gt 0
}
if ($left) { throw "banned files left: $($left.FullName -join ', ')" }

$zip = Join-Path $OutDir "Kirian-tapfun-$Version.zip"
Compress-Archive -Path $stage -DestinationPath $zip
$size = [math]::Round((Get-Item $zip).Length / 1MB, 1)
Write-Host "$zip  $size MB"
Write-Host "exe: Kirian\Kirian.exe"
