[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

git -C $RepoRoot submodule update --init --recursive --remote hermes-agent
& (Join-Path $PSScriptRoot "bootstrap.ps1") -UpgradeHermes
