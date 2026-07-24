param(
  [string]$InstallDir = "$env:ProgramFiles\ImportNatModelsNext",
  [switch]$KeepConfig
)

$ErrorActionPreference = "Stop"

$DesktopShortcut = Join-Path ([Environment]::GetFolderPath("Desktop")) "Import Nat Models Next.lnk"
$ProgramsDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Import Nat Models Next"

if (Test-Path -LiteralPath $DesktopShortcut) {
  Remove-Item -LiteralPath $DesktopShortcut -Force
}

if (Test-Path -LiteralPath $ProgramsDir) {
  Remove-Item -LiteralPath $ProgramsDir -Recurse -Force
}

if (Test-Path -LiteralPath $InstallDir) {
  if ($KeepConfig) {
    Remove-Item -LiteralPath (Join-Path $InstallDir "ImportNatModelsNext.exe") -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath (Join-Path $InstallDir "libxl.dll") -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath (Join-Path $InstallDir "README.md") -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath (Join-Path $InstallDir "Uninstall-ImportNatModelsNext.ps1") -Force -ErrorAction SilentlyContinue
  } else {
    Remove-Item -LiteralPath $InstallDir -Recurse -Force
  }
}

Write-Host "Disinstallazione completata." -ForegroundColor Green
