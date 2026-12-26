# X11 cursor files, for ports that ship mouse cursors. A folder of 256-unit SVG
# drawings and a cursors.json becomes one Xcursor file per cursor.
# The format: https://www.x.org/releases/current/doc/man/man3/Xcursor.3.xhtml

Set-StrictMode -Version Latest

$PngModule = Import-Module (Join-Path $PSScriptRoot 'Png.psm1') -PassThru

$XcursorSource = @'
using System;
using System.IO;
public static class InglenookXcursor {
    // One cursor file: every size of every frame, cut from the size's sheet of cells.
    // sheets[s] holds RGBA pixels (16 bits a channel) of width widths[s].
    public static byte[] Build(ushort[][] sheets, int[] widths, int[] sizes, int columns, int[] cells, int hotX, int hotY, int delay) {
        int count = sizes.Length * cells.Length;
        var toc = new MemoryStream(); var body = new MemoryStream();
        var t = new BinaryWriter(toc); var b = new BinaryWriter(body);
        t.Write(0x72756358u); t.Write(16u); t.Write(0x10000u); t.Write((uint)count);
        uint start = (uint)(16 + 12 * count);
        for (int s = 0; s < sizes.Length; s++) {
            int size = sizes[s];
            foreach (int cell in cells) {
                t.Write(0xfffd0002u); t.Write((uint)size); t.Write(start + (uint)body.Position);
                b.Write(36u); b.Write(0xfffd0002u); b.Write((uint)size); b.Write(1u);
                b.Write((uint)size); b.Write((uint)size);
                b.Write((uint)Math.Min(size - 1, (hotX * size + 128) / 256)); b.Write((uint)Math.Min(size - 1, (hotY * size + 128) / 256));
                b.Write(cells.Length > 1 ? (uint)delay : 0u);
                int x0 = cell % columns * size, y0 = cell / columns * size;
                for (int y = 0; y < size; y++) for (int x = 0; x < size; x++) {
                    int i = ((y0 + y) * widths[s] + x0 + x) * 4;
                    uint a = (uint)(sheets[s][i + 3] >> 8);
                    // Xcursor pixels are ARGB with the color multiplied by the alpha.
                    uint r = ((uint)(sheets[s][i] >> 8) * a + 127) / 255, g = ((uint)(sheets[s][i + 1] >> 8) * a + 127) / 255, l = ((uint)(sheets[s][i + 2] >> 8) * a + 127) / 255;
                    b.Write(a << 24 | r << 16 | g << 8 | l);
                }
            }
        }
        body.WriteTo(toc);
        return toc.ToArray();
    }
}
'@

function New-XcursorSet {
    <#
    .SYNOPSIS
        The Xcursor files of a folder of drawings, as name = bytes.
    .DESCRIPTION
        $Dir holds SVG files and cursors.json: "sizes" (pixels), "delay" (ms
        between frames), and "cursors", each a name with "hotspot" ([x, y] in
        256ths of the drawing) and "frames", an SVG file name, or a pattern such
        as wait-*.svg for an animation, its frames in name order.
        $RenderSvg turns SVG text into PNG bytes. All drawings are rendered on
        one sheet per size, so a set takes one render per size, not per frame.
    #>
    param([Parameter(Mandatory)][string]$Dir, [Parameter(Mandatory)][scriptblock]$RenderSvg, [Parameter(Mandatory)][string]$Source)
    $configPath = Join-Path $Dir 'cursors.json'
    if (-not (Test-Path -LiteralPath $configPath)) { throw "${Source}: a .xcursors folder needs a cursors.json." }
    $config = Get-Content -Raw -LiteralPath $configPath | ConvertFrom-Json -AsHashtable
    $svgs = @(Get-ChildItem -LiteralPath $Dir -File -Filter '*.svg' | Sort-Object Name -Culture '')
    $columns = [int][math]::Ceiling([math]::Sqrt([math]::Max(1, $svgs.Count)))
    $cells = [System.Text.StringBuilder]::new()
    for ($i = 0; $i -lt $svgs.Count; $i++) {
        $text = [System.IO.File]::ReadAllText($svgs[$i].FullName)
        $m = [regex]::Match($text, '(?s)<svg\b[^>]*\sviewBox="([^"]+)"[^>]*>(.*)</svg>')
        if (-not $m.Success) { throw "$Source/$($svgs[$i].Name): a cursor drawing needs a viewBox on its <svg> element." }
        # Ids are per file, so two drawings on one sheet never share one.
        $inner = $m.Groups[2].Value -replace '\bid="', "id=`"c$i-" -replace 'url\(#', "url(#c$i-" -replace 'href="#', "href=`"#c$i-"
        $null = $cells.Append("<svg x=`"$(($i % $columns) * 256)`" y=`"$([math]::Floor($i / $columns) * 256)`" width=`"256`" height=`"256`" viewBox=`"$($m.Groups[1].Value)`" fill=`"none`">$inner</svg>")
    }
    $rows = [int][math]::Ceiling($svgs.Count / $columns)
    # The PNG decoder is private to Png.psm1. Exporting it would change that file, which
    # every port's screenshot fingerprint covers, and make them all stale.
    & $PngModule { Import-PngPixels }
    if (-not ('InglenookXcursor' -as [type])) { Add-Type -TypeDefinition $XcursorSource -Language CSharp }
    $sizes = [int[]]$config['sizes']
    $sheets = [ushort[][]]::new($sizes.Count)
    $widths = [int[]]::new($sizes.Count)
    for ($s = 0; $s -lt $sizes.Count; $s++) {
        $sheet = "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"$($columns * $sizes[$s])`" height=`"$($rows * $sizes[$s])`" viewBox=`"0 0 $($columns * 256) $($rows * 256)`">$cells</svg>"
        $w = 0; $h = 0
        $sheets[$s] = [InglenookPngPixels]::Decode([byte[]](& $RenderSvg $sheet), [ref]$w, [ref]$h)
        $widths[$s] = $w
    }
    $files = [ordered]@{}
    foreach ($name in $config['cursors'].Keys) {
        $c = $config['cursors'][$name]
        $frames = [int[]]@(for ($i = 0; $i -lt $svgs.Count; $i++) { if ($svgs[$i].Name -clike $c['frames']) { $i } })
        if (-not $frames.Count) { throw "$Source/cursors.json: '$name' names '$($c['frames'])', and no drawing matches it." }
        $files[$name] = [InglenookXcursor]::Build($sheets, $widths, $sizes, $columns, $frames, $c['hotspot'][0], $c['hotspot'][1], $config['delay'])
    }
    return $files
}

Export-ModuleMember -Function New-XcursorSet
