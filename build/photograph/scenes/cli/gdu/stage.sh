#!/usr/bin/env bash
# gdu's part of the CLI/TUI scene, run from its recipe's stage steps. gdu opens a saved
# analysis (inglenook.json, read with -f) instead of scanning, so every take shows the
# same tree and sizes. One Space marks the top row and moves the cursor to the next, as
# a reader would, so the shot shows a marked row and the selected row.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cat > ~/.inglenook-cli <<SH
(sleep 3; xdotool key space) &
exec gdu -f '$here/inglenook.json'
SH
