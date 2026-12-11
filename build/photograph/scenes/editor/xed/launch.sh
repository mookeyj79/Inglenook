#!/usr/bin/env bash
# Opens the editor scene's Contrast.psm1 in xed, then searches it for "Hex". xed
# searches as you type: every match is highlighted and the first one, beside a closing
# bracket on line 7, is selected, so the shot shows the matches, the selection and the
# matching bracket together. The search bar stays open: closing it clears the
# highlighting. The pointer goes back to its corner.
set -euo pipefail
xed ~/Inglenook/build/lib/Contrast.psm1 &
wid=
until [ -n "$wid" ]; do sleep 0.2; wid=$(xdotool search --onlyvisible --class xed 2>/dev/null | tail -1 || true); done
sleep 2
xdotool windowactivate --sync "$wid" 2>/dev/null || true
xdotool windowfocus --sync "$wid" 2>/dev/null || true
# Keys go to the focused window: GTK ignores keys sent to a named window.
xdotool key ctrl+f
sleep 1
xdotool type --delay 80 Hex
sleep 1.5
xdotool mousemove 0 0
wait
