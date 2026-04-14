[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$CommandArgs
)

$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$VenvPython = Join-Path $RepoRoot ".state\\venv\\Scripts\\python.exe"
$HermesHome = Join-Path $RepoRoot ".state\\hermes-home"

if (-not (Test-Path $VenvPython)) {
    throw "Runtime not bootstrapped. Run .\\scripts\\bootstrap.ps1 first."
}

$env:HERMES_HOME = $HermesHome
$env:PYTHONUTF8 = "1"

Push-Location $RepoRoot
try {
    & $VenvPython -m hermes_cli.main @CommandArgs
} finally {
    Pop-Location
}

