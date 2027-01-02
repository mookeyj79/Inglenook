# Wallpapers (ADR 0007): optional found images chosen by taste. Lightness, saturation,
# and detail are grades that rank candidates and suggest a variant; license
# and format are the only gates. Pure math on RGB bytes: loading and resizing
# the image is build/wallpaper.ps1's job, so these rules can be tested without
# an image library.

Set-StrictMode -Version Latest

# The groups wallpapers/README.md is laid out in, one ## heading each. An image's
# group is the heading its section sits under, and says which pack it is in.
$Groups = @('Photos', 'Paintings', 'Illustrated Rooms', 'Lo-fi Rooms')

# Measured on a small copy of the image. A plain, softly lit photo reads
# saturation under 15 and detail under 0.5. Busy photos (trees, shelves of
# books) read 2 to 4. Over a limit is a grade, not a failure.
$Grades = [ordered]@{
    Saturation = @{ Max = 25;  Label = 'saturation'; Unit = 'mean HSV saturation, %'; Good = 'calm'; Bad = 'colorful' }
    Detail     = @{ Max = 1.5; Label = 'detail';     Unit = 'mean brightness step, %'; Good = 'calm'; Bad = 'busy' }
}

# The variant an image suggests, from its mean lightness (L*, 0 to 100):
# day at Day or above, night at Night or below, both in between.
$Variants = @{ Day = 60; Night = 40 }

# Format gate: a landscape JPEG at least this wide.
$Format = @{ MinWidth = 1920 }

# Licenses that allow redistribution, as Wikimedia Commons names them
# (LicenseShortName). Attribution licenses are fine: the credit is recorded
# anyway. So are NonCommercial ones and the artist's written permission, with
# limits (ADR 0020). NoDerivatives is not.
# A Creative Commons license may have no version, when its source page gives none.
$Permission = 'Used with permission'
$LicensePatterns = @(
    '^CC0( 1\.0)?(, public domain dedication)?$'
    '^Public domain$'
    '^PDM( 1\.0)?$'
    '^CC BY(-NC)?(-SA)?( [1-4]\.0)?$'
    "^$Permission`$"
)
# What a restricted wallpaper's section tells its reader, by license.
$ReuseNotes = [ordered]@{
    '^CC BY-NC'      = 'Not for commercial use'
    "^$Permission`$" = 'Only as part of Inglenook, and not for commercial use. For anything else, ask the artist'
}

# Polite downloads from Wikimedia Commons. Requests are spaced at least
# MinGapSeconds apart, across every running copy of the finder. On a 429 or
# 503 the finder does not retry: it says how long to wait, as long as the
# server asks (Retry-After) but at least MinBlockSeconds, and stops. Every copy of the finder keeps to that wait, and a repeat doubles it.
# OriginalsPerCheck is how many originals one -Check downloads.
# Attempts and MaxSeconds bound the delay a caller that does retry would use.
$Polite = @{ MinGapSeconds = 1; MinBlockSeconds = 60; OriginalsPerCheck = 2; Attempts = 5; BaseSeconds = 5; MaxSeconds = 120; RetryStatus = @(429, 503) }

# One sRGB channel (0 to 255, not rounded) to linear light, as a lookup.
function Get-LinearLight([double]$Channel) {
    $s = $Channel / 255
    if ($s -le 0.04045) { return $s / 12.92 }
    return [math]::Pow(($s + 0.055) / 1.055, 2.4)
}
$Linear = [double[]]::new(256)
for ($i = 0; $i -lt 256; $i++) { $Linear[$i] = Get-LinearLight $i }

function Get-WallpaperRetryDelay {
    # Seconds to wait before retry number $Attempt (1 for the first retry),
    # or -1 when the status is not worth retrying or the attempts are spent.
    # RetryAfter is the header as sent: whole seconds or an HTTP date. It is
    # honored in full, so the result can exceed MaxSeconds; the caller stops
    # rather than wait that long.
    param(
        [Parameter(Mandatory)][int]$Status,
        [Parameter(Mandatory)][int]$Attempt,
        [AllowEmptyString()][AllowNull()][string]$RetryAfter,
        [datetimeoffset]$Now = [datetimeoffset]::UtcNow
    )
    if ($Status -notin $Polite.RetryStatus -or $Attempt -ge $Polite.Attempts) { return -1 }
    $wait = [math]::Min($Polite.BaseSeconds * [math]::Pow(2, $Attempt - 1), $Polite.MaxSeconds)
    $seconds = 0; $date = [datetimeoffset]::MinValue
    if ($RetryAfter -and [int]::TryParse($RetryAfter.Trim(), [ref]$seconds)) { $wait = $seconds }
    elseif ($RetryAfter -and [datetimeoffset]::TryParse($RetryAfter.Trim(), [cultureinfo]::InvariantCulture, [System.Globalization.DateTimeStyles]::AssumeUniversal, [ref]$date)) {
        $wait = [math]::Ceiling(($date - $Now).TotalSeconds)
    }
    return [int][math]::Max($wait, $Polite.MinGapSeconds)
}

