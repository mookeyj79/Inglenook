#!/usr/bin/env bash
# OpenCode's part of the CLI/TUI scene, run from its recipe's stage steps. No key and
# no login: OpenCode opens on its home screen in the scene's repo, with no provider
# set, so it never calls a model. Updates and the models fetch are off. The prompt's
# placeholder is picked at random on each start, so the scene types a fixed prompt,
# as a reader would, and never sends it. The settings here are never a color.
set -euo pipefail
cat > ~/.inglenook-cli <<'SH'
export OPENCODE_DISABLE_AUTOUPDATE=1 OPENCODE_DISABLE_MODELS_FETCH=1
(sleep 6; xdotool type --delay 30 'Why is moss darker in Day?') &
exec opencode
SH
