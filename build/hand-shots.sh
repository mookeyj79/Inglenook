#!/usr/bin/env bash
# Takes the Day and Night screenshots of a port with a manual recipe, on your own
# Linux Mint Cinnamon desktop: you set up the app, this does the rest.
#
#   bash build/hand-shots.sh <port> [monitor]
#
# monitor is the one to shoot, counted from 0 (the default). Needs flameshot.
#
# For each variant it asks you to switch the app, puts the variant's wallpaper up and
# shoots that one monitor. Your own wallpaper comes back at the end, also after Ctrl-C.
# Both shots replace the port's old ones together, or neither does.
#
# It is not in build/photograph/, because everything there is part of what the
# Photographer's shots are made from: a change to it would put every port out of date.
set -euo pipefail

die() { echo "$*" >&2; exit 1; }

[[ $# -ge 1 && $# -le 2 && $1 != -* ]] || die "Usage: bash build/hand-shots.sh <port> [monitor, from 0]"
port=$1
monitor=${2:-0}
[[ $port =~ ^[a-z0-9][a-z0-9._-]*$ ]] || die "'$port' is not a port name."
[[ $monitor =~ ^[0-9]+$ ]] || die "The monitor is a number, counted from 0, not '$monitor'."

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
dir=$repo/Ports/$port
[[ -f $dir/screenshot.json ]] || die "No port named '$port' with a screenshot.json in Ports/."
for tool in python3 gsettings flameshot; do
  command -v "$tool" >/dev/null || die "This needs $tool. Install it first: sudo apt install $tool"
done

json() { # file, then the keys down to a value; empty if it is not there
  python3 -c '
import json, sys
value = json.load(open(sys.argv[1], encoding="utf-8"))
for key in sys.argv[2:]:
    value = value.get(key, {})
print(value or "")' "$@"
}
variant_field() { # variant, field: from the Photographer's own list, so the two never differ
  sed -nE "s/^ *$1 *= *@\{.*[ {]$2 = '([^']+)'.*/\1/p" "$repo/build/lib/Photographer.psm1"
}

[[ -n $(json "$dir/screenshot.json" manual) ]] ||
  die "The Photographer shoots $port for you: pwsh build/photograph.ps1 -Port $port"
platform=$(json "$dir/screenshot.json" platform)
[[ $platform == linux ]] || die "$port is shot on $platform, and this runs on Linux only. Take its shots by hand there: see \"Screenshots\" in CONTRIBUTING.md."
app=$(json "$dir/port.json" name)
app=${app:-$port}

for variant in day night; do
  wallpaper=$repo/wallpapers/$(variant_field "$variant" Backdrop)
  [[ -f $wallpaper ]] || die "Could not find the $variant wallpaper named in build/lib/Photographer.psm1."
done

# --- The desktop: save what this changes, and always put it back --------------------

background=org.cinnamon.desktop.background
old_uri=$(gsettings get $background picture-uri) || die "Could not read the wallpaper setting. This needs the Cinnamon desktop."
old_options=$(gsettings get $background picture-options)
# A running slideshow would change the wallpaper between the shots.
old_slideshow=$(gsettings get $background.slideshow slideshow-enabled 2>/dev/null || true)
work=$(mktemp -d)

restore() {
  local failed=
  gsettings set $background picture-options "$old_options" || failed=1
  gsettings set $background picture-uri "$old_uri" || failed=1
  if [[ -n $old_slideshow ]]; then gsettings set $background.slideshow slideshow-enabled "$old_slideshow" || failed=1; fi
  rm -rf "$work"
  echo
  if [[ $failed ]]; then echo "Could not restore your wallpaper. It was: $old_uri" >&2; else echo "Your wallpaper is back."; fi
}
trap restore EXIT
trap 'exit 130' INT
trap 'exit 143' TERM HUP

ask() { printf '%s ' "$1"; read -r; }

# --- The scene ----------------------------------------------------------------------

echo "Screenshots of $app, on monitor $monitor."
echo
ask "Quit $app completely if it is open (discard any changes), then press Enter."
echo

# A new folder each time, so the app cannot bring back an old copy of a file.
# It stays after the run, since the app still has it open.
scene=
for own in "$repo"/build/photograph/scenes/*/"$port"/; do
  if [[ -d $own ]]; then
    scene=$(mktemp -d)
    cp -R "$own." "$scene/"
  fi
done
if [[ $scene ]]; then
  files=("$scene"/*)
  if [[ ${#files[@]} -eq 1 && -f ${files[0]} ]] && command -v "$port" >/dev/null; then
    echo "Opening a fresh copy of \"$(basename "${files[0]}")\" in $app."
    "$port" "${files[0]}" </dev/null >/dev/null 2>&1 &
  else
    echo "Open this fresh copy of the scene in $app:"
    printf '  %s\n' "${files[@]}"
  fi
else
  echo "This port has no scene files. Its notes say what to show:"
  echo
  sed -n '/^## Screenshot recipe/,/^## /{/^## /d;p}' "$dir/MAPPING.md" 2>/dev/null || true
fi
echo
echo "Size the window with wallpaper on every side, and keep this terminal off monitor $monitor"
echo "or minimize it after you press Enter. Don't move the window between the shots."
echo "Show nothing personal: no names, accounts, paths or notifications."

# --- The shots ----------------------------------------------------------------------

shoot() {
  local variant=$1 name mode file i
  name=$(json "$repo/palette/palette.json" variants "$variant" name)
  mode=$(variant_field "$variant" Mode)
  file=$work/$variant.png
  echo
  echo "$name: switch $app to it. If $app follows the desktop, switch the desktop to $mode mode."
  ask "Press Enter, then click in $app. The shot is 5 seconds later."
  # After the switch, which may have changed the wallpaper itself.
  if [[ -n $old_slideshow ]]; then gsettings set $background.slideshow slideshow-enabled false; fi
  gsettings set $background picture-options zoom
  gsettings set $background picture-uri "file://$repo/wallpapers/$(variant_field "$variant" Backdrop)"
  flameshot screen -n "$monitor" -d 5000 -p "$file"
  # flameshot can return before the file is whole. A PNG ends with IEND.
  for ((i = 0; i < 40; i++)); do
    if [[ -s $file ]] && tail -c 12 "$file" | grep -aq IEND; then echo "Took $variant.png."; return; fi
    sleep 0.5
  done
  die "flameshot saved no $variant.png. Is there a monitor $monitor? The old shots are unchanged."
}
shoot day
shoot night

if command -v mogrify >/dev/null; then mogrify -strip "$work/day.png" "$work/night.png"; stripped=1; fi
mkdir -p "$dir/screenshots"
mv "$work/day.png" "$work/night.png" "$dir/screenshots/"
echo
echo "Saved day.png and night.png in Ports/$port/screenshots/. Next:"
if [[ -z ${stripped:-} ]]; then echo "  - Remove their metadata: mogrify -strip day.png night.png (ImageMagick)"; fi
echo "  - Look at both at full size."
echo "  - Stamp them: pwsh build/photograph.ps1 -Port $port"
