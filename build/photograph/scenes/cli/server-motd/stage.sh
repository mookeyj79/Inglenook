#!/usr/bin/env bash
# server-motd's part of the CLI/TUI scene, run from its recipe's stage steps. The
# banner is not a full-screen app, so the scene shows it as a login would, above a
# prompt. Every row comes from something fixed, so each take prints the same thing:
# the updates module reads a staged update-notifier summary (pending is a warning,
# security a critical value, no reboot file is OK), logins finds no sessions in the
# container (a plain value), and Sonarr points at a closed local port (unavailable).
# --width holds the box to one column. The colors come only from the applied file.
set -euo pipefail

scene="$HOME/server-motd-scene"
mkdir -p "$scene"
printf '%s\n' '' '12 updates can be applied immediately.' '3 of these updates are standard security updates.' > "$scene/updates-available"
cat > "$scene/config.toml" <<TOML
title = "media-box"

[[modules]]
kind = "updates"
updates_file = "$scene/updates-available"
reboot_file = "$scene/reboot-required"

[[modules]]
kind = "logins"

[[modules]]
kind = "sonarr"
name = "Sonarr"
url = "http://127.0.0.1:8989"
api_key = "inglenook"
TOML

cat > ~/.inglenook-motd <<SCENE
run='server-motd --config $scene/config.toml --colors $HOME/.config/inglenook/server-motd.toml --width 66'
\$run
printf '%s' "~ \$ "
printf '\\e[?25l'
exec sleep infinity
SCENE
printf 'exec bash ~/.inglenook-motd\n' > ~/.inglenook-cli
