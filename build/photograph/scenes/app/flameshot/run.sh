#!/usr/bin/env bash
# Opens Flameshot's capture screen with a fixed area selected, picks the rectangle
# tool (its button turns the contrast color), and draws one rectangle in the pen color.
set -uo pipefail
flameshot gui --region 760x440+420+250 >/tmp/flameshot.log 2>&1 &
until wid=$(xdotool search --onlyvisible --class flameshot 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.2; done
sleep 2
xdotool windowactivate --sync "$wid" 2>/dev/null || true
xdotool key r
sleep 0.5
xdotool mousemove 560 360 mousedown 1
for x in 620 700 780 860 900; do xdotool mousemove "$x" $((360 + (x - 560) / 2)); sleep 0.05; done
xdotool mouseup 1
sleep 0.5
# The pointer back in the corner, outside the selection, so nothing shows a hover.
xdotool mousemove 0 0
wait
