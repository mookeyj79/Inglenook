# Personal information that must not reach a port: home folder paths with a
# real user name, email addresses, keys and tokens, and what an image file
# says about who made it, and the scrub that reduces a wallpaper's metadata to
# its credit. It reads text and metadata, never the picture: what
# a screenshot shows is for a person to check (CONTRIBUTING.md, "Keep personal
# information out").

Set-StrictMode -Version Latest

Import-Module (Join-Path $PSScriptRoot 'Placeholders.psm1')

# User names that stand for anybody: the ones guides use, the scenes' own, and the build machines'.
$NobodyNames = @('you', 'user', 'username', 'name', 'yourname', 'me', 'public', 'default', 'inglenook', 'hearth', 'shooter', 'runner')
$HomePath = '(?i)(?:(?<![\w.~-])/(?:home|Users)/|\b[A-Z]:[\\/]+Users[\\/]+)(?<name>[A-Za-z0-9._-]+)'
# Common endings only, so a dotted name after an @ (Wireshark's 'TCP@tcp.flags') is not an address.
$Email = '(?i)(?<![\w.+-])[A-Z0-9._%+-]+@(?<domain>(?:[A-Z0-9-]+\.)+(?:com|net|org|edu|gov|info|io|dev|app|me|xyz|[a-z]{2}))(?![\w-]|\.[a-z])'
# github.io: extension ids such as name@user.github.io, on a domain that takes no mail.
$EmailAllowed = '(?i)^(?:(?:.+\.)?github\.io|(?:.+\.)?example\.(?:com|net|org)|users\.noreply\.github\.com)$'
$EmailNobody = '(?i)^(?:no-?reply@github\.com|git@.+)$'
$Secret = '-----BEGIN [A-Z ]*PRIVATE KEY-----|\bgh[pousr]_[A-Za-z0-9]{30,}|\bgithub_pat_[A-Za-z0-9_]{30,}|\bAKIA[0-9A-Z]{16}\b|\bxox[abeoprs]-[A-Za-z0-9-]{10,}|\bsk-[A-Za-z0-9_-]{30,}'

$XmpHeader = "http://ns.adobe.com/xap/1.0/`0"
$ExifHeader = "Exif`0`0"
$CreditMark = 'x:xmptk="Inglenook credit"'

function Test-Jpeg([byte[]]$Bytes) { return $Bytes.Length -gt 4 -and $Bytes[0] -eq 0xFF -and $Bytes[1] -eq 0xD8 }

function Get-JpegSegment([byte[]]$Bytes) {
    # The segments before the picture data: @{ Marker; Start; Length; Kind }.
    # Kind is 'credit' (written by Set-ImageCredit), 'orientation' (an EXIF
    # block too small to hold anything else), 'private' or 'picture'.
    $i = 2
    while ($i + 4 -le $Bytes.Length -and $Bytes[$i] -eq 0xFF -and $Bytes[$i + 1] -ne 0xDA) {
        $marker = $Bytes[$i + 1]
        if ($marker -eq 0xFF) { $i++; continue }
        $length = 2 + $Bytes[$i + 2] * 256 + $Bytes[$i + 3]
        if ($i + $length -gt $Bytes.Length) { throw 'The JPEG is cut short.' }
        $kind = 'picture'
        # JFIF (E0), the color profile (E2, 'ICC_PROFILE') and Adobe's color transform (EE) decide how
        # the picture looks. Every other application block or comment is about who, when, where and with what.
        $text = [System.Text.Encoding]::Latin1.GetString($Bytes, $i + 4, [Math]::Min(400, $length - 4))
        if ($marker -eq 0xE1) {
            $kind = if ($text.StartsWith($XmpHeader) -and $text.Contains($CreditMark)) { 'credit' } elseif ($text.StartsWith($ExifHeader) -and $length -le 40) { 'orientation' } else { 'private' }
        }
        elseif ($marker -eq 0xFE -or ($marker -ge 0xE3 -and $marker -le 0xEF -and $marker -ne 0xEE) -or ($marker -eq 0xE2 -and -not $text.StartsWith('ICC_PROFILE')) ) { $kind = 'private' }
        @{ Marker = $marker; Start = $i; Length = $length; Kind = $kind }
        $i += $length
    }
}

