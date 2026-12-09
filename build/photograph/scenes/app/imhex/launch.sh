#!/usr/bin/env bash
# Opens the sample file, then loads the sample pattern once the file is open.
# ImHex ties the pattern to the open file, so a pattern given in the same command
# as the file is lost. A second imhex command hands it to the running one and exits.
# The console ends with how long the run took, which differs every take, so the
# wheel scrolls the console to its top, past that line, and the pointer goes back
# to its corner.
set -euo pipefail
scene=~/imhex-scene
title='^ImHex - sample\.bin$'
imhex --open "$scene/sample.bin" &
until xdotool search --onlyvisible --name "$title" >/dev/null 2>&1; do sleep 0.2; done
sleep 2
imhex --pattern "$scene/sample.hexpat"
sleep 3
# The middle of the console, in the window ImHex places at 0,0 with a fixed size.
xdotool mousemove 1000 720 && sleep 0.5
xdotool click --repeat 30 --delay 30 4
sleep 0.5
xdotool mousemove 0 0
wait
