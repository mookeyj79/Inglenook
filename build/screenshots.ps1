#requires -Version 7.0
<#
.SYNOPSIS
    The steps of the screenshot workflow (.github/workflows/screenshots.yml)
    that are not a shot: what to shoot, the run summary, and the rolling pull
    request. The shots themselves are build/photograph.ps1 -Port <app> -Report.

.DESCRIPTION
    stale    Prints every stale port of this checkout, what changed since its shots,
             and whether origin/build/screenshots (as last fetched) has fresh ones.
    plan     Writes the run's plan as JSON to -Out: { shoot: [{ port, runner, variant, take }],
             manual: [{ port, app, reason, ... }] (the stale manual ports),
             manual_fresh: [{ port, app }], skipped: [{ port, platform }],
             outdated: [{ port, waiting }] (stale, not shot) }. With -Port,
             those ports (comma-separated); with -All, every port; with -Push, the
             ports the push changed, against -BaseRoot (a checkout of the commit
             before it), or, if -Body (the merged pull request's body,
             a file) has a Reshoot line, exactly what it asks for; with -BaseRoot alone (a checkout
             of a pull request's base), the ports the pull request changed, and
             the Reshoot line in -Body is only checked; otherwise every stale
             port. -Rolling is a checkout of the rolling branch, to tell which
             stale ports have shots waiting there. Appends what it chose, and the
             ports left out of date, to -Summary. Exits 1 on a recipe error or a
             port name it does not know.
    summary  Prints each port's result in -Results as Markdown for the run
             summary: matches, or how many pixels differ from the committed shot.
             A port shot in a job per variant or take shows each job's own result;
             with -Whole, each port's merged result, with the take verdict.
    deliver  In a checkout of main: copies the changed images from -Results,
             restamps the unchanged ones whose fingerprint moved (pixels kept),
             and adds missing README tables. -Root is that checkout, if it is not
             this one: main may have moved on since the shots were taken, and
             shots it no longer matches are left out. With -Rolling and
             -RollingBase (checkouts of the open rolling pull request's branch and
             of the main commit it is based on), keeps its shots that are still
             right. Writes { images, restamped, tables, carried, dropped, late,
             pull_request } to -Out; pull_request is false when only stamps
             changed and no rolling pull request is open (-Open).
    body     Prints the rolling pull request's body, from -Results, -Plan and
             -Delivery, with old images from -Base and new ones from -Commit.
    note     Prints the comment that closes the rolling pull request when a run
             has nothing to deliver, from -Results, -Plan and -Delivery.
    issues   From -Plan and -Issues (gh issue list --json number,title,state,
             body,comments), writes to -Out the list of what to do to the
             "Screenshots for <app>" issues: [{ action, number, title, body }],
             action being create, reopen, comment or close. With -Root (a
             checkout of the newest main), the stale manual ports are read there
             and not from -Plan, which an earlier commit may have made.

    With -Plan, summary, body and note count a planned port with no result as
    failed.

    The rules live in build/lib/ScreenshotRun.psm1. Never commits, pushes, or
    calls GitHub: the workflow does that.

.EXAMPLE
    pwsh build/screenshots.ps1 plan -Out plan.json
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory, Position = 0)][ValidateSet('stale', 'plan', 'summary', 'deliver', 'body', 'note', 'issues')][string]$Step,
    [string]$Port,
    [switch]$All,
    [string]$BaseRoot,
    [switch]$Push,
    [string]$Body,
    [string]$Summary,
    [string]$Root,
    [string]$Rolling,
    [string]$RollingBase,
    [switch]$Open,
    [string]$Results,
    [string]$Plan,
    [string]$Delivery,
    [string]$Issues,
    [string]$Out,
    [string]$Repo,
    [string]$Base,
    [string]$Commit,
    [string]$RunUrl,
    [switch]$Whole
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

foreach ($m in 'Palette', 'Catalog', 'Photographer', 'ScreenshotRun') {
    Import-Module (Join-Path $PSScriptRoot 'lib' "$m.psm1") -Force
}
$RepoRoot = Split-Path -Parent $PSScriptRoot

