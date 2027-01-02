# Wallpaper packs: which images each holds, and the text files that go in one. The
# groups and marks in wallpapers/README.md decide what is in a pack (Wallpaper.psm1).
# build/wallpaper-packs.ps1 resizes the images and writes the archives.
#
# Windows: a .deskthemepack is a CAB with a .theme at its root and the images in
# DesktopBackground\. Format:
# https://learn.microsoft.com/en-us/windows/win32/controls/themesfileformat-overview
#
# Linux: Cinnamon reads its background XML only from /usr/share, which needs root. For
# one user it keeps a list of folders (user-folders.lst), so the installer adds the
# pack's folder there. GNOME reads XML from ~/.local/share/gnome-background-properties,
# and takes a relative file name from the XML's own folder.
#   Cinnamon: files/usr/share/cinnamon/cinnamon-settings/modules/cs_backgrounds.py
#   GNOME:    gnome-control-center, panels/background/cc-background-xml.c
#
# slideshow.sh starts the pack's slideshow in Cinnamon. Cinnamon 6.8 moved a slideshow's
# folder into the picture-uri-list key and ignores the older keys, which is all the
# Automatic dark/light themes applet writes (linuxmint/cinnamon-spices-applets#9492).
#   Cinnamon 6.8: src/background/lib/cinnamon-bg-item.c, cinnamon-slideshow/cinnamon-slideshow.py

Set-StrictMode -Version Latest

$SlideMilliseconds = 1800000   # half an hour a picture
$OverviewStart = '<!-- overview: written by build/wallpaper-packs.ps1 -Overview -->'
$OverviewEnd   = '<!-- /overview -->'

function Get-WallpaperPack {
    <#
    .SYNOPSIS
        Every pack that has an image: each group in Day and in Night. An image
        marked Both is in both. Returns @{ Group; Variant; Name; Slug; Folder; Files }.
        Folder is the pack's folder on Linux. Cinnamon's list shows that name and
        cuts it at about 20 characters, so what tells two packs apart comes first.
    .PARAMETER Credits
        Read-WallpaperCredit's result.
    .PARAMETER ThemeName
        The theme's family name, from the palette.
    #>
    param([Parameter(Mandatory)][System.Collections.IDictionary]$Credits, [Parameter(Mandatory)][string[]]$Groups, [Parameter(Mandatory)][string]$ThemeName)
    foreach ($group in $Groups) {
        foreach ($variant in 'Day', 'Night') {
            $files = @($Credits.Keys | Where-Object { $Credits[$_].Group -ceq $group -and $Credits[$_].Mark -in $variant, 'both' })
            if (-not $files) { continue }
            $name = "$ThemeName $group $variant"
            [pscustomobject]@{ Group = $group; Variant = $variant; Name = $name; Slug = $name.ToLowerInvariant() -replace ' ', '-'; Folder = "$variant $group"; Files = $files }
        }
    }
}

function New-PackCredits {
    <#
    .SYNOPSIS
        A pack's CREDITS.txt: for each image its title, author, source, license,
        license link, what was changed, and any limit on reuse.
    .PARAMETER Resized
        File name -> 'from W x H to W x H', for the images that were resized.
    .PARAMETER Reuse
        File name -> what a reader may not do, for restricted images.
    #>
    param([Parameter(Mandatory)]$Pack, [Parameter(Mandatory)][System.Collections.IDictionary]$Credits, [System.Collections.IDictionary]$Resized = @{}, [System.Collections.IDictionary]$Reuse = @{})
    $lines = @($Pack.Name, '', 'Each image keeps its own license, given below. Keep this file with the images when you share them.')
    foreach ($n in $Pack.Files) {
        $c = $Credits[$n]
        $lines += '', $n, "  Title:        $($c.Title)"
        if ($c.Original) { $lines += "  Source title: $($c.Original)" }
        $lines += "  Author:       $($c.AuthorText)", "  Source:       $($c.Source)"
        if ($c.SourceNote) { $lines += "  Source note:  $($c.SourceNote)" }
        $lines += "  License:      $($c.License)"
        $lines += "  License link: $(if ($c.LicenseUrl) { $c.LicenseUrl } else { 'none, see the source page' })"
        $edits = @(($c.Edits -replace '^original picture, ', ''), $(if ($Resized[$n]) { "resized $($Resized[$n]) and saved again as a JPEG" }) | Where-Object { $_ })
        $lines += "  Changes:      $($edits -join '; ')"
        if ($Reuse[$n]) { $lines += "  RESTRICTED:   $($Reuse[$n])" }
        if ($c.Note) { $lines += "  AI:           $($c.Note)" }
    }
    return ($lines -join "`n") + "`n"
}

