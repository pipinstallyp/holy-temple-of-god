[CmdletBinding()]
param(
    [switch]$ForceConfig,
    [switch]$UpgradeHermes
)

$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$HermesRepo = Join-Path $RepoRoot "hermes-agent"
$StateDir = Join-Path $RepoRoot ".state"
$VenvDir = Join-Path $StateDir "venv"
$HermesHome = Join-Path $StateDir "hermes-home"
$TemplateDir = Join-Path $RepoRoot "runtime\\hermes-home-template"

if ($UpgradeHermes) {
    git -C $RepoRoot submodule update --init --recursive --remote hermes-agent
} elseif (-not (Test-Path (Join-Path $HermesRepo "pyproject.toml"))) {
    git -C $RepoRoot submodule update --init --recursive -- hermes-agent
}

New-Item -ItemType Directory -Force $StateDir, $HermesHome | Out-Null

$VenvPython = Join-Path $VenvDir "Scripts\\python.exe"
if (-not (Test-Path $VenvPython)) {
    $Python = Get-Command python -ErrorAction SilentlyContinue
    if ($Python) {
        & $Python.Source -m venv $VenvDir
    } else {
        $PyLauncher = Get-Command py -ErrorAction Stop
        & py -3.13 -m venv $VenvDir
        if ($LASTEXITCODE -ne 0 -or -not (Test-Path $VenvPython)) {
            throw "Could not create venv with python or py launcher."
        }
    }
}

if (-not (Test-Path $VenvPython)) {
    if (-not $Python) {
        $Python = Get-Command python -ErrorAction Stop
    }
    & $Python.Source -m venv $VenvDir
}

& $VenvPython -m pip install --upgrade pip setuptools wheel
& $VenvPython -m pip install -e $HermesRepo

$ConfigTarget = Join-Path $HermesHome "config.yaml"
$EnvTarget = Join-Path $HermesHome ".env"
$MemoryDir = Join-Path $HermesHome "memories"
$MemoryTarget = Join-Path $MemoryDir "MEMORY.md"

New-Item -ItemType Directory -Force $MemoryDir | Out-Null

if ($ForceConfig -or -not (Test-Path $ConfigTarget)) {
    Copy-Item (Join-Path $TemplateDir "config.yaml") $ConfigTarget -Force
}

if ($ForceConfig -or -not (Test-Path $EnvTarget)) {
    Copy-Item (Join-Path $TemplateDir ".env.example") $EnvTarget -Force
}

if ($ForceConfig -or -not (Test-Path $MemoryTarget)) {
    Copy-Item (Join-Path $TemplateDir "memories\\MEMORY.md") $MemoryTarget -Force
}

Write-Host "Bootstrap complete."
Write-Host "Repo root:     $RepoRoot"
Write-Host "Hermes repo:   $HermesRepo"
Write-Host "Venv:          $VenvDir"
Write-Host "HERMES_HOME:   $HermesHome"
Write-Host ""
Write-Host "Next:"
Write-Host "1. Fill in $EnvTarget"
Write-Host "2. Run .\\scripts\\temple.ps1 model"
Write-Host "3. Run .\\scripts\\temple.ps1 gateway run --replace"
