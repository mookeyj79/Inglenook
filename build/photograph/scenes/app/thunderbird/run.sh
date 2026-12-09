#!/usr/bin/env bash
# Starts Thunderbird with the scene's profile and gives the window a fixed size.
# No faketime: Thunderbird hangs at start under libfaketime. The message list shows
# every date in full (stage.sh), so the shot does not depend on the clock.
set -uo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export TZ=UTC MOZ_CRASHREPORTER_DISABLE=1 INGLENOOK_TB_STARTUP="$here/startup.js"
thunderbird --profile "$HOME/.thunderbird/inglenook" >/tmp/thunderbird.log 2>&1 &
until wid=$(xdotool search --onlyvisible --class thunderbird 2>/dev/null | tail -1) && [ -n "$wid" ]; do sleep 0.2; done
sleep 4
xdotool windowsize "$wid" 1280 780
xdotool windowmove "$wid" 160 120
sleep 3
wait
