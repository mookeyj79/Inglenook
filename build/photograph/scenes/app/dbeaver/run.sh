#!/usr/bin/env bash
# Starts DBeaver on the scene's script and gives the window a fixed size. The query is
# not run: the result's status line shows how long it took, which differs on every take.
# The recipe's launch runs it: bash "$INGLENOOK_SCENE/dbeaver/run.sh"
set -uo pipefail
ws="$HOME/.local/share/DBeaverData/workspace6"
# product.config.disable: no first-run Product Configuration wizard (DBeaver 26.3+), which
# would hold the main window back behind a modal dialog.
/opt/dbeaver/dbeaver -nosplash -f "$ws/General/Scripts/Fireside.sql" -vmargs -Dproduct.config.disable=true >/tmp/dbeaver.log 2>&1 &
title='Fireside'
until wid=$(xdotool search --onlyvisible --name "$title" 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.5; done
xdotool windowsize "$wid" 1280 800
xdotool windowmove "$wid" 160 120
wait