function Read-Results([switch]$Parts) {
    # Every port's result (one per job with -Parts). With -Plan, a planned port that
    # left none (its jobs died before photograph.ps1 could write one) counts as failed.
    $found = [System.Collections.Generic.List[object]]::new()
    if ($Results) { foreach ($r in @(Read-ShotResults -Results $Results -RepoRoot $RepoRoot -Parts:$Parts)) { $found.Add($r) } }
    if ($Plan) {
        foreach ($s in @((Read-JsonFile $Plan)['shoot'])) {
            if (-not ($found | Where-Object { $_['port'] -eq $s['port'] })) {
                $found.Add([ordered]@{ port = $s['port']; app = $s['port']; status = 'failed'; why = ''; variants = [ordered]@{}
                                      error = 'Its shoot job left no result. See the run log.' })
            }
        }
    }
    return @($found | Sort-Object { $_['port'] })
}

switch ($Step) {
    'stale' {
        $temp = Join-Path ([System.IO.Path]::GetTempPath()) ('inglenook-rolling-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $temp | Out-Null
        try {
            $ref = 'refs/remotes/origin/build/screenshots'
            $null = & git -C $RepoRoot rev-parse -q --verify $ref 2>$null
            $have = $LASTEXITCODE -eq 0
            if ($have) {
                & git -C $RepoRoot archive --format=zip -o "$temp/shots.zip" $ref -- ':(glob)Ports/*/screenshots/*.png'
                if ($LASTEXITCODE) { throw 'Could not read the shots on origin/build/screenshots.' }
                Expand-Archive -LiteralPath "$temp/shots.zip" -DestinationPath "$temp/shots"
            }
            $found = @(Get-StalePorts -RepoRoot $RepoRoot -Rolling $(if ($have) { "$temp/shots" }))
        }
        finally { Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue }
        foreach ($s in $found) {
            Write-Output "$($s['port']): $($s['why'])$(if ($s['manual']) { ' (shot by hand)' })$(if ($s['waiting']) { ' (fresh shot waiting on origin/build/screenshots)' })"
        }
        if (-not $found.Count) { Write-Output 'No port is out of date.' }
    }
    'plan' {
        $problems = [System.Collections.Generic.List[string]]::new()
        $choice = $null
        $ports = @()
        if ($Port) {
            $named = Resolve-ShotPorts -RepoRoot $RepoRoot -Names $Port
            $ports = @($named.Ports)
            foreach ($e in $named.Problems) { $problems.Add($e) }
            if (-not $ports.Count -and -not $problems.Count) { $problems.Add('The list of ports names no port. Leave it empty for every stale port.') }
        }
        if ($Body) {
            $choice = Read-ReshootChoice -RepoRoot $RepoRoot -Text ([string](Get-Content -Raw -LiteralPath $Body))
            foreach ($e in $choice.Problems) { $problems.Add("Reshoot line in the pull request's body: $e") }
            if ($Push -and $choice.Problems.Count) { $problems.Add('Correct the line in the merged pull request, then re-run this workflow, which reads it again.') }
        }
        $t = Get-ShotTargets -RepoRoot $RepoRoot -Port $ports -All:$All -BaseRoot $BaseRoot -Push:$Push -Choice $choice -Rolling $Rolling
        foreach ($e in $t.Errors) { $problems.Add($e) }
        foreach ($e in $problems) { Write-Host "$(if ($env:GITHUB_ACTIONS) { '::error title=Screenshot plan::' })$e" -ForegroundColor Red }
        if ($Summary) {
            if ($problems.Count) {
                # Nothing is shot, so every stale port is left out of date.
                $t = Get-ShotTargets -RepoRoot $RepoRoot -Push -Rolling $Rolling
                Add-Content -LiteralPath $Summary -Value (@('### The plan failed, so nothing is shot', '') + @($problems | ForEach-Object { "- $_" }) + @(''))
            }
            Add-Content -LiteralPath $Summary -Value (ConvertTo-PlanSummary -Targets $t -Choice $choice -Merging:($BaseRoot -and -not $Push) -NoBase:($Push -and -not $BaseRoot -and -not $problems.Count))
        }
        $planData = [ordered]@{ shoot = @($t.Shoot); manual = @($t.Manual); manual_fresh = @($t.ManualFresh); skipped = @($t.Skipped); outdated = @($t.Outdated) }
        Set-Content -Path $Out -Value (ConvertTo-Json -InputObject $planData -Depth 5 -Compress)
        Write-Host "To shoot: $(if ($t.Shoot.Count) { @($t.Shoot | ForEach-Object { "$($_.port)$(if ($_.variant) { " ($($_.variant))" }) on $($_.runner)" }) -join ', ' } else { 'nothing' })"
        foreach ($s in $t.Skipped) { Write-Host "$($s.port): shot on $($s.platform), which this workflow does not shoot yet." }
        if ($t.Later.Count) { Write-Host "Out of date after the merge, since shared files changed, and shot only when asked for: $($t.Later -join ', ')" }
        foreach ($m in $t.Manual) { Write-Host "$($m.port): manual recipe, stale." }
        if ($t.Outdated.Count) { Write-Host "Out of date, not shot: $(@($t.Outdated | ForEach-Object { $_['port'] }) -join ', ')" }
        if ($problems.Count) { exit 1 }
    }
    'summary' {
        $found = @(Read-Results -Parts:(-not $Whole))
        if (-not $found.Count) { Write-Output 'No port was shot.'; break }
        foreach ($r in $found) { Write-Output (ConvertTo-ShotSummary -Result $r) }
    }
    'deliver' {
        $main = if ($Root) { $Root } else { $RepoRoot }
        $palette = Read-Palette -Path (Join-Path $main 'palette' 'palette.json')
        $d = Copy-ShotDelivery -RepoRoot $main -Results $Results -DayName $palette.Variants['day'].Name -NightName $palette.Variants['night'].Name `
            -ShotFrom $(if ($Root) { $RepoRoot }) -Rolling $Rolling -RollingBase $RollingBase -Open:$Open
        Set-Content -Path $Out -Value (ConvertTo-Json -InputObject ([ordered]@{ images = @($d.Images); restamped = @($d.Restamped); tables = @($d.Tables)
            carried = @($d.Carried); dropped = @($d.Dropped); late = @($d.Late); pull_request = $d.PullRequest }) -Depth 6 -Compress)
        foreach ($i in $d.Images) { Write-Host "Changed: $i" }
        foreach ($i in $d.Restamped) { Write-Host "Stamp only: $i" }
        foreach ($t in $d.Tables) { Write-Host "README table added: Ports/$t/README.md" }
        foreach ($c in $d.Carried) { Write-Host "Kept from an earlier run: $($c['port'])" }
        foreach ($p in $d.Dropped) { Write-Host "Dropped from the rolling pull request, out of date: $p" }
        foreach ($p in $d.Late) { Write-Host "Left out, main has changed since it was shot: $p" }
        if (-not $d.PullRequest -and $d.Restamped.Count) { Write-Host 'Only stamps changed, no pixel: the rolling pull request is left alone.' }
    }
    'body' {
        $p = Read-JsonFile $Plan
        $d = Read-JsonFile $Delivery
        Write-Output (New-DeliveryBody -Results @(Read-Results) -Images @($d['images']) -Restamped @($(if ($d.Contains('restamped')) { $d['restamped'] })) -Tables @($d['tables']) -Manual @($p['manual']) -Skipped @($p['skipped']) `
            -Carried @($d['carried']) -Dropped @($d['dropped']) -Late @($d['late']) `
            -Repo $Repo -Base $Base -Commit $Commit -RunUrl $RunUrl)
    }
    'note' {
        $d = Read-JsonFile $Delivery
        Write-Output (New-DeliveryNote -Results @(Read-Results) -Dropped @($d['dropped']) -Late @($d['late']) -RunUrl $RunUrl)
    }
    'issues' {
        $p = Read-JsonFile $Plan
        if ($Root) {
            $RepoRoot = $Root
            $t = Get-ShotTargets -RepoRoot $RepoRoot -Push
            $p = @{ manual = $t.Manual; manual_fresh = $t.ManualFresh }
        }
        $palette = Read-Palette -Path (Join-Path $RepoRoot 'palette' 'palette.json')
        $actions = @(Get-ManualIssueActions -Manual @($p['manual']) -Fresh @($p['manual_fresh']) -Issues @(Read-JsonFile $Issues) `
            -DayName $palette.Variants['day'].Name -NightName $palette.Variants['night'].Name -RunUrl $RunUrl `
            -Backdrops @{ day = (Format-SceneBackdrop (Get-SceneBackdrop -RepoRoot $RepoRoot -Variant 'day')); night = (Format-SceneBackdrop (Get-SceneBackdrop -RepoRoot $RepoRoot -Variant 'night')) })
        Set-Content -Path $Out -Value (ConvertTo-Json -InputObject $actions -Depth 4)
        foreach ($a in $actions) { Write-Host "$($a['action']) $(if ($a['number']) { "#$($a['number']) " })$($a['title'])" }
        if (-not $actions.Count) { Write-Host 'No manual port issue to change.' }
    }
}
