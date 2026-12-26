#!/usr/bin/env bash
# A home folder with the usual folders, each with its own icon, and two plain ones.
set -euo pipefail
cd ~
mkdir -p Desktop Documents Downloads Music Pictures Public Templates Videos Projects Recipes
xdg-user-dirs-update
touch -d '2026-06-01 09:00' ./*/
# The status bar shows the free space, which differs in every take.
gsettings set org.nemo.window-state start-with-status-bar false
