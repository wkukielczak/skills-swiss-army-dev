[CmdletBinding()]
param(
    [string]$ProjectPath = (Get-Location).Path,
    [switch]$Global,
    [switch]$Uninstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceAgents = Join-Path $repoRoot 'agents\domain-driven-dev'
$sourceSkill = Join-Path $repoRoot 'skills\domain-driven-dev'

if ($Global) {
    $opencodeRoot = Join-Path $HOME '.config\opencode'
    $scopeLabel = "user (global)"
}
else {
    if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
        throw "Project path does not exist: $ProjectPath"
    }
    $resolvedProject = (Resolve-Path -LiteralPath $ProjectPath).Path
    $opencodeRoot = Join-Path $resolvedProject '.opencode'
    $scopeLabel = "project: $resolvedProject"
}

$targetAgents = Join-Path $opencodeRoot 'agents\domain-driven-dev'
$targetSkill = Join-Path $opencodeRoot 'skills\domain-driven-dev'

if ($Uninstall) {
    foreach ($target in @($targetAgents, $targetSkill)) {
        if (Test-Path -LiteralPath $target) {
            Remove-Item -LiteralPath $target -Recurse -Force
            Write-Host "Removed $target"
        }
    }
    Write-Host "Uninstalled domain-driven-dev from $scopeLabel."
    return
}

if (-not (Test-Path -LiteralPath $sourceAgents -PathType Container)) {
    throw "Agent source directory is missing: $sourceAgents"
}
if (-not (Test-Path -LiteralPath $sourceSkill -PathType Container)) {
    throw "Skill source directory is missing: $sourceSkill"
}

# Replace only the folders managed by this installer so updates do not leave
# stale files behind. Custom files belong outside these folders.
foreach ($target in @($targetAgents, $targetSkill)) {
    if (Test-Path -LiteralPath $target) {
        Remove-Item -LiteralPath $target -Recurse -Force
    }
}

New-Item -ItemType Directory -Force -Path $targetAgents, $targetSkill | Out-Null
Copy-Item -Path (Join-Path $sourceAgents '*') -Destination $targetAgents -Recurse -Force
Copy-Item -Path (Join-Path $sourceSkill '*') -Destination $targetSkill -Recurse -Force

Write-Host "Installed domain-driven-dev ($scopeLabel)."
Write-Host "  Agents: $targetAgents"
Write-Host "  Skill:  $targetSkill"
Write-Host "OpenCode reloads configuration automatically. Select the 'domain-driven-dev' agent in a new session."
