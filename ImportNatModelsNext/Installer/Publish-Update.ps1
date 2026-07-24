param(
  [Parameter(Mandatory = $true)]
  [string]$BaseUrl,

  [string]$Notes = "",
  [string]$PublishDir = "",
  [string]$SetupPath = "..\dist\ImportNatModelsNextSetup.exe"
)

$ErrorActionPreference = "Stop"

$ProjectDir = Split-Path -Parent $PSScriptRoot

function Resolve-ScriptPath([string]$Path) {
  if ([System.IO.Path]::IsPathRooted($Path)) {
    return $Path
  }
  return (Join-Path $PSScriptRoot $Path)
}

function Join-UpdatePath([string]$Base, [string]$Child) {
  if ($Base -match '^https?://') {
    return $Base.TrimEnd('/') + "/" + $Child
  }
  return (Join-Path $Base $Child)
}

if ($PublishDir -eq "") {
  if ($BaseUrl -match '^https?://') {
    $PublishDir = "..\inst"
  } else {
    $PublishDir = $BaseUrl
  }
}

$ResolvedPublishDir = Resolve-ScriptPath $PublishDir
$ResolvedSetupPath = Resolve-ScriptPath $SetupPath

if (-not (Test-Path -LiteralPath $ResolvedSetupPath)) {
  throw "Setup non trovato: $ResolvedSetupPath"
}

if (-not (Test-Path -LiteralPath $ResolvedPublishDir)) {
  New-Item -ItemType Directory -Path $ResolvedPublishDir -Force | Out-Null
}

$SetupFileName = Split-Path -Leaf $ResolvedSetupPath
$ManifestUrl = Join-UpdatePath $BaseUrl "latest.json"
$SetupUrl = Join-UpdatePath $BaseUrl $SetupFileName
$ManifestPath = Join-Path $ResolvedPublishDir "latest.json"

Copy-Item -LiteralPath $ResolvedSetupPath -Destination (Join-Path $ResolvedPublishDir $SetupFileName) -Force

powershell -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot "Generate-UpdateManifest.ps1") `
  -Url $SetupUrl `
  -OutputPath $ManifestPath `
  -Notes $Notes

$IniPath = Join-Path $ProjectDir "ImportNatModelsNext.ini"
if (Test-Path -LiteralPath $IniPath) {
  $Ini = Get-Content -LiteralPath $IniPath
  $Output = New-Object System.Collections.Generic.List[string]
  $InUpdates = $false
  $Written = $false

  foreach ($Line in $Ini) {
    if ($Line -match '^\s*\[.+\]\s*$') {
      if ($InUpdates -and -not $Written) {
        $Output.Add("ManifestUrl=$ManifestUrl")
        $Written = $true
      }
      $InUpdates = ($Line -match '^\s*\[Aggiornamenti\]\s*$')
    }

    if ($InUpdates -and ($Line -match '^\s*ManifestUrl\s*=')) {
      $Output.Add("ManifestUrl=$ManifestUrl")
      $Written = $true
    } else {
      $Output.Add($Line)
    }
  }

  if (-not $InUpdates) {
    $Output.Add("")
    $Output.Add("[Aggiornamenti]")
  }
  if (-not $Written) {
    $Output.Add("ManifestUrl=$ManifestUrl")
  }

  Set-Content -LiteralPath $IniPath -Value $Output -Encoding UTF8
}

Write-Host "Aggiornamento pubblicabile pronto:" -ForegroundColor Green
Write-Host $ResolvedPublishDir
Write-Host "Manifest: $ManifestUrl"
Write-Host "Setup:    $SetupUrl"
