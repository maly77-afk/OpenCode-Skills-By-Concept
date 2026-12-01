<#
.SYNOPSIS
    Installs the curated ECC skills and subagents into the global OpenCode config.

.DESCRIPTION
    Copies skills/<name>/ to %USERPROFILE%\.config\opencode\skills\<name>\
    and agents/<name>.md to %USERPROFILE%\.config\opencode\agents\<name>.md

    OpenCode auto-discovers both locations, so opencode.jsonc is never touched.
    Existing files with the same name are renamed to <name>.bak-<timestamp> first.

.PARAMETER DryRun
    Show what would happen without writing anything.

.PARAMETER Uninstall
    Remove the skills and agents listed in this repository from the global config.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -DryRun
    powershell -ExecutionPolicy Bypass -File .\install.ps1
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall
#>
[CmdletBinding()]
param(
    [switch]$DryRun,
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'

$here       = $PSScriptRoot
$skillsSrc  = Join-Path $here 'skills'
$agentsSrc  = Join-Path $here 'agents'
$targetRoot = Join-Path $env:USERPROFILE '.config\opencode'
$skillsDst  = Join-Path $targetRoot 'skills'
$agentsDst  = Join-Path $targetRoot 'agents'
$stamp      = Get-Date -Format 'yyyyMMdd-HHmmss'

if (-not (Test-Path $skillsSrc)) { throw "skills folder not found: $skillsSrc" }
if (-not (Test-Path $agentsSrc)) { throw "agents folder not found: $agentsSrc" }

$skillDirs = Get-ChildItem $skillsSrc -Directory
$agentFiles = Get-ChildItem $agentsSrc -File -Filter '*.md'

if ($Uninstall) {
    $removed = 0
    foreach ($dir in $skillDirs) {
        $path = Join-Path $skillsDst $dir.Name
        if (Test-Path $path) {
            if ($DryRun) { Write-Host "[dry-run] would remove skill  $($dir.Name)" }
            else { Remove-Item $path -Recurse -Force; Write-Host "removed skill  $($dir.Name)"; $removed++ }
        }
    }
    foreach ($file in $agentFiles) {
        $path = Join-Path $agentsDst $file.Name
        if (Test-Path $path) {
            if ($DryRun) { Write-Host "[dry-run] would remove agent  $($file.BaseName)" }
            else { Remove-Item $path -Force; Write-Host "removed agent  $($file.BaseName)"; $removed++ }
        }
    }
    Write-Host "`nUninstall complete. Items removed: $removed"
    return
}

foreach ($dir in $skillDirs) {
    if (-not (Test-Path (Join-Path $dir.FullName 'SKILL.md'))) {
        throw "skill '$($dir.Name)' has no SKILL.md"
    }
}

if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $skillsDst, $agentsDst | Out-Null
}

$installed = 0
$backedUp  = 0

foreach ($dir in $skillDirs) {
    $dest = Join-Path $skillsDst $dir.Name
    if (Test-Path $dest) {
        $bak = "$dest.bak-$stamp"
        if ($DryRun) { Write-Host "[dry-run] would back up existing skill  $($dir.Name)" }
        else { Rename-Item $dest $bak; Write-Host "backed up skill  $($dir.Name) -> $(Split-Path $bak -Leaf)"; $backedUp++ }
    }
    if ($DryRun) { Write-Host "[dry-run] would install skill  $($dir.Name)" }
    else { Copy-Item $dir.FullName -Destination $dest -Recurse -Force; $installed++ }
}

foreach ($file in $agentFiles) {
    $dest = Join-Path $agentsDst $file.Name
    if (Test-Path $dest) {
        $bak = "$dest.bak-$stamp"
        if ($DryRun) { Write-Host "[dry-run] would back up existing agent  $($file.BaseName)" }
        else { Rename-Item $dest $bak; Write-Host "backed up agent  $($file.BaseName) -> $(Split-Path $bak -Leaf)"; $backedUp++ }
    }
    if ($DryRun) { Write-Host "[dry-run] would install agent  $($file.BaseName)" }
    else { Copy-Item $file.FullName -Destination $dest -Force; $installed++ }
}

if ($DryRun) {
    Write-Host "`nDry run complete. Nothing was written."
    Write-Host "Skills: $($skillDirs.Count)  Agents: $($agentFiles.Count)  Target: $targetRoot"
} else {
    $skillCount = (Get-ChildItem $skillsDst -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -in $skillDirs.Name }).Count
    $agentCount = (Get-ChildItem $agentsDst -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -in $agentFiles.Name }).Count
    Write-Host "`nInstalled: $installed  Backed up: $backedUp"
    Write-Host "Verified on disk: $skillCount skills, $agentCount agents"
    Write-Host "Target: $targetRoot"
    Write-Host "opencode.jsonc was not modified."
}