function Get-ImageMetadata([string]$Path) {
    # Names of the parts of a PNG or JPEG that can hold personal information:
    # text, dates, camera data, location. Not the Photographer's own stamp,
    # nor the credit Set-ImageCredit writes.
    $b = [System.IO.File]::ReadAllBytes($Path)
    if (Test-Jpeg $b) {
        $names = @{ 0xE1 = 'EXIF or XMP'; 0xED = 'IPTC'; 0xFE = 'a comment' }
        foreach ($seg in Get-JpegSegment $b) {
            if ($seg.Kind -eq 'private') { if ($names.ContainsKey([int]$seg.Marker)) { $names[[int]$seg.Marker] } else { 'app data' } }
        }
        return
    }
    $i = 8
    while ($i + 12 -le $b.Length) {
        $length = [int](([uint32]$b[$i] -shl 24) -bor ([uint32]$b[$i + 1] -shl 16) -bor ([uint32]$b[$i + 2] -shl 8) -bor $b[$i + 3])
        $type = [System.Text.Encoding]::ASCII.GetString($b, $i + 4, 4)
        if ($type -cin 'tEXt', 'iTXt', 'zTXt') {
            $keyword = ([System.Text.Encoding]::Latin1.GetString($b, $i + 8, [Math]::Min(80, $length)) -split "`0", 2)[0]
            if (-not ($type -ceq 'tEXt' -and $keyword -ceq 'inglenook')) { "$type '$keyword'" }
        }
        elseif ($type -cin 'eXIf', 'tIME') { $type }
        $i += 12 + $length
    }
}

