#!/usr/bin/env bash
# The Flameshot scene: no help text, tray icon, notifications or update checks.
# Changes no color: the theme was applied by the recipe's apply steps.
set -euo pipefail
ini="$HOME/.config/flameshot/flameshot.ini"
mkdir -p "$(dirname "$ini")"
touch "$ini"
# Settings join the [General] section apply wrote.
general='showHelp=false\nshowStartupLaunchMessage=false\nshowDesktopNotification=false\ndisabledTrayIcon=true\ncheckForUpdates=false\nstartupLaunch=false\ndrawThickness=4'
if grep -q '^\[General\]$' "$ini"; then sed -i "s/^\[General\]$/[General]\n$general/" "$ini"
else printf '[General]\n%b\n' "$general" >> "$ini"; fi
