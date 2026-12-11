#!/usr/bin/env bash
# Starts Kate in the Breeze style and gives the window a fixed size.
set -uo pipefail
export QT_QPA_PLATFORM=xcb QT_STYLE_OVERRIDE=Breeze
kate >/tmp/kate.log 2>&1 &
until wid=$(xdotool search --onlyvisible --class kate 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.2; done
sleep 3
xdotool windowsize "$wid" 1280 760
xdotool windowmove "$wid" 160 120
wait
