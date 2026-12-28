#!/usr/bin/env bash
# xed's part of the editor scene, run from its recipe's stage steps after repo.sh. It sets
# xed's display options: FiraCode Nerd Font Mono, line numbers, the current line, matching brackets,
# search highlighting, the right margin and the overview map, a fixed window size, and no
# side or bottom panel. No colors: the port under test decides every color it can.
set -euo pipefail
e=org.x.editor.preferences.editor
gsettings set $e use-default-font false
gsettings set $e editor-font 'FiraCode Nerd Font Mono 12'
gsettings set $e display-line-numbers true
gsettings set $e highlight-current-line true
gsettings set $e bracket-matching true
gsettings set $e search-highlighting true
gsettings set $e syntax-highlighting true
gsettings set $e display-right-margin true
gsettings set $e right-margin-position 72
gsettings set $e restore-cursor-position false
u=org.x.editor.preferences.ui
gsettings set $u minimap-visible true
gsettings set $u side-panel-visible false
gsettings set $u bottom-panel-visible false
gsettings set $u toolbar-visible true
gsettings set $u statusbar-visible true
gsettings set org.x.editor.state.window size '(1100, 720)'
gsettings set org.x.editor.state.window state 0
