#!/usr/bin/env python3
"""Shows the installed cursor theme's own pictures, large, in one window.

A screen grab leaves the mouse cursor out. This asks GDK for each cursor by
name, as any app does, and paints the picture it returns.
"""
import gi

gi.require_version("Gtk", "3.0")
gi.require_version("Gdk", "3.0")
from gi.repository import Gdk, GLib, Gtk  # noqa: E402

CURSORS = [
    ("default", "Arrow"), ("pointer", "Link"), ("text", "Text"), ("crosshair", "Cross"),
    ("grab", "Grab"), ("grabbing", "Grabbing"), ("move", "Move"), ("help", "Help"),
    ("copy", "Copy"), ("alias", "Shortcut"), ("no-drop", "No drop"), ("not-allowed", "Not allowed"),
    ("ew-resize", "Resize"), ("nwse-resize", "Resize corner"), ("zoom-in", "Zoom in"), ("zoom-out", "Zoom out"),
]

GLib.set_prgname("inglenook-cursors")
window = Gtk.Window(title="Mouse cursors")
window.set_default_size(820, 520)
window.set_resizable(False)
window.connect("destroy", Gtk.main_quit)
grid = Gtk.Grid(column_homogeneous=True, row_homogeneous=True, border_width=24, row_spacing=12, column_spacing=12)
window.add(grid)
for i, (name, label) in enumerate(CURSORS):
    cursor = Gdk.Cursor.new_from_name(window.get_display(), name)
    if cursor is None:
        raise SystemExit(f"the cursor theme has no '{name}'")
    surface, _, _ = cursor.get_surface()
    box = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=6, valign=Gtk.Align.CENTER)
    box.add(Gtk.Image.new_from_surface(surface))
    box.add(Gtk.Label(label=label))
    grid.attach(box, i % 4, i // 4, 1, 1)
window.show_all()
Gtk.main()