function New-PackTheme {
    # The .theme file. It names no accent color and no light or dark mode, so it asks
    # Windows to change neither. The credits go in as comments: the
    # documented file types of a .deskthemepack do not include text files.
    param([Parameter(Mandatory)]$Pack, [Parameter(Mandatory)][string]$Credits)
    $lines = @(
        "; $($Pack.Name): a desktop background slideshow for Windows 10 and 11.", '',
        '[Theme]', "DisplayName=$($Pack.Name)", '',
        '[Control Panel\Desktop]', "Wallpaper=DesktopBackground\$($Pack.Files[0])", 'TileWallpaper=0', 'WallpaperStyle=10', 'Pattern=', '',
        '[Slideshow]', "Interval=$SlideMilliseconds", 'Shuffle=1', 'ImagesRootPath=DesktopBackground', '',
        '[VisualStyles]', 'Path=%SystemRoot%\resources\themes\Aero\Aero.msstyles', 'ColorStyle=NormalColor', 'Size=NormalSize', '',
        '[MasterThemeSelector]', 'MTSM=DABJDKT', ''
    )
    $lines += @($Credits.TrimEnd() -split "`n" | ForEach-Object { "; $_".TrimEnd() })
    return ($lines -join "`r`n") + "`r`n"
}

function New-PackBackgroundXml {
    # The list GNOME reads. File names are relative to the folder the XML is
    # installed in, so the same file works in any home folder.
    param([Parameter(Mandatory)]$Pack, [Parameter(Mandatory)][System.Collections.IDictionary]$Credits)
    $x = { param([string]$t) [System.Security.SecurityElement]::Escape($t) }
    $lines = @('<?xml version="1.0" encoding="UTF-8"?>', '<!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">', '<wallpapers>')
    foreach ($n in $Pack.Files) {
        $lines += '  <wallpaper deleted="false">', "    <name>$(& $x $Credits[$n].Title)</name>",
            "    <filename>../backgrounds/$(& $x $Pack.Folder)/$n</filename>", '    <options>zoom</options>', '  </wallpaper>'
    }
    return (($lines + '</wallpapers>') -join "`n") + "`n"
}

$Common = @'
#!/bin/sh
# @WHAT@ @NAME@ for the current user. No root needed.
set -eu
name='@NAME@'
folder='@FOLDER@'
slug='@SLUG@'
data="${XDG_DATA_HOME:-${HOME:?}/.local/share}"
pictures="$data/backgrounds/$folder"
xml="$data/gnome-background-properties/$slug.xml"
folders="${XDG_CONFIG_HOME:-$HOME/.config}/cinnamon/backgrounds/user-folders.lst"
files='@FILES@'

'@

$Install = @'
cd "$(dirname "$0")"
mkdir -p "$pictures" "$(dirname "$xml")"
# The pictures of an earlier version, by the list in the uninstall.sh it left here.
if [ -e "$pictures/uninstall.sh" ]; then
    for f in $(sed -n "s/^files='\(.*\)'\$/\1/p" "$pictures/uninstall.sh"); do rm -f "$pictures/${f##*/}"; done
fi
for f in $files; do cp "images/$f" "$pictures/$f"; done
cp CREDITS.txt slideshow.sh uninstall.sh "$pictures/"
cp "$slug.xml" "$xml"

