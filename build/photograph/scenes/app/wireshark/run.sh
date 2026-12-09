#!/usr/bin/env bash
# Opens the scene's capture in the variant's profile, with packet 14 (an HTTP GET)
# selected and a display filter that keeps every packet, so the filter entry shows
# its valid state. Checksum checks are on, so the bad checksum gets its rule.
# Qt follows the GTK theme, so the window is in the variant's mode, as the frame is.
set -euo pipefail
case "$INGLENOOK_VARIANT" in day) profile='Inglenook Day' ;; *) profile='Inglenook Night' ;; esac
export QT_QPA_PLATFORMTHEME=gtk3
exec wireshark -C "$profile" -r ~/wireshark-scene/hearth.pcap -g 14 -Y 'frame.len > 0' \
  -o tcp.check_checksum:TRUE \
  -o 'gui.qt.font_name:BlexMono Nerd Font Mono,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1' \
  >/tmp/wireshark.log 2>&1
