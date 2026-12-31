# The layout of a port's install guide (Ports/<app_name>/README.md): its
# sections and their order, the Contents list, and the label that says how the
# app switches between Day and Night on each system.
# check.ps1 reports the problems, guides.ps1 writes the Contents lists.

Set-StrictMode -Version Latest

Import-Module (Join-Path $PSScriptRoot 'Catalog.psm1')

$ContentsTitle = 'Contents'
$SwitchTitle = 'Switch automatically'
$Sections = @($ContentsTitle, 'Before you start', 'Install', 'Set the font', 'Check that it worked', 'Switch between Day and Night',
    $SwitchTitle, 'Uninstall', 'Troubleshooting', 'Known limits', 'Sources')
# Left out of a guide when they do not apply: an app that cannot set its font,
# or one that cannot switch automatically on any system.
$OptionalSections = @('Set the font', $SwitchTitle)

function Get-GuideDocProblem {
    <#
    .SYNOPSIS
        Where the layout described in CONTRIBUTING.md, under 'Install guide
        layout', differs from the rules here. Empty when it matches.
    #>
    param([Parameter(Mandatory)][AllowEmptyString()][string]$Text)
    $part = [regex]::Match($Text, '(?ms)^## Install guide layout\s*$.*?(?=^## |\z)').Value
    $listed = @([regex]::Matches($part, '(?m)^\| \*\*(.+?)\*\* \|') | ForEach-Object { $_.Groups[1].Value })
    if (($listed -join '|') -cne ($Sections -join '|')) { "lists the guide sections as '$($listed -join ', ')' under Install guide layout. They are: $($Sections -join ', ')" }
    $known = Get-SwitchLabels
    $want = @($known.Keys | ForEach-Object { "$_ = $($known[$_])" })
    $labels = @([regex]::Matches($part, '(?m)^\| `(\w+)` \| \*\*(.+?)\*\* \|') | ForEach-Object { "$($_.Groups[1].Value) = $($_.Groups[2].Value)" })
    if (($labels -join '|') -cne ($want -join '|')) { "lists the switching labels as '$($labels -join ', ')' under Install guide layout. They are: $($want -join ', ')" }
}

function Get-GuideHeading {
    # Every heading outside code blocks: @{ Level; Text; Line }, Line from 0.
    param([Parameter(Mandatory)][AllowEmptyString()][AllowEmptyCollection()][string[]]$Lines)
    $fence = $null
    for ($i = 0; $i -lt $Lines.Count; $i++) {
        if ($Lines[$i] -match '^\s*(`{3,}|~{3,})') {
            if (-not $fence) { $fence = $Matches[1] }
            elseif ($Lines[$i].Trim().StartsWith($fence)) { $fence = $null }
            continue
        }
        if (-not $fence -and $Lines[$i] -match '^(#{1,6}) +(.+?)\s*$') { @{ Level = $Matches[1].Length; Text = $Matches[2]; Line = $i } }
    }
}

# The #link of a heading, as GitHub makes it. site.ps1 gives the headings the same ids.
function ConvertTo-HeadingId([string]$Text) { return ($Text.ToLowerInvariant() -replace '[^\p{L}\p{Nd}\p{Mn}\p{Pc} -]', '') -replace ' ', '-' }

function Update-GuideContents {
    <#
    .SYNOPSIS
        A guide with its Contents list made from its main sections. Puts the
        list above the first section when the guide has none. Returns the text
        unchanged when the list is right.
    #>
    param([Parameter(Mandatory)][string]$Text)
    $nl = if ($Text -match "`r`n") { "`r`n" } else { "`n" }
    $lines = $Text -split "`r?`n"
    $main = @(Get-GuideHeading $lines | Where-Object Level -eq 2)
    $others = @($main | Where-Object Text -ne $ContentsTitle)
    if (-not $others) { return $Text }
    $block = @("## $ContentsTitle", '') + @($others | ForEach-Object { "- [$($_.Text)](#$(ConvertTo-HeadingId $_.Text))" }) + @('')
    $old = $main | Where-Object Text -eq $ContentsTitle | Select-Object -First 1
    if ($old) {
        $start = $old.Line
        $next = $others | Where-Object Line -gt $start | Select-Object -First 1
        $end = if ($next) { $next.Line } else { $lines.Count }
    }
    else { $start = $end = $others[0].Line }
    $before = if ($start) { $lines[0..($start - 1)] } else { @() }
    $after = if ($end -lt $lines.Count) { $lines[$end..($lines.Count - 1)] } else { @() }
    return (@($before) + $block + @($after)) -join $nl
}

