#!/usr/bin/env bash
# Inglenook for Xfce Terminal: switches every open window to Inglenook Night.
# Generated from https://github.com/mookeyj79/Inglenook (Ports/xfce-terminal). Do not edit by hand.
#
# Usage: bash night.sh
# Sets the same colors as picking Inglenook Night in Preferences > Colors > Presets.
# The font and every other setting stay.
set -euo pipefail

if ! command -v xfconf-query >/dev/null; then
  echo "xfconf-query is missing. It comes with Xfce Terminal 1.1 or later (package xfconf)." >&2
  exit 1
fi

set_color() { xfconf-query -c xfce4-terminal -p "/$1" -n -t string -s "$2"; }
set_switch() { xfconf-query -c xfce4-terminal -p "/$1" -n -t bool -s "$2"; }

set_color color-foreground '#d1c9bc'
set_color color-background '#1b1917'
set_switch color-background-vary false
set_color color-cursor '#f3a958'
set_color color-cursor-foreground '#12100e'
set_switch color-cursor-use-default false
set_color color-selection '#d1c9bc'
set_color color-selection-background '#463624'
set_switch color-selection-use-default false
set_color color-bold '#d1c9bc'
set_switch color-bold-use-default true
set_switch color-bold-is-bright false
set_switch color-use-theme false
set_color tab-activity-color '#89b3d8'
set_color color-palette '#262321;#d9897e;#91bc88;#bdb377;#89b3d8;#cb9cc6;#72bdbd;#b1aa9e;#8f887f;#ef958a;#9ecd93;#cec37f;#94c4ed;#dfa9d9;#7acfce;#d1c9bc'

echo "Xfce Terminal now has the Inglenook Night colors."
