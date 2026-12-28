#!/usr/bin/env bash
# Meld's part of the app scene, run from its recipe's stage steps. It copies the
# two versions of hearth.py to a folder the user can write to, and sets Meld's
# display options: syntax highlighting, line numbers, FiraCode Nerd Font Mono, a fixed
# window size, and no overview map. No colors: the port under test decides
# every color it can.
set -euo pipefail
scene=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
rm -rf ~/meld-demo
mkdir -p ~/meld-demo/before ~/meld-demo/after
cp "$scene/before/hearth.py" ~/meld-demo/before/hearth.py
cp "$scene/after/hearth.py" ~/meld-demo/after/hearth.py

gsettings set org.gnome.meld highlight-syntax true
gsettings set org.gnome.meld show-line-numbers true
gsettings set org.gnome.meld use-system-font false
gsettings set org.gnome.meld custom-font 'FiraCode Nerd Font Mono 11'
gsettings set org.gnome.meld show-overview-map false
gsettings set org.gnome.meld.WindowState width 1180
gsettings set org.gnome.meld.WindowState height 760
gsettings set org.gnome.meld.WindowState is-maximized false
