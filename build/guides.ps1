#requires -Version 7.0
<#
.SYNOPSIS
    Writes the parts of every port's guide that come from elsewhere: the
    Contents list, from its sections, and the Contributed by line, from the
    "contributors" in its port.json.

.DESCRIPTION
    Run it after adding, renaming, or moving a '##' section in a port's
    README.md, or changing its contributors. It changes nothing else.
    check.ps1 fails when either part is stale.

.PARAMETER Port
    Only this port's guide.

.EXAMPLE
    pwsh build/guides.ps1

.EXAMPLE
    pwsh build/guides.ps1 -Port fzf
#>
[CmdletBinding()]
param([string]$Port)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

foreach ($m in 'Catalog', 'Guide') { Import-Module (Join-Path $PSScriptRoot 'lib' "$m.psm1") -Force }

$RepoRoot = Split-Path -Parent $PSScriptRoot
$guides = @((Get-PortCatalog -PortsRoot (Join-Path $RepoRoot 'Ports')).Ports | Where-Object { $_.Listed -and $_.HasReadme -and (-not $Port -or $_.Name -eq $Port) })
if (-not $guides) { Write-Host "Ports/$Port has no install guide."; exit 1 }

$changed = 0
foreach ($p in $guides) {
    $path = Join-Path $p.Dir 'README.md'
    $old = [System.IO.File]::ReadAllText($path)
    $new = Update-GuideContributors (Update-GuideContents $old) @($p.Meta['contributors'])
    if ($new -ceq $old) { continue }
    [System.IO.File]::WriteAllText($path, $new, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Ports/$($p.Name)/README.md: updated"
    $changed++
}
Write-Host "$changed of $($guides.Count) guide(s) changed."
