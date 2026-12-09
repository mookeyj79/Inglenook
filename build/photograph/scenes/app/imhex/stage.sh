#!/usr/bin/env bash
# ImHex's part of the app scene, run from its recipe's stage steps. Writes a small
# file, the same bytes every take, with every kind of byte the hex view shows apart
# (null bytes, text, whitespace, control bytes and bytes above 0x7F), and a short
# pattern that reads its header. Then it answers ImHex's first-run questions in its
# settings file and gives the window a fixed size. No colors: the port under test
# decides every color it can.
set -euo pipefail
scene=~/imhex-scene
mkdir -p "$scene"

python3 - "$scene/sample.bin" <<'PY'
import struct, sys
body = (b"A cabin room in natural light,\twith plants on the sill.\n"
        b"A library by the fire.\r\n")
data = (b"INGL" + struct.pack("<IHH", len(body), 2, 7) + b"\x00" * 4
        + body + bytes(range(1, 9)) + b"\x00" * 8 + bytes(range(0x80, 0x100, 5)))
data += b"\x00" * (-len(data) % 16)
open(sys.argv[1], "wb").write(data)
PY

cat > "$scene/sample.hexpat" <<'PAT'
// A tiny file: a header, then a note.
#pragma endian little
import std.io;
import std.mem;

enum Kind : u16 {
    Text = 1,
    Note = 2
};

struct Header {
    char magic[4];
    u32 length;
    Kind kind;
    u16 version [[comment("Format version")]];
    padding[4];
};

Header header @ 0x00;
char note[header.length] @ sizeof(header);

for (u8 i = 0, i < sizeof(header), i += 1)
    std::print("header byte {:2}: 0x{:02X}", i, std::mem::read_unsigned(i, 1));
PAT

# First run: a known previous version skips the welcome questions, and the
# network, crash report, tip and achievement popups stay off. Merged into whatever
# settings.json the recipe's apply steps wrote.
python3 - ~/.config/imhex/config/settings.json <<'PY'
import json, os, sys
path = sys.argv[1]
os.makedirs(os.path.dirname(path), exist_ok=True)
settings = json.load(open(path)) if os.path.exists(path) else {}
settings.setdefault("hex.builtin.setting.general", {}).update({
    "hex.builtin.setting.general.prev_launch_version": "1.38.1",
    "hex.builtin.setting.general.server_contact": 0,
    "hex.builtin.setting.general.upload_crash_logs": 0,
    "hex.builtin.setting.general.network_interface": False,
    "hex.builtin.setting.general.show_tips": False,
    "hex.builtin.setting.general.save_recent_providers": False,
    "hex.builtin.setting.general.auto_load_patterns": False,
})
settings.setdefault("hex.builtin.setting.interface", {}).update({
    "hex.builtin.setting.interface.achievement_popup": False,
    "hex.builtin.setting.interface.restore_window_pos": True,
    "hex.builtin.setting.interface.window.x": 0,
    "hex.builtin.setting.interface.window.y": 0,
    "hex.builtin.setting.interface.window.width": 1360,
    "hex.builtin.setting.interface.window.height": 860,
    "hex.builtin.setting.interface.window.maximized": 0,
})
json.dump(settings, open(path, "w"), indent=4)
PY
