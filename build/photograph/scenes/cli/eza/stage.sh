#!/usr/bin/env bash
# eza's part of the CLI/TUI scene, run from its recipe's stage steps. The terminal
# draws in the scene's font (font.sh), a Nerd Font, so eza's icons show, with its
# cursor still. The command run.sh starts is an interactive bash
# that plays session.sh: the reader's ~/.bashrc loads, so the theme loads as it does
# for them. VTE_VERSION is unset, so /etc/bash.bashrc does not load VTE's prompt hook,
# which puts the container's random host name in the window title.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
bash "$here/../font.sh"
profile=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
dconf write "/org/gnome/terminal/legacy/profiles:/:$profile/cursor-blink-mode" "'off'"
printf 'unset VTE_VERSION\nexec bash --rcfile %q -i\n' "$here/session.sh" > ~/.inglenook-cli
