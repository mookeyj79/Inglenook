#!/usr/bin/env bash
# Starts DBeaver on the scene's script, gives the window a fixed size, and runs the query
# with Ctrl+Enter, as a reader would, so the result grid fills.
# The recipe's launch runs it: bash "$INGLENOOK_SCENE/dbeaver/run.sh"
set -uo pipefail
ws="$HOME/.local/share/DBeaverData/workspace6"
/opt/dbeaver/dbeaver -nosplash -f "$ws/General/Scripts/Fireside.sql" >/tmp/dbeaver.log 2>&1 &
title='Fireside\.sql'
until wid=$(xdotool search --onlyvisible --name "$title" 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.5; done
xdotool windowsize "$wid" 1280 800
xdotool windowmove "$wid" 160 120
sleep 8
xdotool windowactivate --sync "$wid"
xdotool key --window "$wid" ctrl+Return
wait