function New-CreditXmp([string[]]$Author, [string[]]$Notice, [string]$License, [string]$LicenseUrl, [string]$Source) {
    # A small XMP packet with the credit and nothing else.
    $x = { param([string]$t) [System.Security.SecurityElement]::Escape($t) }
    $lines = @("<x:xmpmeta xmlns:x=`"adobe:ns:meta/`" $CreditMark>",
        '<rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"><rdf:Description rdf:about="" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:xmpRights="http://ns.adobe.com/xap/1.0/rights/" xmlns:cc="http://creativecommons.org/ns#">')
    if ($Author) { $lines += '<dc:creator><rdf:Seq>' + (@($Author | ForEach-Object { "<rdf:li>$(& $x $_)</rdf:li>" }) -join '') + '</rdf:Seq></dc:creator>' }
    if ($Notice) { $lines += "<dc:rights><rdf:Alt><rdf:li xml:lang=`"x-default`">$(& $x ($Notice -join '; '))</rdf:li></rdf:Alt></dc:rights>" }
    if ($License) { $lines += "<xmpRights:UsageTerms><rdf:Alt><rdf:li xml:lang=`"x-default`">$(& $x $License)</rdf:li></rdf:Alt></xmpRights:UsageTerms>" }
    if ($LicenseUrl) { $lines += "<cc:license rdf:resource=`"$(& $x $LicenseUrl)`"/>" }
    if ($Source) { $lines += "<xmpRights:WebStatement>$(& $x $Source)</xmpRights:WebStatement>" }
    return (@($lines) + '</rdf:Description></rdf:RDF></x:xmpmeta>') -join "`n"
}

function Get-XmpCredit([string]$Xmp) {
    # The authors and copyright notices an XMP packet already carries.
    $read = {
        param([string]$Tag)
        $m = [regex]::Match($Xmp, "(?s)<dc:$Tag>(.*?)</dc:$Tag>")
        foreach ($li in [regex]::Matches($m.Groups[1].Value, '(?s)<rdf:li[^>]*>(.*?)</rdf:li>')) { [System.Net.WebUtility]::HtmlDecode($li.Groups[1].Value) }
    }
    return @{ Author = @(& $read 'creator'); Notice = @(& $read 'rights' | ForEach-Object { $_ -split '; ' }) }
}

function Set-ImageCredit {
    <#
    .SYNOPSIS
        Replaces everything a JPEG says about itself with its credit: author,
        copyright notice, license and source. Camera data, serial numbers,
        dates, places, contact details, captions and editing history go. The
        picture, its color profile and its orientation are kept byte for
        byte. Returns $true when the file changed.
    .PARAMETER Author
        Names to credit. Repeats and email addresses in them are dropped.
    .PARAMETER Notice
        Copyright notices to keep, such as the ones the file came with.
    #>
    param([Parameter(Mandatory)][string]$Path, [string[]]$Author, [string[]]$Notice, [string]$License, [string]$LicenseUrl, [string]$Source, [int]$Orientation = 1)
    $b = [System.IO.File]::ReadAllBytes($Path)
    if (-not (Test-Jpeg $b)) { throw "$Path is not a JPEG." }
    $clean = { param($List) @($List | ForEach-Object { ([regex]::Replace([string]$_, $Email, '') -replace '[\x00-\x1f]+', ' ' -replace '\(\s*\)|<\s*>', '').Trim(' ', ',', ';') } | Where-Object { $_ } | Select-Object -Unique) }
    $xmp = New-CreditXmp -Author (& $clean $Author) -Notice (& $clean $Notice) -License $License -LicenseUrl $LicenseUrl -Source $Source
    $out = [System.IO.MemoryStream]::new()
    $add = { param([byte]$Marker, [byte[]]$Data) $n = $Data.Length + 2; if ($n -gt 65535) { throw 'The credit is too long.' }; $out.Write([byte[]](0xFF, $Marker, ($n -shr 8), ($n -band 255)), 0, 4); $out.Write($Data, 0, $Data.Length) }
    $out.Write($b, 0, 2)
    $segments = @(Get-JpegSegment $b)
    # JFIF, where there is one, has to stay first.
    $rest = 2
    foreach ($seg in $segments) { if ($seg.Marker -ne 0xE0) { break }; $out.Write($b, $seg.Start, $seg.Length); $rest = $seg.Start + $seg.Length }
    if ($Orientation -in 2..8) { & $add 0xE1 ([byte[]]([System.Text.Encoding]::Latin1.GetBytes($ExifHeader) + @(0x4D, 0x4D, 0, 0x2A, 0, 0, 0, 8, 0, 1, 1, 0x12, 0, 3, 0, 0, 0, 1, 0, $Orientation, 0, 0, 0, 0, 0, 0))) }
    & $add 0xE1 ([byte[]]([System.Text.Encoding]::Latin1.GetBytes($XmpHeader) + [System.Text.UTF8Encoding]::new($false).GetBytes($xmp)))
    foreach ($seg in $segments) { if ($seg.Start -ge $rest -and $seg.Kind -eq 'picture') { $out.Write($b, $seg.Start, $seg.Length) } }
    $end = if ($segments) { $segments[-1].Start + $segments[-1].Length } else { 2 }
    $out.Write($b, $end, $b.Length - $end)
    $new = $out.ToArray()
    if ([System.Linq.Enumerable]::SequenceEqual($new, $b)) { return $false }
    [System.IO.File]::WriteAllBytes($Path, $new)
    return $true
}

function Get-PrivacyProblem {
    <#
    .SYNOPSIS
        Personal information in one file, as messages with a line number where
        there is one. Never repeats the secret or the address it found, so a
        public CI log does not spread it. A line with "inglenook-ignore" is skipped.
    #>
    param([Parameter(Mandatory)][string]$Path)
    if ($Path -match '\.(png|jpe?g)$') {
        $parts = @(Get-ImageMetadata $Path | Select-Object -Unique)
        if ($parts) { "carries metadata ($($parts -join ', ')), which can name you, your device or where you are. For a wallpaper, run: pwsh build/wallpaper.ps1 -Scrub. For any other image, save it without metadata: mogrify -strip <file>" }
        return
    }
    $file = Read-TemplateFile -Path $Path
    if ($file.Binary) { return }
    $n = 0
    foreach ($line in $file.Text -split "`r?`n") {
        $n++
        if ($line -match 'inglenook-ignore') { continue }
        foreach ($m in [regex]::Matches($line, $HomePath)) {
            if ($m.Groups['name'].Value -notin $NobodyNames) { "line $n has a home folder path with a user name. Write ~, `$HOME or %USERPROFILE%, or 'you' for the name"; break }
        }
        foreach ($m in [regex]::Matches($line, $Email)) {
            if ($m.Groups['domain'].Value -notmatch $EmailAllowed -and $m.Value -notmatch $EmailNobody) { "line $n has an email address. Remove it, or use one at example.com"; break }
        }
        if ($line -cmatch $Secret) { "line $n looks like a key or a token. Remove it, and revoke it: it is no longer secret once pushed" }
    }
}

Export-ModuleMember -Function Get-PrivacyProblem, Set-ImageCredit, Get-XmpCredit
