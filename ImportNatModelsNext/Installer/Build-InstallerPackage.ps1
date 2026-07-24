$ErrorActionPreference = "Stop"

$ProjectDir = Split-Path -Parent $PSScriptRoot
$PackageDir = Join-Path $ProjectDir "dist\ImportNatModelsNext"

if (Test-Path -LiteralPath $PackageDir) {
  Remove-Item -LiteralPath $PackageDir -Recurse -Force
}

New-Item -ItemType Directory -Path $PackageDir -Force | Out-Null

$Files = @(
  "ImportNatModelsNext.exe",
  "libxl.dll",
  "ImportNatModelsNext.ini",
  "Database.ini",
  "MaterialeMapping.ini",
  "README.md",
  "latest.example.json"
)

foreach ($File in $Files) {
  Copy-Item -LiteralPath (Join-Path $ProjectDir $File) -Destination $PackageDir -Force
}

Copy-Item -LiteralPath (Join-Path $PSScriptRoot "Install-ImportNatModelsNext.ps1") -Destination $PackageDir -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot "Uninstall-ImportNatModelsNext.ps1") -Destination $PackageDir -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot "Prerequisiti.txt") -Destination $PackageDir -Force

$ZipPath = Join-Path $ProjectDir "dist\ImportNatModelsNext.zip"
if (Test-Path -LiteralPath $ZipPath) {
  Remove-Item -LiteralPath $ZipPath -Force
}

Compress-Archive -LiteralPath $PackageDir -DestinationPath $ZipPath -Force

Write-Host "Pacchetto creato:" -ForegroundColor Green
Write-Host $PackageDir
Write-Host $ZipPath