function Update-GuideContributors {
    <#
    .SYNOPSIS
        A guide with its 'Contributed by' line made from the port.json
        'contributors', under the Tested with line. Returns the text unchanged
        when the line is right, or when there is no Tested with line.
    #>
    param([Parameter(Mandatory)][string]$Text, [string[]]$Contributors)
    if (-not $Contributors) { return $Text }
    $line = '**Contributed by:** ' + (@($Contributors | ForEach-Object { "[$_](https://github.com/$_)" }) -join ', ')
    $header = [regex]'(?m)^(?<tested>\*\*Tested with:\*\*[^\r\n]*?)\\?(?<nl>\r?\n)(?:\*\*Contributed by:\*\*[^\r\n]*(?:\r?\n))?'
    return $header.Replace($Text, { param($m) $m.Groups['tested'].Value + '\' + $m.Groups['nl'].Value + $line + $m.Groups['nl'].Value }, 1)
}

$PortListStart = '<!-- ports: written by build/guides.ps1 -->'
$PortListEnd = '<!-- /ports -->'

function Update-GuidePortList {
    <#
    .SYNOPSIS
        A guide with its list of the ports that switch on Linux made from every
        port.json: those with a command, then those that follow the desktop
        by themselves. Only a guide with the list's markers has one (Cinnamon's).
    .PARAMETER Ports
        @{ Folder; Name; Switching } for every listed port.
    #>
    param([Parameter(Mandatory)][string]$Text, [object[]]$Ports)
    $start = $Text.IndexOf($PortListStart); $end = $Text.IndexOf($PortListEnd)
    if ($start -lt 0 -or $end -lt $start) { return $Text }
    $nl = if ($Text -match "`r`n") { "`r`n" } else { "`n" }
    $links = { param([string]$Value) @($Ports | Where-Object { $_.Switching -is [System.Collections.IDictionary] -and $_.Switching['linux'] -eq $Value } | Sort-Object { $_.Name } | ForEach-Object { "- [$($_.Name)](../$($_.Folder)/README.md#$(ConvertTo-HeadingId $SwitchTitle))" }) }
    $lines = @($PortListStart, '', 'These have scripts to copy:', '') + (& $links 'command') + @('', 'These follow the desktop by themselves, once you have done the steps in their guides:', '') + (& $links 'system') + @('', '')
    return $Text.Substring(0, $start) + ($lines -join $nl) + $Text.Substring($end)
}

function Get-SwitchPart {
    # The parts of Switch automatically, one per '###' heading:
    # @{ Title; Systems; First }. A heading names one system or several:
    # 'Windows, macOS and Linux'. First is the first line under it.
    param([string[]]$Lines)
    $headings = @(Get-GuideHeading $Lines)
    $names = Get-PlatformNames
    $inside = $false
    foreach ($h in $headings) {
        if ($h.Level -le 2) { $inside = $h.Level -eq 2 -and $h.Text -eq $SwitchTitle; continue }
        if (-not $inside -or $h.Level -ne 3) { continue }
        $i = $h.Line + 1
        while ($i -lt $Lines.Count -and $Lines[$i].Trim() -eq '') { $i++ }
        @{
            Title   = $h.Text
            Systems = @($h.Text -split ',\s*|\s+and\s+' | ForEach-Object { $n = $_; $key = @($names.Keys | Where-Object { $names[$_] -ceq $n }); if ($key) { $key[0] } else { "?$n" } })
            First   = if ($i -lt $Lines.Count) { $Lines[$i] } else { '' }
        }
    }
}

function Get-GuideProblem {
    <#
    .SYNOPSIS
        What is wrong with the layout of a port's guide. Empty when it is fine.
    .PARAMETER Switching
        The port.json 'switching' object: system to label id.
    .PARAMETER Contributors
        The port.json 'contributors': GitHub user names.
    #>
    param([Parameter(Mandatory)][string]$Text, $Switching, [string[]]$Contributors)
    $lines = $Text -split "`r?`n"
    $titles = @(Get-GuideHeading $lines | Where-Object Level -eq 2 | ForEach-Object Text)

    # An app's own extra sections go here, and nowhere else.
    $extrasAfter = if ($titles -ccontains $SwitchTitle) { $SwitchTitle } else { 'Switch between Day and Night' }

    $problems = @()
    foreach ($s in $Sections) {
        $n = @($titles | Where-Object { $_ -ceq $s }).Count
        if ($n -eq 0 -and $OptionalSections -ccontains $s) { continue }
        if ($n -eq 0) { $problems += "has no '## $s' section" }
        elseif ($n -gt 1) { $problems += "has '## $s' $n times" }
    }
    $previous = $null
    $last = -1
    foreach ($t in $titles) {
        $at = [array]::IndexOf($Sections, $t)
        if ($at -lt 0) {
            if ($previous -ne $extrasAfter) { $problems += "has '## $t' in the wrong place: a section of the app's own goes right after '## $extrasAfter', and a way to install is a '###' under '## Install'" }
            continue
        }
        if ($at -lt $last) { $problems += "has '## $t' out of order. The order is: $($Sections -join ', ')" }
        $last = [Math]::Max($last, $at)
        $previous = $t
    }
    if ($problems) { return $problems }

    if ((Update-GuideContents $Text) -cne $Text) { $problems += "has a Contents list that does not match its sections. Run: pwsh build/guides.ps1" }

    if ($Contributors) {
        if ($Text -notmatch '(?m)^\*\*Tested with:\*\*') { $problems += "has no '**Tested with:**' line under the title" }
        elseif ((Update-GuideContributors $Text $Contributors) -cne $Text) { $problems += "has a 'Contributed by' line that does not match port.json. Run: pwsh build/guides.ps1" }
    }

    if ($Switching -isnot [System.Collections.IDictionary]) { return $problems }
    $canSwitch = @($Switching.Values | Where-Object { $_ -ne 'never' }).Count -gt 0
    if ($titles -cnotcontains $SwitchTitle) {
        if ($canSwitch) { $problems += "has no '## $SwitchTitle' section. Only a port that is 'never' on every system in port.json leaves it out" }
        return $problems
    }
    if (-not $canSwitch) { return $problems + "has a '## $SwitchTitle' section, but port.json says 'never' for every system. Take it out, and say why under '## Known limits'" }
    $labels = Get-SwitchLabels
    $names = Get-PlatformNames
    $seen = @{}
    foreach ($part in Get-SwitchPart $lines) {
        foreach ($s in $part.Systems) {
            if (-not $Switching.Contains($s)) { $problems += "has '### $($part.Title)' under '$SwitchTitle', but '$($s.TrimStart('?'))' is not a system of this port. Write names as in: Windows, macOS and Linux"; continue }
            if ($seen.ContainsKey($s)) { $problems += "covers $($names[$s]) twice under '$SwitchTitle'"; continue }
            $seen[$s] = $true
            $label = $labels[[string]$Switching[$s]]
            if ($label -and -not $part.First.StartsWith("**$label**", [System.StringComparison]::Ordinal)) {
                $problems += "must open '### $($part.Title)' with '**$label**', because port.json says '$($Switching[$s])' for $s"
            }
        }
    }
    foreach ($s in $Switching.Keys) { if (-not $seen.ContainsKey($s) -and $names.Contains($s)) { $problems += "says nothing about $($names[$s]) under '$SwitchTitle'" } }
    return $problems
}

Export-ModuleMember -Function Get-GuideHeading, ConvertTo-HeadingId, Update-GuideContents, Update-GuideContributors, Update-GuidePortList, Get-GuideProblem, Get-GuideDocProblem
