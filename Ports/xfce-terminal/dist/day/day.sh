#!/usr/bin/env bash
# Inglenook for Xfce Terminal: switches every open window to Inglenook Day.
# Generated from https://github.com/mookeyj79/Inglenook (Ports/xfce-terminal). Do not edit by hand.
#
# Usage: bash day.sh
# Sets the same colors as picking Inglenook Day in Preferences > Colors > Presets.
# The font and every other setting stay.
set -euo pipefail

if ! command -v xfconf-query >/dev/null; then
  echo "xfconf-query is missing. It comes with Xfce Terminal 1.1 or later (package xfconf)." >&2
  exit 1
fi

set_color() { xfconf-query -c xfce4-terminal -p "/$1" -n -t string -s "$2"; }
set_switch() { xfconf-query -c xfce4-terminal -p "/$1" -n -t bool -s "$2"; }

set_color color-foreground '#2d373f'
set_color color-background '#f1f3ee'
set_switch color-background-vary false
set_color color-cursor '#9b5a00'
set_color color-cursor-foreground '#f9fbf8'
set_switch color-cursor-use-default false
set_color color-selection '#2d373f'
set_color color-selection-background '#e3dbc8'
set_switch color-selection-use-default false
set_color color-bold '#2d373f'
set_switch color-bold-use-default true
set_switch color-bold-is-bright false
set_switch color-use-theme false
set_color tab-activity-color '#326893'
set_color color-palette '#2d373f;#a04037;#407135;#706416;#326893;#844b80;#017272;#cfd2cb;#657178;#942a23;#2d6420;#615602;#195a88;#783a73;#056262;#f9fbf8'

echo "Xfce Terminal now has the Inglenook Day colors."
