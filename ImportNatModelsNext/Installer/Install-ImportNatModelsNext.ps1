param(
  [string]$InstallDir = "$env:ProgramFiles\ImportNatModelsNext",
  [switch]$ForceConfig
)

$ErrorActionPreference = "Stop"

function Write-Step($Message) {
  Write-Host "==> $Message" -ForegroundColor Cyan
}

$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RequiredFiles = @(
  "ImportNatModelsNext.exe",
  "libxl.dll",
  "Database.ini",
  "MaterialeMapping.ini",
  "README.md"
)

Write-Step "Verifica file installazione"
foreach ($File in $RequiredFiles) {
  $Path = Join-Path $SourceDir $File
  if (-not (Test-Path -LiteralPath $Path)) {
    throw "File mancante nel pacchetto: $File"
  }
}

Write-Step "Creazione cartella applicazione: $InstallDir"
New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null

Write-Step "Copia applicazione"
Copy-Item -LiteralPath (Join-Path $SourceDir "ImportNatModelsNext.exe") -Destination $InstallDir -Force
Copy-Item -LiteralPath (Join-Path $SourceDir "libxl.dll") -Destination $InstallDir -Force
Copy-Item -LiteralPath (Join-Path $SourceDir "README.md") -Destination $InstallDir -Force

foreach ($ConfigFile in @("Database.ini", "MaterialeMapping.ini")) {
  $Destination = Join-Path $InstallDir $ConfigFile
  if ($ForceConfig -or -not (Test-Path -LiteralPath $Destination)) {
    Copy-Item -LiteralPath (Join-Path $SourceDir $ConfigFile) -Destination $Destination -Force
  } else {
    Write-Host "Mantengo configurazione esistente: $Destination" -ForegroundColor Yellow
  }
}

Write-Step "Creazione collegamenti"
$Shell = New-Object -ComObject WScript.Shell
$DesktopShortcut = Join-Path ([Environment]::GetFolderPath("Desktop")) "Import Nat Models Next.lnk"
$Shortcut = $Shell.CreateShortcut($DesktopShortcut)
$Shortcut.TargetPath = Join-Path $InstallDir "ImportNatModelsNext.exe"
$Shortcut.WorkingDirectory = $InstallDir
$Shortcut.Save()

$ProgramsDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Import Nat Models Next"
New-Item -ItemType Directory -Path $ProgramsDir -Force | Out-Null
$StartShortcut = Join-Path $ProgramsDir "Import Nat Models Next.lnk"
$Shortcut = $Shell.CreateShortcut($StartShortcut)
$Shortcut.TargetPath = Join-Path $InstallDir "ImportNatModelsNext.exe"
$Shortcut.WorkingDirectory = $InstallDir
$Shortcut.Save()

$UninstallScript = Join-Path $InstallDir "Uninstall-ImportNatModelsNext.ps1"
Copy-Item -LiteralPath (Join-Path $SourceDir "Uninstall-ImportNatModelsNext.ps1") -Destination $UninstallScript -Force

Write-Step "Controllo prerequisiti"
$AlphaCamPath = "C:\Program Files\Hexagon\ALPHACAM 2025\Acam.exe"
if (Test-Path -LiteralPath $AlphaCamPath) {
  Write-Host "ALPHACAM trovato: $AlphaCamPath" -ForegroundColor Green
} else {
  Write-Host "ALPHACAM non trovato nel percorso standard. Verifica installazione e licenza." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Installazione completata." -ForegroundColor Green
Write-Host "Cartella: $InstallDir"
Write-Host "Collegamento desktop: $DesktopShortcut"
Write-Host ""
Write-Host "Nota: ALPHACAM e licenza non sono inclusi nel pacchetto."
