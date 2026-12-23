<#
.SYNOPSIS
Install, update, or remove a package from this repository.
.PARAMETER Package
The package to manage: swiss-army-dev, swift-planning, or domain-driven-dev.
.PARAMETER Target
A skills CLI agent ID (e.g. codex, claude-code, opencode).
Required for swiss-army-dev and swift-planning; defaults to opencode for domain-driven-dev.
.PARAMETER ProjectPath
Target project directory. Defaults to the current directory.
.PARAMETER Global
Use the current user's global directories.
.PARAMETER Uninstall
Remove the selected package.
#>
[CmdletBinding()]
param(
    [ValidateSet('swiss-army-dev', 'domain-driven-dev', 'swift-planning')]
    [string]$Package,
    [string]$Target,
    [string]$ProjectPath = (Get-Location).Path,
    [switch]$Global,
    [switch]$Uninstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $Package) {
    throw 'Select -Package [package-name].'
}

if ($Package -eq 'domain-driven-dev') {
    if ($Target -and $Target -ne 'opencode') {
        throw 'The full domain-driven-dev package requires the opencode target.'
    }

    & (Join-Path $PSScriptRoot 'install-domain-driven-dev.ps1') -ProjectPath $ProjectPath -Global:$Global -Uninstall:$Uninstall
    return
}

if ($Target -cnotmatch '^[a-z0-9][a-z0-9-]*$') {
    throw 'Pass a single skills CLI agent ID with -Target (e.g. codex).'
}

$Package = $Package.ToLowerInvariant()

# On Windows, prefer the application shim over npx.ps1.
$npx = Get-Command npx.cmd, npx -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $npx) {
    throw "$Package installation and removal require npx (Node.js and npm)."
}

$repoRoot = Split-Path -Parent $PSScriptRoot
if ($Uninstall) {
    $skillsArgs = @('remove', $Package)
}
else {
    $skillsArgs = @('add', $repoRoot, '--skill', $Package, '--copy', '--no-gitignore')
}
$skillsArgs += @('--agent', $Target, '--yes', '--no-config')

if ($Global) {
    $skillsArgs += '--global'
}
else {
    if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
        throw "Project path does not exist: $ProjectPath"
    }
    Push-Location -LiteralPath $ProjectPath
}

try {
    & $npx.Source --yes skills @skillsArgs
    if ($LASTEXITCODE -ne 0) {
        throw "The skills CLI exited with code $LASTEXITCODE."
    }
}
finally {
    if (-not $Global) {
        Pop-Location
    }
}
