#!/usr/bin/env bash
# The KDE scene, in Kate: a new session on Kate's welcome view, with no file open, so
# everything on screen is drawn from the color scheme (a document would show Kate's own
# editor color theme instead). Changes no color: the recipe's apply steps picked the scheme.
set -euo pipefail
rc="$HOME/.config/katerc"
mkdir -p "$(dirname "$rc")"
touch "$rc"
cat >> "$rc" <<'RC'

[General]
Startup Session=new
Show welcome view for new window=true
Show Full Path in Title=false
RC
