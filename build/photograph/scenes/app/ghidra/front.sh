#!/usr/bin/env bash
# Keeps the CodeBrowser in front, with the focus in its listing. Ghidra opens its project
# window too, and three things differ from run to run: which window ends up on top, which
# one has the focus, and which panel of the CodeBrowser gets it. The focus shows in the
# title bar, the panel headers and the listing's cursor. One pass is not enough: Ghidra
# can raise the project window again after it is minimized, and minimizing it can leave no
# window focused.
# The recipe's launch runs it: bash "$INGLENOOK_SCENE/ghidra/front.sh"
set -uo pipefail
visible() { xdotool search --onlyvisible --name "$1" 2>/dev/null; }
browser='^CodeBrowser: Scene:/true$'
project='^Ghidra: Scene$'
until [ -n "$(visible "$browser")" ] && [ -n "$(visible "$project")" ]; do sleep 0.2; done
calm=0   # passes in a row with both windows as they should be
while :; do
  for w in $(visible "$project"); do xdotool windowminimize "$w"; calm=0; done
  w=$(visible "$browser" | tail -1)
  if [ -n "$w" ] && [ "$(xdotool getactivewindow 2>/dev/null)" != "$w" ]; then xdotool windowactivate "$w"; calm=0; fi
  calm=$((calm + 1))
  # Once the windows are calm, one click on the listing's header gives the listing the focus
  # and moves nothing in it. Then the pointer goes back to its corner. Never twice in a row:
  # a double click on a header makes that panel fill the window.
  if [ "$calm" = 4 ]; then
    xdotool mousemove --window "$w" 300 65 click 1
    sleep 0.2
    xdotool mousemove 0 0
  fi
  sleep 0.5
done
