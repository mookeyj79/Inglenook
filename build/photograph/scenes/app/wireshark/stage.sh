#!/usr/bin/env bash
# The Wireshark scene: a small fixed capture to open, and a fixed main window.
# Changes no color: the theme was applied by the recipe's apply steps.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p ~/wireshark-scene ~/.config/wireshark
python3 "$here/capture.py" ~/wireshark-scene/hearth.pcap

# Window size and position, and the split between the packet list and the panes below.
cat >> ~/.config/wireshark/recent_common <<'RECENT'
gui.geometry_main_x: 160
gui.geometry_main_y: 90
gui.geometry_main_width: 1280
gui.geometry_main_height: 820
gui.geometry_main_maximized: FALSE
RECENT
# The packet list tall enough for every packet. Pane sizes live in the profile's own recent file.
for profile in ~/.config/wireshark/profiles/*/; do
  printf 'gui.geometry_main_upper_pane: 450\n' > "$profile/recent"
done