function Get-WallpaperBlock {
    # The block to save after a 429 or 503: @{ Until; Seconds }, Until in Unix
    # milliseconds. Returns nothing for a status that is not a block.
    # Saved is the block saved before, if any. A request sent after it ended
    # and refused again doubles its wait, because Retry-After can be far too
    # short. One sent before it ended was already on its way: it can extend
    # the block, but doubles nothing.
    param(
        [Parameter(Mandatory)][int]$Status,
        [AllowEmptyString()][AllowNull()][string]$RetryAfter,
        [AllowNull()]$Saved,
        [Parameter(Mandatory)][datetimeoffset]$Sent,
        [datetimeoffset]$Now = [datetimeoffset]::UtcNow
    )
    [long]$seconds = Get-WallpaperRetryDelay -Status $Status -Attempt 1 -RetryAfter $RetryAfter -Now $Now
    if ($seconds -lt 0) { return }
    $seconds = [math]::Max($seconds, $Polite.MinBlockSeconds)
    $repeat = $Saved -and $Sent.ToUnixTimeMilliseconds() -ge $Saved.Until
    if ($repeat) { $seconds = [math]::Max($seconds, 2 * $Saved.Seconds) }
    $until = $Now.ToUnixTimeMilliseconds() + 1000 * $seconds
    if ($Saved -and -not $repeat -and $Saved.Until -ge $until) { return @{ Until = [long]$Saved.Until; Seconds = [long]$Saved.Seconds } }
    return @{ Until = $until; Seconds = $seconds }
}

function Get-WallpaperCredit {
    # A candidate's credit as wallpapers/README.md shows it: Author, Date,
    # Source, and License, in Markdown, linked where the source gives a link.
    # A museum download names its museum in SourceName; the rest are Commons.
    param([Parameter(Mandatory)]$Candidate)
    $c = $Candidate
    $author = if ($c.AuthorUrl) { "[$($c.Author)]($($c.AuthorUrl))" } elseif ($c.Author) { $c.Author } else { 'Unknown' }
    $license = if ($c.LicenseUrl) { "[$($c.License)]($($c.LicenseUrl))" } else { $c.License }
    return [ordered]@{
        Author  = $author
        Date    = $(if ($c.Date) { $c.Date } else { 'Unknown' })
        Source  = "[$(if ($c.PSObject.Properties['SourceName']) { $c.SourceName } else { 'Wikimedia Commons' })]($($c.Page))"
        License = $license
    }
}

function New-WallpaperSection {
    # The wallpapers/README.md section for a wallpaper added as $Name.
    param([Parameter(Mandatory)]$Candidate, [Parameter(Mandatory)][string]$Name, [Parameter(Mandatory)][string]$Variant)
    $text = (Get-Culture).TextInfo
    $title = $text.ToTitleCase(($Name -replace '-', ' '))
    $lines = @(
        "### $title", '',
        "[![$title](thumbs/$Name.jpg)]($Name.jpg)", '',
        '| | |', '|---|---|',
        "| File | [``$Name.jpg``]($Name.jpg), $($Candidate.Width) $([char]0xD7) $($Candidate.Height), original picture, hidden data reduced to its credit |",
        "| Variant | $($text.ToTitleCase($Variant)) |",
        "| Subject | $($Candidate.Description) |"
    )
    $credit = Get-WallpaperCredit -Candidate $Candidate
    foreach ($k in $credit.Keys) { $lines += "| $k | $($credit[$k]) |" }
    if ($Candidate.License -eq $Permission) { $lines += "| Permission | [Recorded here](permissions/$Name.md) |" }
    $reuse = Get-WallpaperReuse $Candidate.License
    if ($reuse) { $lines += "| Reuse | $reuse |" }
    return $lines -join "`n"
}

