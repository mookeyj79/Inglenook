#!/usr/bin/env bash
# {{meta.name}} for Xfce Terminal: switches every open window to {{variant.name}}.
# Generated from {{meta.repository}} (Ports/xfce-terminal). Do not edit by hand.
#
# Usage: bash {{variant.key}}.sh
# Sets the same colors as picking {{variant.name}} in Preferences > Colors > Presets.
# The font and every other setting stay.
set -euo pipefail

if ! command -v xfconf-query >/dev/null; then
  echo "xfconf-query is missing. It comes with Xfce Terminal 1.1 or later (package xfconf)." >&2
  exit 1
fi

set_color() { xfconf-query -c xfce4-terminal -p "/$1" -n -t string -s "$2"; }
set_switch() { xfconf-query -c xfce4-terminal -p "/$1" -n -t bool -s "$2"; }

set_color color-foreground '{{text}}'
set_color color-background '{{base}}'
set_switch color-background-vary false
set_color color-cursor '{{accent}}'
set_color color-cursor-foreground '{{on_accent}}'
set_switch color-cursor-use-default false
set_color color-selection '{{text}}'
set_color color-selection-background '{{accent|wash}}'
set_switch color-selection-use-default false
set_color color-bold '{{text}}'
set_switch color-bold-use-default true
set_switch color-bold-is-bright false
set_switch color-use-theme false
set_color tab-activity-color '{{info}}'
set_color color-palette '{{ansi.black}};{{ansi.red}};{{ansi.green}};{{ansi.yellow}};{{ansi.blue}};{{ansi.magenta}};{{ansi.cyan}};{{ansi.white}};{{ansi.bright_black}};{{ansi.bright_red}};{{ansi.bright_green}};{{ansi.bright_yellow}};{{ansi.bright_blue}};{{ansi.bright_magenta}};{{ansi.bright_cyan}};{{ansi.bright_white}}'

echo "Xfce Terminal now has the {{variant.name}} colors."
