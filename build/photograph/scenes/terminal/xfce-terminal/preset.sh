#!/usr/bin/env bash
# Stands in for picking a color preset in Xfce Terminal's Preferences > Colors > Presets.
# Reads every key of the scheme file whose name has "Color" in it, as the Presets menu
# does, and writes it to the xfce4-terminal Xfconf channel. Copies the file's values;
# never picks a color of its own.
# Usage: bash preset.sh <path to .theme>
set -euo pipefail
file=$1
in_scheme=false
while IFS= read -r line; do
  case $line in
    '[Scheme]') in_scheme=true; continue ;;
    '['*) in_scheme=false; continue ;;
    '#'* | '') continue ;;
  esac
  $in_scheme || continue
  key=${line%%=*}
  value=${line#*=}
  case $key in *Color*) ;; *) continue ;; esac
  prop=/$(printf '%s' "$key" | sed -E 's/([A-Z])/-\L\1/g; s/^-//')
  case $value in
    TRUE) xfconf-query -c xfce4-terminal -p "$prop" -n -t bool -s true ;;
    FALSE) xfconf-query -c xfce4-terminal -p "$prop" -n -t bool -s false ;;
    *) xfconf-query -c xfce4-terminal -p "$prop" -n -t string -s "$value" ;;
  esac
done < "$file"