# Cinnamon lists the folders named in this file. When it is missing, Cinnamon would
# start it with the older list or the Pictures folder, so do the same.
if command -v cinnamon-settings >/dev/null 2>&1 || [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/cinnamon" ]; then
    mkdir -p "$(dirname "$folders")"
    if [ ! -e "$folders" ]; then
        if [ -e "$HOME/.cinnamon/backgrounds/user-folders.lst" ]; then
            cp "$HOME/.cinnamon/backgrounds/user-folders.lst" "$folders"
        else
            (xdg-user-dir PICTURES 2>/dev/null || printf '%s\n' "$HOME/Pictures") > "$folders"
        fi
    fi
    if ! grep -Fqx -- "$pictures" "$folders"; then
        # A list whose last line has no line break would swallow the new one.
        if [ -s "$folders" ] && [ -n "$(tail -c 1 "$folders")" ]; then echo >> "$folders"; fi
        printf '%s\n' "$pictures" >> "$folders"
    fi
fi

echo "Installed $name in $pictures"
echo "Open your desktop's background settings to pick one."
'@

$Uninstall = @'
for f in $files CREDITS.txt slideshow.sh uninstall.sh; do rm -f "${pictures:?}/${f:?}"; done
rm -f "${xml:?}"
if [ -d "$pictures" ] && ! rmdir "$pictures" 2>/dev/null; then
    echo "Kept $pictures: it holds files that are not from this pack."
elif [ -e "$folders" ] && grep -Fqx -- "$pictures" "$folders"; then
    # Written in place, so a linked list stays a link.
    rest="$(grep -Fvx -- "$pictures" "$folders" || true)"
    if [ -n "$rest" ]; then printf '%s\n' "$rest" > "$folders"; else : > "$folders"; fi
fi
echo "Removed $name."
'@

$Slideshow = @'
#!/bin/sh
# Shows @NAME@ as a slideshow on the Cinnamon desktop.
# It works from any folder, and running it again changes nothing.
set -eu
pictures="${XDG_DATA_HOME:-${HOME:?}/.local/share}/backgrounds/@FOLDER@"
fail() { echo "$1" >&2; exit 1; }
[ -d "$pictures" ] || fail "@NAME@ is not installed: there is no $pictures"
keys="$(gsettings list-keys org.cinnamon.desktop.background 2>/dev/null)" || fail "This needs the Cinnamon desktop."

if printf '%s\n' "$keys" | grep -qx picture-uri-list; then
    # Cinnamon 6.8 and later: one entry per monitor. Fit, colors and monitors stay.
    # The system's Python first: one from pyenv, Homebrew or a venv has no gi module.
    python=
    for p in /usr/bin/python3 python3; do
        if "$p" -I -c 'import gi' 2>/dev/null; then python="$p"; break; fi
    done
    [ -n "$python" ] || fail "This needs Python's gi module. On Linux Mint: sudo apt install python3-gi"
    "$python" -I - "directory://$pictures" <<'PYTHON'
import sys
from gi.repository import Gio, GLib

settings = Gio.Settings.new("org.cinnamon.desktop.background")
old = settings.get_value("picture-uri-list")
entries = []
for i in range(old.n_children()):
    entry = old.get_child_value(i)
    pairs = [entry.get_child_value(j) for j in range(entry.n_children())]
    entries.append({p.get_child_value(0).get_string(): p.get_child_value(1).get_variant() for p in pairs})
if not entries:
    entries.append({})
for entry in entries:
    entry["slideshow"] = GLib.Variant("b", True)
    entry["slideshow-source"] = GLib.Variant("s", sys.argv[1])
    # "none" is a plain color with no picture.
    if "picture-options" in entry and entry["picture-options"].get_string() == "none":
        entry["picture-options"] = GLib.Variant("s", "zoom")
new = GLib.Variant("aa{sv}", entries)
if not new.equal(old):
    if not settings.set_value("picture-uri-list", new):
        sys.exit("Cinnamon's background setting is locked.")
    Gio.Settings.sync()
PYTHON
else
    gsettings set org.cinnamon.desktop.background.slideshow image-source "directory://$pictures"
    gsettings set org.cinnamon.desktop.background.slideshow slideshow-enabled true
fi
'@

function New-PackScript {
    # install.sh, uninstall.sh or slideshow.sh. The first two name the pack's own
    # files, so removing it leaves anything else in the folder alone.
    param([Parameter(Mandatory)]$Pack, [Parameter(Mandatory)][ValidateSet('install', 'uninstall', 'slideshow')][string]$Kind)
    $text = switch ($Kind) {
        'install'   { $Common.Replace('@WHAT@', 'Installs') + "`n" + $Install }
        'uninstall' { $Common.Replace('@WHAT@', 'Removes') + "`n" + $Uninstall }
        'slideshow' { $Slideshow }
    }
    $text = $text.Replace('@NAME@', $Pack.Name).Replace('@SLUG@', $Pack.Slug).Replace('@FOLDER@', $Pack.Folder).Replace('@FILES@', ($Pack.Files -join ' '))
    return $text.Replace("`r`n", "`n").TrimEnd() + "`n"
}

function New-PackReadme {
    # The Linux pack's README.txt.
    param([Parameter(Mandatory)]$Pack)
    return @"
$($Pack.Name)

Install, for your user only:

  1. Close the background settings if they are open.
  2. In this folder, run: sh install.sh
  3. Pick a picture:
     Cinnamon: System Settings > Backgrounds, then "$($Pack.Folder)" in the list on the left.
     GNOME:    Settings > Appearance. The pictures are among the backgrounds.
     KDE:      Configure Desktop and Wallpaper > Wallpaper type: Slideshow, then add the folder below.
     Xfce:     Desktop settings > Background > Folder, then choose the folder below.

The pictures go in ~/.local/share/backgrounds/$($Pack.Folder), or in the same place under
XDG_DATA_HOME if you set it. install.sh prints the folder.

On Cinnamon, this starts the pack as a slideshow:

  sh ~/.local/share/backgrounds/"$($Pack.Folder)"/slideshow.sh

Remove: pick another background first, or the desktop can be black after the next
login. Close the settings, then run

  sh ~/.local/share/backgrounds/"$($Pack.Folder)"/uninstall.sh

Credits and licenses are in CREDITS.txt.
"@.Replace("`r`n", "`n") + "`n"
}

function Update-WallpaperOverview {
    <#
    .SYNOPSIS
        The text of wallpapers/README.md with its overview (every image as a
        small linked thumbnail, by group, Day and Night) rewritten from the
        sections below it. It goes before the first group when there is none.
    #>
    param([Parameter(Mandatory)][string]$Text, [Parameter(Mandatory)][AllowEmptyCollection()][object[]]$Packs, [Parameter(Mandatory)][System.Collections.IDictionary]$Credits)
    $lines = @($OverviewStart, '')
    foreach ($group in $Packs | ForEach-Object { $_.Group } | Select-Object -Unique) {
        $lines += "| | [$group](#$($group.ToLowerInvariant() -replace ' ', '-')) |", '|---|---|'
        foreach ($p in $Packs | Where-Object Group -ceq $group) {
            $thumbs = foreach ($n in $p.Files) {
                $title = [System.Security.SecurityElement]::Escape($Credits[$n].Title)
                $anchor = ($Credits[$n].Title.ToLowerInvariant() -replace '[^\p{L}\p{N}\s_-]', '') -replace ' ', '-'
                "<a href=`"#$anchor`"><img src=`"thumbs/$n`" alt=`"$title`" title=`"$title`" width=`"150`"></a>"
            }
            $lines += "| **$($p.Variant)** ($($p.Files.Count)) | $($thumbs -join ' ') |"
        }
        $lines += ''
    }
    $block = (($lines + $OverviewEnd) -join "`n").Replace('$', '$$')
    $old = [regex]::new('(?s)' + [regex]::Escape($OverviewStart) + '.*?' + [regex]::Escape($OverviewEnd))
    if ($old.IsMatch($Text)) { return $old.Replace($Text, $block, 1) }
    return [regex]::new('(?m)^(?=## )').Replace($Text, "$block`n`n", 1)
}

Export-ModuleMember -Function Get-WallpaperPack, New-PackCredits, New-PackTheme, New-PackBackgroundXml, New-PackScript, New-PackReadme, Update-WallpaperOverview
