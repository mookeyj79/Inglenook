#!/usr/bin/env bash
# Starts Kdenlive and gives the window a fixed size.
set -uo pipefail
export LIBGL_ALWAYS_SOFTWARE=1 QT_QPA_PLATFORM=xcb
kdenlive --no-welcome >/tmp/kdenlive.log 2>&1 &
until wid=$(xdotool search --onlyvisible --class kdenlive 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.2; done
sleep 3
xdotool windowsize "$wid" 1280 760
xdotool windowmove "$wid" 160 120
wait