function Get-WallpaperRules {
    # The grade limits, variant thresholds, gates, and download pacing, for
    # reports and the skill.
    return @{ Grades = $Grades; Variants = $Variants; Format = $Format; Licenses = $LicensePatterns; Polite = $Polite }
}

function Get-WallpaperVariant {
    # The suggested variant mark for a mean lightness: day, night, or both.
    param([Parameter(Mandatory)][double]$Lightness)
    if ($Lightness -ge $Variants.Day) { return 'day' }
    if ($Lightness -le $Variants.Night) { return 'night' }
    return 'both'
}

function Test-WallpaperLicense {
    # True when a license, by its Commons LicenseShortName, allows redistribution.
    param([AllowEmptyString()][string]$License)
    foreach ($p in $LicensePatterns) { if ($License.Trim() -match $p) { return $true } }
    return $false
}

function Get-WallpaperReuse {
    # What a restricted wallpaper may not be used for (ADR 0020), or nothing
    # when its license is open.
    param([AllowEmptyString()][string]$License)
    foreach ($p in $ReuseNotes.Keys) { if ($License.Trim() -match $p) { return $ReuseNotes[$p] } }
}

function Get-WallpaperLicenseUrl {
    # The deed of a Creative Commons license by its short name, or ''.
    param([AllowEmptyString()][string]$License)
    if ($License -match '^CC (BY(?:-NC)?(?:-SA)?) ([1-4]\.0)$') { return "https://creativecommons.org/licenses/$($Matches[1].ToLowerInvariant())/$($Matches[2])" }
    if ($License -match '^CC0') { return 'https://creativecommons.org/publicdomain/zero/1.0/' }
    return ''
}

function Test-WallpaperFormat {
    # The format gate's size and shape: problems for an image this big, none
    # when it is landscape and wide enough.
    param([Parameter(Mandatory)][int]$Width, [Parameter(Mandatory)][int]$Height)
    $problems = [System.Collections.Generic.List[string]]::new()
    if ($Width -lt $Format.MinWidth) { $problems.Add("$Width px wide, needs at least $($Format.MinWidth).") }
    if ($Width -le $Height) { $problems.Add('not landscape.') }
    return $problems
}

function Measure-WallpaperFit {
    <#
    .SYNOPSIS
        Lightness, saturation, and detail of an image, their grades, and the
        suggested variant. Returns
        @{ Lightness; Saturation; Detail; Grades; Variant }.
    .PARAMETER Pixels
        RGB bytes, row by row, no padding.
    #>
    param([Parameter(Mandatory)][byte[]]$Pixels, [Parameter(Mandatory)][int]$Width, [Parameter(Mandatory)][int]$Height)
    $n = $Width * $Height
    if ($Pixels.Length -ne $n * 3) { throw "expected $($n * 3) bytes for $Width x $Height, got $($Pixels.Length)" }
    $luma = [double[]]::new($n)
    $sumL = 0.0; $sumS = 0.0
    for ($p = 0; $p -lt $n; $p++) {
        $r = $Pixels[3 * $p]; $g = $Pixels[3 * $p + 1]; $b = $Pixels[3 * $p + 2]
        $y = 0.2126 * $Linear[$r] + 0.7152 * $Linear[$g] + 0.0722 * $Linear[$b]
        # CIE L*: perceived lightness, 0 to 100.
        $f = if ($y -gt 216 / 24389) { [math]::Pow($y, 1 / 3) } else { (24389 / 27 * $y + 16) / 116 }
        $sumL += 116 * $f - 16
        $max = [math]::Max($r, [math]::Max($g, $b))
        $min = [math]::Min($r, [math]::Min($g, $b))
        if ($max -gt 0) { $sumS += ($max - $min) / $max }
        $luma[$p] = 0.2126 * $r + 0.7152 * $g + 0.0722 * $b
    }
    # Detail: mean step in brightness to the right and down neighbors.
    $sumD = 0.0; $steps = 0
    for ($row = 0; $row -lt $Height; $row++) {
        $base = $row * $Width
        for ($col = 0; $col -lt $Width; $col++) {
            $p = $base + $col
            if ($col + 1 -lt $Width) { $sumD += [math]::Abs($luma[$p + 1] - $luma[$p]); $steps++ }
            if ($row + 1 -lt $Height) { $sumD += [math]::Abs($luma[$p + $Width] - $luma[$p]); $steps++ }
        }
    }
    $fit = [ordered]@{
        Lightness  = [math]::Round($sumL / $n, 1)
        Saturation = [math]::Round(100 * $sumS / $n, 1)
        Detail     = if ($steps) { [math]::Round(100 * $sumD / $steps / 255, 2) } else { 0.0 }
    }
    $g = [ordered]@{}
    foreach ($k in $Grades.Keys) { $g[$k] = if ($fit[$k] -gt $Grades[$k].Max) { $Grades[$k].Bad } else { $Grades[$k].Good } }
    $fit['Grades'] = $g
    $fit['Variant'] = Get-WallpaperVariant -Lightness $fit.Lightness
    return $fit
}

