#!/usr/bin/env bash
# {{meta.name}} for GNOME Terminal: removes the {{variant.name}} profile.
# Generated from {{meta.repository}} (Ports/gnome-terminal). Do not edit by hand.
#
# Usage: bash uninstall.sh [--shared]
#   --shared   remove the shared {{meta.name}} profile instead
set -euo pipefail

uuid='{{port.uuid}}'
name='{{variant.name}}'
for arg in "$@"; do
  case "$arg" in
    --shared) uuid='{{port.shared_uuid}}'; name='{{meta.name}}' ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done
base='/org/gnome/terminal/legacy/profiles:'

# If it is the default profile, hand the default back to the first other profile.
list=$(gsettings get org.gnome.Terminal.ProfilesList list)
rest=$(printf '%s' "$list" | sed -e "s/'$uuid'//" -e 's/\[, */[/' -e 's/, *,/,/' -e 's/, *\]/]/')
if [ "$(gsettings get org.gnome.Terminal.ProfilesList default)" = "'$uuid'" ]; then
  first=$(printf '%s' "$rest" | grep -o "'[^']*'" | head -n 1 || true)
  if [ -z "$first" ]; then
    echo "$name is your only profile. Create another profile first, then run this again." >&2
    exit 1
  fi
  gsettings set org.gnome.Terminal.ProfilesList default "$first"
fi

gsettings set org.gnome.Terminal.ProfilesList list "$rest"
dconf reset -f "$base/:$uuid/"
echo "$name is removed."
