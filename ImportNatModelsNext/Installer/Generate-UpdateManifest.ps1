param(
  [string]$Version,

  [Parameter(Mandatory = $true)]
  [string]$Url,

  [string]$ExePath = "..\ImportNatModelsNext.exe",
  [string]$SetupPath = "..\dist\ImportNatModelsNextSetup.exe",
  [string]$OutputPath = "..\dist\latest.json",
  [string]$Notes = ""
)

$ErrorActionPreference = "Stop"

function Resolve-ScriptPath([string]$Path) {
  if ([System.IO.Path]::IsPathRooted($Path)) {
    return $Path
  }
  return (Join-Path $PSScriptRoot $Path)
}

$ResolvedSetupPath = Resolve-ScriptPath $SetupPath
$ResolvedOutputPath = Resolve-ScriptPath $OutputPath
$ResolvedExePath = Resolve-ScriptPath $ExePath

if (-not (Test-Path -LiteralPath $ResolvedSetupPath)) {
  throw "Setup non trovato: $ResolvedSetupPath"
}

if ($Version -eq "") {
  if (-not (Test-Path -LiteralPath $ResolvedExePath)) {
    throw "Versione non indicata ed EXE non trovato: $ResolvedExePath"
  }

  $Version = [System.Diagnostics.FileVersionInfo]::GetVersionInfo($ResolvedExePath).FileVersion
}

if ($Version -eq "") {
  throw "Versione non disponibile."
}

$Hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $ResolvedSetupPath).Hash.ToLowerInvariant()

$Manifest = [ordered]@{
  version = $Version
  date = (Get-Date -Format "yyyy-MM-dd")
  url = $Url
  sha256 = $Hash
  notes = $Notes
}

$Json = $Manifest | ConvertTo-Json -Depth 3
Set-Content -LiteralPath $ResolvedOutputPath -Value $Json -Encoding UTF8

Write-Host "Manifest creato:" -ForegroundColor Green
Write-Host $ResolvedOutputPath
Write-Host "SHA256: $Hash"