function Select-WallpaperCandidate {
    <#
    .SYNOPSIS
        Filters and ranks candidates for a variant. Each candidate has a Fit
        from Measure-WallpaperFit.
    .DESCRIPTION
        For day or night: images suggested for that variant first, then those
        suggested for both. For both: only those. Without -Variant: all. Within
        each group, the calmest first: saturation and detail, each against its
        grade limit.
    #>
    param([Parameter(Mandatory)][AllowEmptyCollection()][object[]]$Candidate, [ValidateSet('day', 'night', 'both')][string]$Variant)
    $calm = { $f = $_.Fit; $f.Saturation / $Grades.Saturation.Max + $f.Detail / $Grades.Detail.Max }
    $kept = if ($Variant) { @($Candidate | Where-Object { $_.Fit.Variant -eq $Variant -or $_.Fit.Variant -eq 'both' }) } else { $Candidate }
    return @($kept | Sort-Object { if ($Variant -and $_.Fit.Variant -ne $Variant) { 1 } else { 0 } }, $calm)
}

# The image a README section credits, and the variant it is marked for.
function Get-SectionFile([string]$Text) { $m = [regex]::Match($Text, '\[`([^`]+\.jpg)`\]'); if ($m.Success) { $m.Groups[1].Value } }
function Get-SectionMark([string]$Text) { $m = [regex]::Match($Text, '(?mi)^\| Variant \| (day|night|both) \|'); if ($m.Success) { $m.Groups[1].Value.ToLowerInvariant() } }

function Read-WallpaperCredit {
    # Each image's credit from wallpapers/README.md, by file name:
    # @{ Title; Group; Mark; Author; AuthorText; License; LicenseUrl; Source; SourceNote; Original; Edits; Note }, without
    # the Markdown. Group is the ## heading it sits under, which is also its pack.
    # Original is the title it had at its source, Edits what adding it changed.
    # Author and Source are the row's first link. AuthorText is the whole row, and
    # SourceNote what follows the link, such as a museum and the license of its photo.
    param([Parameter(Mandatory)][string]$Path)
    $out = [ordered]@{}
    $group = ''
    foreach ($s in [regex]::Split([System.IO.File]::ReadAllText((Join-Path $Path 'README.md')), '(?m)^(?=##+ )')) {
        $heading = [regex]::Match($s, '^(#+) (.+)$', 'Multiline')
        if ($heading.Groups[1].Value -eq '##') { $group = $heading.Groups[2].Value.Trim() }
        $file = Get-SectionFile $s
        if (-not $file) { continue }
        $row = { param($k) [regex]::Match($s, "(?m)^\| $k \| (.*?) \|\s*$").Groups[1].Value }
        # A link's address can hold brackets, as in 'Candlelight_(11622436113).jpg'.
        $link = { param($t) [regex]::Match($t, '^\[(?<text>[^\]]*)\]\((?<url>(?:[^()\s]|\([^()\s]*\))*)\)(?<after>.*)$') }
        $plain = { param($t) [regex]::Replace($t, '\[([^\]]*)\]\(((?:[^()\s]|\([^()\s]*\))*)\)', '$1 ($2)') }
        $license = & $link (& $row 'License')
        $source = & $link (& $row 'Source')
        $author = & $link (& $row 'Author')
        $sourceUrl = $source.Groups['url'].Value
        $titled = [regex]::Match($source.Groups['after'].Value, 'titled "([^"]+)"').Groups[1].Value
        $commons = [regex]::Match($sourceUrl, '/wiki/File:(.+)\.\w+$').Groups[1].Value
        $out[$file] = @{
            Original = $(if ($titled) { $titled } else { [uri]::UnescapeDataString($commons) -replace '_', ' ' })
            Edits = [regex]::Match((& $row 'File'), '\d [\u00D7x] \d+, (.+)$').Groups[1].Value
            Title = $heading.Groups[2].Value.Trim(); Group = $group; Mark = Get-SectionMark $s; Note = & $row 'AI'
            Author = $(if ($author.Success) { $author.Groups['text'].Value } else { & $row 'Author' })
            AuthorText = $(if ($author.Success) { $author.Groups['text'].Value + $author.Groups['after'].Value } else { & $row 'Author' })
            SourceNote = $(if (-not $titled) { (& $plain $source.Groups['after'].Value) -replace '^[,\s]+', '' })
            License = $(if ($license.Success) { $license.Groups['text'].Value } else { & $row 'License' })
            LicenseUrl = $license.Groups['url'].Value; Source = $sourceUrl
        }
    }
    return $out
}

