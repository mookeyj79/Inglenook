#!/usr/bin/env bash
# Inglenook for GNOME Terminal: removes the Inglenook Night profile.
# Generated from https://github.com/mookeyj79/Inglenook (Ports/gnome-terminal). Do not edit by hand.
#
# Usage: bash uninstall.sh [--shared]
#   --shared   remove the shared Inglenook profile instead
set -euo pipefail

uuid='c958d11f-8d00-457c-87bc-7ecb3eea82d3'
name='Inglenook Night'
for arg in "$@"; do
  case "$arg" in
    --shared) uuid='7b0fe11a-2c29-4a88-ab8a-b1ff72da0cf4'; name='Inglenook' ;;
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
