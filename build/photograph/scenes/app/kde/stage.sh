#!/usr/bin/env bash
# The Kdenlive scene: no first-run wizard, no update check.
# Kdenlive runs its setup wizard when kdenliverc has no [version] group or no renderer
# path, so both are written here, pointing at the extracted AppImage's own tools.
# Changes no color: the color scheme was picked by the recipe's apply steps.
set -euo pipefail
rc="$HOME/.config/kdenliverc"
bin=/opt/kdenlive/usr/bin
mkdir -p "$(dirname "$rc")"
touch "$rc"
cat >> "$rc" <<EOF

[version]
version=$INGLENOOK_VERSION

[env]
kdenliverendererpath=$bin/kdenlive_render
ffmpegpath=$bin/ffmpeg
meltpath=$bin/melt
checkForUpdate=false
EOF