function Test-WallpaperUse {
    <#
    .SYNOPSIS
        A port may show a wallpaper only in a variant the wallpaper is marked
        for, or in either when it is marked both (ADR 0007), and never a
        restricted one (ADR 0020). Checks every
        wallpapers/<name>.jpg and web copy (wallpapers/web/<name>.jpg) a
        port's values.json names, by the mark of its original. Returns a list
        of problems.
    .PARAMETER Values
        values.json as a hashtable: variant key -> { key -> value }.
    #>
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][System.Collections.IDictionary]$Values, [Parameter(Mandatory)][string]$Source)
    $problems = [System.Collections.Generic.List[string]]::new()
    $readmePath = Join-Path $Path 'README.md'
    $readme = if (Test-Path $readmePath) { [System.IO.File]::ReadAllText($readmePath) } else { '' }
    $marks = @{}
    foreach ($s in [regex]::Split($readme, '(?m)^(?=##+ )')) { $n = Get-SectionFile $s; if ($n) { $marks[$n] = Get-SectionMark $s } }
    $credits = if ($readme) { Read-WallpaperCredit -Path $Path } else { @{} }
    foreach ($variant in @($Values.Keys | Sort-Object)) {
        $set = $Values[$variant]
        if ($set -isnot [System.Collections.IDictionary]) { continue }
        foreach ($key in @($set.Keys | Sort-Object)) {
            foreach ($m in [regex]::Matches([string]$set[$key], 'wallpapers/((?:web/)?([^/"''()\s]+\.jpg))')) {
                $n = $m.Groups[1].Value
                $mark = $marks[$m.Groups[2].Value]
                if (-not $mark) { $problems.Add("${Source}: $variant uses $n, which wallpapers/README.md does not mark.") }
                elseif ($mark -ne $variant -and $mark -ne 'both') { $problems.Add("${Source}: $variant uses $n, which wallpapers/README.md marks $mark.") }
                if ($mark -and (Get-WallpaperReuse $credits[$m.Groups[2].Value].License)) { $problems.Add("${Source}: $variant uses $n, whose license ($($credits[$m.Groups[2].Value].License)) keeps it out of pages and screenshots.") }
            }
        }
    }
    return $problems
}

