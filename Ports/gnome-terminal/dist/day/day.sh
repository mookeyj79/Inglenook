#!/usr/bin/env bash
# Inglenook for GNOME Terminal: adds the Inglenook Day profile.
# Generated from https://github.com/mookeyj79/Inglenook (Ports/gnome-terminal). Do not edit by hand.
#
# Usage: bash install.sh [--shared] [--default]
#   --shared   put the Inglenook Day colors in the shared Inglenook profile instead.
#              Open tabs that use it change at once. Its font is set only the first time.
#   --default  also make the profile the default
#
# day.sh is this same script under the name a desktop's switcher runs. It needs no
# option: under that name, --shared is on.
set -euo pipefail

default=false
shared=false
case "${0##*/}" in day.sh) shared=true ;; esac
for arg in "$@"; do
  case "$arg" in
    --default) default=true ;;
    --shared) shared=true ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

uuid='1148f1bd-1a79-43a9-ac91-05e14932c4c3'
name='Inglenook Day'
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
background-color='#f1f3ee'
foreground-color='#2d373f'
bold-color-same-as-fg=true
bold-is-bright=false
cursor-colors-set=true
cursor-background-color='#9b5a00'
cursor-foreground-color='#f9fbf8'
highlight-colors-set=true
highlight-background-color='#e3dbc8'
highlight-foreground-color='#2d373f'
palette=['#2d373f', '#a04037', '#407135', '#706416', '#326893', '#844b80', '#017272', '#cfd2cb', '#657178', '#942a23', '#2d6420', '#615602', '#195a88', '#783a73', '#056262', '#f9fbf8']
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
  message="The $name profile now has the Inglenook Day colors"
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
