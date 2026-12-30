#!/usr/bin/env bash
# Inglenook for GNOME Terminal: adds the Inglenook Night profile.
# Generated from https://github.com/mookeyj79/Inglenook (Ports/gnome-terminal). Do not edit by hand.
#
# Usage: bash install.sh [--shared] [--default]
#   --shared   put the Inglenook Night colors in the shared Inglenook profile instead.
#              Open tabs that use it change at once. Its font is set only the first time.
#   --default  also make the profile the default
#
# night.sh is this same script under the name a desktop's switcher runs. It needs no
# option: under that name, --shared is on.
set -euo pipefail

default=false
shared=false
case "${0##*/}" in night.sh) shared=true ;; esac
for arg in "$@"; do
  case "$arg" in
    --default) default=true ;;
    --shared) shared=true ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

uuid='c958d11f-8d00-457c-87bc-7ecb3eea82d3'
name='Inglenook Night'
if [ "$shared" = true ]; then
  uuid='7b0fe11a-2c29-4a88-ab8a-b1ff72da0cf4'
  name='Inglenook'
fi
base='/org/gnome/terminal/legacy/profiles:'

list=$(gsettings get org.gnome.Terminal.ProfilesList list)
case "$list" in
  *"'$uuid'"*) listed=true ;;
  *) listed=false ;;
esac

# The name and font. A shared profile that is already there keeps its own.
if [ "$shared" = false ] || [ "$listed" = false ]; then
  dconf load "$base/:$uuid/" <<EOF
[/]
visible-name='$name'
use-system-font=false
font='FiraCode Nerd Font Mono 12'
EOF
fi

# The colors. Running the script again overwrites them.
dconf load "$base/:$uuid/" <<'EOF'
[/]
use-theme-colors=false
background-color='#1b1917'
foreground-color='#d1c9bc'
bold-color-same-as-fg=true
bold-is-bright=false
cursor-colors-set=true
cursor-background-color='#f3a958'
cursor-foreground-color='#12100e'
highlight-colors-set=true
highlight-background-color='#463624'
highlight-foreground-color='#d1c9bc'
palette=['#262321', '#d9897e', '#91bc88', '#bdb377', '#89b3d8', '#cb9cc6', '#72bdbd', '#b1aa9e', '#8f887f', '#ef958a', '#9ecd93', '#cec37f', '#94c4ed', '#dfa9d9', '#7acfce', '#d1c9bc']
EOF

# Add the profile to the list GNOME Terminal shows, once.
case "$list" in
  *"'$uuid'"*) ;;
  '@as []' | '[]') gsettings set org.gnome.Terminal.ProfilesList list "['$uuid']" ;;
  *) gsettings set org.gnome.Terminal.ProfilesList list "${list%]}, '$uuid']" ;;
esac

if [ "$default" = true ]; then
  gsettings set org.gnome.Terminal.ProfilesList default "$uuid"
fi

if [ "$shared" = true ]; then
  message="The $name profile now has the Inglenook Night colors"
else
  message="$name is installed"
fi
if [ "$default" = true ]; then
  echo "$message and is now the default profile."
elif [ "$listed" = true ] && [ "$shared" = true ]; then
  echo "$message."
else
  echo "$message. Pick it in Preferences or run again with --default."
fi
