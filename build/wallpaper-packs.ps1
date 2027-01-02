#requires -Version 7.0
<#
.SYNOPSIS
    Builds the wallpaper packs: each group of wallpapers, in Day and in Night, as
    a Windows .deskthemepack and a Linux archive.

.DESCRIPTION
    A pack's images are the ones under its group's heading in
    wallpapers/README.md that are marked for its variant, or Both. Into _packs/
    (not committed) go, for each pack:

        <pack>.deskthemepack     Windows 10 and 11: a slideshow
        <pack>-linux.tar.gz      Cinnamon and GNOME, with install.sh, uninstall.sh
                                 and slideshow.sh
        <pack>-CREDITS.txt       the credits, to publish beside the .deskthemepack

    Images over 3840 px wide are resized to that and saved again as JPEGs. The
    rest go in byte for byte. Each keeps its credit in its metadata, and the
    originals are not touched. The same images and tools give the same files.

    Needs gcab and GNU tar: sudo apt install gcab

.PARAMETER Overview
    Only rewrite the overview at the top of wallpapers/README.md. Run it after
    adding, moving or renaming a wallpaper. check.ps1 fails when it is stale.

.EXAMPLE
    pwsh build/wallpaper-packs.ps1

.EXAMPLE
    pwsh build/wallpaper-packs.ps1 -Overview
#>
[CmdletBinding()]
param([switch]$Overview)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

foreach ($m in 'Wallpaper', 'WallpaperPack', 'Picture') { Import-Module (Join-Path $PSScriptRoot 'lib' "$m.psm1") -Force }

$RepoRoot     = Split-Path -Parent $PSScriptRoot
$WallpaperDir = Join-Path $RepoRoot 'wallpapers'
$Out          = Join-Path $RepoRoot '_packs'
$MaxWidth     = 3840
$Quality      = 90
$Stamp        = '2020-01-01 00:00:00'   # every packed file's date, so builds repeat

$credits = Read-WallpaperCredit -Path $WallpaperDir
$theme = (Get-Content -Raw (Join-Path $RepoRoot 'palette' 'palette.json') | ConvertFrom-Json).meta.name
$packs = @(Get-WallpaperPack -Credits $credits -Groups (Get-WallpaperGroup) -ThemeName $theme)

if ($Overview) {
    $path = Join-Path $WallpaperDir 'README.md'
    $old = [System.IO.File]::ReadAllText($path)
    $new = Update-WallpaperOverview -Text $old -Packs $packs -Credits $credits
    if ($new -cne $old) { [System.IO.File]::WriteAllText($path, $new, [System.Text.UTF8Encoding]::new($false)) }
    Write-Host "wallpapers/README.md: $(if ($new -cne $old) { 'updated' } else { 'unchanged' })"
    return
}

foreach ($tool in 'gcab', 'tar', 'gzip') {
    if (-not (Get-Command $tool -CommandType Application -ErrorAction SilentlyContinue)) {
        Write-Host "$tool is not installed. On Debian, Ubuntu or Linux Mint: sudo apt install $tool"
        exit 1
    }
}

function Invoke-Tool([string]$Tool, [string[]]$Arguments) {
    & $Tool @Arguments
    if ($LASTEXITCODE) { throw "$Tool failed with exit code $LASTEXITCODE." }
}
function Write-Text([string]$Path, [string]$Text) { [System.IO.File]::WriteAllText($Path, $Text, [System.Text.UTF8Encoding]::new($false)) }

$work = Join-Path ([System.IO.Path]::GetTempPath()) ('inglenook-packs-' + [guid]::NewGuid().ToString('N'))
$images = Join-Path $work 'images'
New-Item -ItemType Directory -Path $images, $Out -Force | Out-Null
$oldZone = $env:TZ

