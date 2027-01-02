# Reading, resizing and crediting pictures, for the wallpaper scripts. Pictures are
# read with SixLabors.ImageSharp (Apache 2.0 for open source projects), downloaded
# once from NuGet, checked against a pinned hash, and cached outside the repo.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Privacy.psm1')

$CacheDir          = Join-Path ([System.IO.Path]::GetTempPath()) 'inglenook-wallpapers'
$ImageSharpVersion = '3.2.0'
$ImageSharpSha256  = '60d345f55451db74bbefb3231950c2524c12fe038173b08dabce4a844f22b179'

function Publish-CacheFile([string]$Part, [string]$Path) {
    # Gives a finished download its real name, unless another process (a test shard)
    # got there first. Never Move-Item -Force: it deletes the old file before it
    # moves the new one, and another process can look for it in between.
    try { [System.IO.File]::Move($Part, $Path) }
    catch [System.IO.IOException] {
        if (-not (Test-Path -LiteralPath $Path)) { throw }
        Remove-Item -LiteralPath $Part
    }
}

function Import-ImageSharp {
    if ('SixLabors.ImageSharp.Image' -as [type]) { return }
    $dll = Join-Path $CacheDir "SixLabors.ImageSharp.$ImageSharpVersion.dll"
    if (-not (Test-Path $dll)) {
        # Each process downloads to its own .part file, so two at once (test shards) do not clash.
        $id = 'sixlabors.imagesharp'
        $pkg = Join-Path $CacheDir "$id.$ImageSharpVersion.nupkg"
        New-Item -ItemType Directory -Path $CacheDir -Force | Out-Null
        if (-not (Test-Path $pkg)) {
            Invoke-WebRequest -Uri "https://api.nuget.org/v3-flatcontainer/$id/$ImageSharpVersion/$id.$ImageSharpVersion.nupkg" -OutFile "$pkg.$PID.part"
            Publish-CacheFile "$pkg.$PID.part" $pkg
        }
        $zip = [System.IO.Compression.ZipFile]::OpenRead($pkg)
        try {
            $entry = $zip.GetEntry('lib/net6.0/SixLabors.ImageSharp.dll')
            if (-not $entry) { throw "The ImageSharp package has no lib/net6.0/SixLabors.ImageSharp.dll." }
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, "$dll.$PID.part", $true)
        }
        finally { $zip.Dispose() }
        $hash = (Get-FileHash "$dll.$PID.part" -Algorithm SHA256).Hash.ToLowerInvariant()
        if ($hash -ne $ImageSharpSha256) {
            Remove-Item "$dll.$PID.part"
            throw "SixLabors.ImageSharp.dll has hash $hash, expected $ImageSharpSha256. Not loading it."
        }
        Publish-CacheFile "$dll.$PID.part" $dll
    }
    Add-Type -Path $dll
}

function Read-Image([string]$Path) {
    Import-ImageSharp
    return [SixLabors.ImageSharp.Image]::Load[SixLabors.ImageSharp.PixelFormats.Rgb24]($Path)
}

function Copy-Image($Image, [int]$Width) {
    # A resized copy. Height keeps the aspect ratio.
    $ops = [Action[SixLabors.ImageSharp.Processing.IImageProcessingContext]] {
        param($c)
        [void][SixLabors.ImageSharp.Processing.ResizeExtensions]::Resize($c, $Width, 0)
    }.GetNewClosure()
    return [SixLabors.ImageSharp.Processing.ProcessingExtensions]::Clone($Image, $ops)
}

function Read-EmbeddedCredit([string]$Path) {
    # The authors and copyright notices an image came with, and its orientation.
    # They are attribution, so they stay (a license can require it).
    Import-ImageSharp
    $meta = [SixLabors.ImageSharp.Image]::Identify($Path).Metadata
    $credit = @{ Author = @(); Notice = @(); Orientation = 1 }
    if ($meta.ExifProfile) {
        foreach ($v in $meta.ExifProfile.Values) {
            switch ([string]$v.Tag) {
                'Artist' { $credit.Author += [string]$v.GetValue() }
                'Copyright' { $credit.Notice += [string]$v.GetValue() }
                'Orientation' { $credit.Orientation = [int]$v.GetValue() }
            }
        }
    }
    if ($meta.IptcProfile) {
        foreach ($v in $meta.IptcProfile.Values) {
            switch ([string]$v.Tag) { 'Byline' { $credit.Author += $v.Value } 'Credit' { $credit.Author += $v.Value } 'CopyrightNotice' { $credit.Notice += $v.Value } }
        }
    }
    if ($meta.XmpProfile) {
        $x = Get-XmpCredit ([System.Text.Encoding]::UTF8.GetString($meta.XmpProfile.ToByteArray()))
        $credit.Author += $x.Author; $credit.Notice += $x.Notice
    }
    return $credit
}

function Set-WallpaperCredit([string[]]$Paths, $Credit, $Embedded) {
    # Scrubs a wallpaper and its copies. The recorded credit comes first, then
    # what the file came with. A copy is upright already only if its original is.
    foreach ($p in $Paths) {
        Set-ImageCredit -Path $p -Author (@($Credit.Author) + $Embedded.Author) -Notice $Embedded.Notice -License $Credit.License `
            -LicenseUrl $Credit.LicenseUrl -Source $Credit.Source -Orientation $Embedded.Orientation
    }
}

Export-ModuleMember -Function Import-ImageSharp, Read-Image, Copy-Image, Read-EmbeddedCredit, Set-WallpaperCredit