function Test-WallpaperFolder {
    <#
    .SYNOPSIS
        Every wallpaper has a thumbnail and a credit with a variant mark in
        the folder's README, and every web copy (web/<name>.jpg) a wallpaper. A section sits under its group's heading. A pair is one section with a subsection per
        image: one day and one night, listed before the group's single images. Each license
        allows redistribution, and a restricted one (ADR 0020) says so in a
        Reuse row, with a permissions/<name>.md when it is the artist's
        permission. Returns a list of problems. Needs no image library, so CI runs it.
    #>
    param([Parameter(Mandatory)][string]$Path)
    $problems = [System.Collections.Generic.List[string]]::new()
    if (-not (Test-Path $Path)) { return }
    $readmePath = Join-Path $Path 'README.md'
    $readme = if (Test-Path $readmePath) { [System.IO.File]::ReadAllText($readmePath) } else { $problems.Add('wallpapers/README.md does not exist.'); '' }
    $sections = @{}
    $grouped = @{}
    foreach ($block in [regex]::Split($readme, '(?m)^(?=## )')) {
        $group = [regex]::Match($block, '^## (.+)$', 'Multiline').Groups[1].Value.Trim()
        $seenSingle = $false
        foreach ($s in [regex]::Split($block, '(?m)^(?=### )')) {
            $title = [regex]::Match($s, '^### (.+)$', 'Multiline').Groups[1].Value.Trim()
            $parts = @([regex]::Split($s, '(?m)^(?=#### )') | Select-Object -Skip 1)
            if (-not $parts) { $parts = @($s) }
            $images = @(foreach ($part in $parts) { $n = Get-SectionFile $part; if ($n) { $sections[$n] = $part; $grouped[$n] = $group -cin $Groups -and $title; @{ Name = $n; Mark = Get-SectionMark $part } } })
            if ($images.Count -eq 1) { $seenSingle = $true }
            if ($images.Count -gt 1) {
                if ($seenSingle) { $problems.Add("wallpapers/README.md: the $title pair comes after a single image. List pairs first.") }
                $marks = @($images | ForEach-Object { $_.Mark }) | Sort-Object
                if ($images.Count -ne 2 -or ($marks -join ',') -ne 'day,night') { $problems.Add("wallpapers/README.md: the $title pair needs one day and one night image.") }
            }
        }
    }
    $credits = if ($readme) { Read-WallpaperCredit -Path $Path } else { @{} }
    $images = @(Get-ChildItem -Path $Path -File | Where-Object Name -ne 'README.md')
    foreach ($f in $images) {
        $n = $f.Name
        if ($n -notmatch '^[a-z0-9]+(-[a-z0-9]+)*\.jpg$') { $problems.Add("wallpapers/$n is not a <short-name>.jpg file."); continue }
        if (-not (Test-Path (Join-Path $Path 'thumbs' $n))) { $problems.Add("wallpapers/$n has no thumbs/$n.") }
        if (-not $sections.ContainsKey($n)) { $problems.Add("wallpapers/$n has no section in wallpapers/README.md."); continue }
        if (-not $grouped[$n]) { $problems.Add("wallpapers/README.md: the $n section is not a ### section under ## $($Groups -join ', ## ').") }
        foreach ($row in 'Author', 'Source', 'License') {
            if ($sections[$n] -notmatch "(?m)^\| $row \| \S") { $problems.Add("wallpapers/README.md: the $n section has no $row.") }
        }
        $license = $credits[$n].License
        if ($license -and -not (Test-WallpaperLicense $license)) { $problems.Add("wallpapers/README.md: the $n license '$license' does not clearly allow redistribution.") }
        $reuse = Get-WallpaperReuse $license
        if ($reuse -and -not $sections[$n].Contains("| Reuse | $reuse |")) { $problems.Add("wallpapers/README.md: the $n section needs the row '| Reuse | $reuse |'.") }
        if ($license -eq $Permission -and -not (Test-Path (Join-Path $Path 'permissions' "$($f.BaseName).md"))) { $problems.Add("wallpapers/$n is used with permission, but there is no permissions/$($f.BaseName).md.") }
        if (-not (Get-SectionMark $sections[$n])) { $problems.Add("wallpapers/README.md: the $n section has no Variant (day, night, or both).") }
    }
    foreach ($sub in 'thumbs', 'web') {
        $subDir = Join-Path $Path $sub
        if (-not (Test-Path $subDir)) { continue }
        foreach ($t in Get-ChildItem -Path $subDir -File) {
            if (-not (Test-Path (Join-Path $Path $t.Name))) { $problems.Add("wallpapers/$sub/$($t.Name) has no wallpaper.") }
        }
    }
    $permissionDir = Join-Path $Path 'permissions'
    if (Test-Path $permissionDir) {
        foreach ($t in Get-ChildItem -Path $permissionDir -File) {
            if (-not (Test-Path (Join-Path $Path "$($t.BaseName).jpg"))) { $problems.Add("wallpapers/permissions/$($t.Name) has no wallpaper.") }
        }
    }
    foreach ($n in $sections.Keys) {
        if (-not (Test-Path (Join-Path $Path $n))) { $problems.Add("wallpapers/README.md credits $n, which does not exist.") }
    }
    return $problems
}

function Get-WallpaperGroup { return $Groups }

Export-ModuleMember -Function Get-WallpaperGroup, Read-WallpaperCredit, Get-WallpaperCredit, New-WallpaperSection, Get-WallpaperRetryDelay, Get-WallpaperBlock, Test-WallpaperFolder, Test-WallpaperUse, Get-WallpaperRules, Get-WallpaperVariant, Select-WallpaperCandidate, Test-WallpaperLicense, Get-WallpaperReuse, Get-WallpaperLicenseUrl, Test-WallpaperFormat, Measure-WallpaperFit
