#!/usr/bin/env bash
# {{meta.name}} for GNOME Terminal: adds the {{variant.name}} profile.
# Generated from {{meta.repository}} (Ports/gnome-terminal). Do not edit by hand.
#
# Usage: bash install.sh [--shared] [--default]
#   --shared   put the {{variant.name}} colors in the shared {{meta.name}} profile instead.
#              Open tabs that use it change at once. Its font is set only the first time.
#   --default  also make the profile the default
#
# {{variant.key}}.sh is this same script under the name a desktop's switcher runs. It needs no
# option: under that name, --shared is on.
set -euo pipefail

default=false
shared=false
case "${0##*/}" in {{variant.key}}.sh) shared=true ;; esac
for arg in "$@"; do
  case "$arg" in
    --default) default=true ;;
    --shared) shared=true ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

uuid='{{port.uuid}}'
name='{{variant.name}}'
if [ "$shared" = true ]; then
  uuid='{{port.shared_uuid}}'
  name='{{meta.name}}'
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
background-color='{{base}}'
foreground-color='{{text}}'
bold-color-same-as-fg=true
bold-is-bright=false
cursor-colors-set=true
cursor-background-color='{{accent}}'
cursor-foreground-color='{{on_accent}}'
highlight-colors-set=true
highlight-background-color='{{accent|wash}}'
highlight-foreground-color='{{text}}'
palette=['{{ansi.black}}', '{{ansi.red}}', '{{ansi.green}}', '{{ansi.yellow}}', '{{ansi.blue}}', '{{ansi.magenta}}', '{{ansi.cyan}}', '{{ansi.white}}', '{{ansi.bright_black}}', '{{ansi.bright_red}}', '{{ansi.bright_green}}', '{{ansi.bright_yellow}}', '{{ansi.bright_blue}}', '{{ansi.bright_magenta}}', '{{ansi.bright_cyan}}', '{{ansi.bright_white}}']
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
  message="The $name profile now has the {{variant.name}} colors"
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