try {
    $env:TZ = 'UTC'   # a CAB stores local time
    Import-ImageSharp
    $resized = @{}
    $reuse = @{}
    foreach ($n in $credits.Keys) {
        $source = Join-Path $WallpaperDir $n
        $copy = Join-Path $images $n
        $reuse[$n] = Get-WallpaperReuse $credits[$n].License
        $size = [SixLabors.ImageSharp.Image]::Identify($source)
        if ($size.Width -le $MaxWidth) { Copy-Item -LiteralPath $source -Destination $copy; continue }
        $img = Read-Image $source
        try {
            $small = Copy-Image $img $MaxWidth
            $enc = [SixLabors.ImageSharp.Formats.Jpeg.JpegEncoder]::new()
            $enc.Quality = $Quality
            [SixLabors.ImageSharp.ImageExtensions]::Save($small, $copy, $enc)
            $resized[$n] = "from $($size.Width) x $($size.Height) to $($small.Width) x $($small.Height)"
            $small.Dispose()
        }
        finally { $img.Dispose() }
        $null = Set-WallpaperCredit @($copy) $credits[$n] (Read-EmbeddedCredit $source)
    }

    # A pack that no longer exists should not linger beside the new ones.
    Get-ChildItem -Path $Out -File | Where-Object Name -match '(\.deskthemepack|-linux\.tar\.gz|-CREDITS\.txt)$' | Remove-Item
    foreach ($p in $packs) {
        $text = New-PackCredits -Pack $p -Credits $credits -Resized $resized -Reuse $reuse
        Write-Text (Join-Path $Out "$($p.Slug)-CREDITS.txt") $text

        $win = Join-Path $work "$($p.Slug)-windows"
        $background = Join-Path $win 'DesktopBackground'
        $lin = Join-Path $work $p.Slug
        New-Item -ItemType Directory -Path $background, (Join-Path $lin 'images') | Out-Null
        foreach ($n in $p.Files) {
            foreach ($to in $background, (Join-Path $lin 'images')) { Copy-Item -LiteralPath (Join-Path $images $n) -Destination $to }
        }

        Write-Text (Join-Path $win "$($p.Slug).theme") (New-PackTheme -Pack $p -Credits $text)
        foreach ($f in Get-ChildItem -Path $win -File -Recurse) { $f.LastWriteTimeUtc = [datetime]::SpecifyKind([datetime]::Parse($Stamp), 'Utc') }
        $cab = Join-Path $Out "$($p.Slug).deskthemepack"
        Push-Location $win
        try { Invoke-Tool 'gcab' (@('--create', $cab, "$($p.Slug).theme") + @($p.Files | ForEach-Object { "DesktopBackground/$_" })) }
        finally { Pop-Location }

        Write-Text (Join-Path $lin 'CREDITS.txt') $text
        Write-Text (Join-Path $lin 'README.txt') (New-PackReadme -Pack $p)
        Write-Text (Join-Path $lin "$($p.Slug).xml") (New-PackBackgroundXml -Pack $p -Credits $credits)
        foreach ($kind in 'install', 'uninstall', 'slideshow') { Write-Text (Join-Path $lin "$kind.sh") (New-PackScript -Pack $p -Kind $kind) }
        $tar = Join-Path $Out "$($p.Slug)-linux.tar.gz"
        Invoke-Tool 'tar' @('--create', '--file', $tar, '--use-compress-program', 'gzip -n', '--format', 'ustar', '--sort', 'name', '--mtime', "$Stamp UTC",
            '--owner', '0', '--group', '0', '--numeric-owner', '--mode', 'u=rwX,go=rX', '--directory', $work, $p.Slug)

        $mb = { param($f) '{0:n1} MB' -f ((Get-Item $f).Length / 1MB) }
        Write-Host ('{0,-34} {1,2} images   Windows {2,8}   Linux {3,8}' -f $p.Name, $p.Files.Count, (& $mb $cab), (& $mb $tar))
    }
    Write-Host "Wrote $($packs.Count) packs to _packs/."
}
finally {
    [Environment]::SetEnvironmentVariable('TZ', $oldZone)
    Remove-Item -Recurse -Force -LiteralPath $work
}
