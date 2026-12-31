#!/usr/bin/env bash
# The Bash line editor's part of the CLI/TUI scene, run from its recipe's stage steps.
# The command run.sh starts is an interactive bash whose rcfile is session.sh, run by
# drive.py, which types the keys a reader presses. Each command line but the last is
# left on screen with Ctrl+C, so Readline's highlight stays as drawn. Ctrl+Space is
# typed apart from the text before it: Readline takes text typed ahead as a string,
# and the byte Ctrl+Space sends would end it.
#   a selection: Ctrl+Space (set the mark), Alt+B three times, Ctrl+B, Ctrl+X Ctrl+X
#   a paste, sent as a terminal's bracketed paste
#   the completion list after "ls ", then one after "ls p" with its shared prefix
#   a history search: Ctrl+R and "moss". Last, and left live: Bash 5.3 redraws the plain
#   line when Ctrl+C leaves a search, which would take the highlight off the screen
# VTE_VERSION is unset, so /etc/bash.bashrc does not load VTE's prompt hook, which puts
# the container's random host name in the window title.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
keys="[b'git commit -am \"Darken day moss\"', b'\\x00\\x1bb\\x1bb\\x1bb\\x02\\x18\\x18', b'\\x03',"
keys+=" b'\\x1b[200~sed -i s/0.52/0.5/ palette/palette.json\\x1b[201~', b'\\x03',"
keys+=" b'ls \\t\\t', b'\\x03', b'ls p\\t\\t', b'\\x03', b'\\x12moss']"
printf 'unset VTE_VERSION\nexec python3 %q %q bash --rcfile %q -i\n' "$here/drive.py" "$keys" "$here/session.sh" > ~/.inglenook-cli
