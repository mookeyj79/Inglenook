#!/usr/bin/env bash
# The GIMP scene: a photo being edited, in GIMP's single-window mode.
# Run it in a recipe's stage: bash "$INGLENOOK_SCENE/gimp/stage.sh"
#
# It turns off the welcome dialog, tips and update checks, sizes the window, and builds
# ~/gimp-demo/porch.xcf from a repo wallpaper: three layers, the top one selected, one
# hidden, so the Layers dock shows a selected row, a plain row and an off eye.
# The batch run also fills GIMP's plug-in and font caches, so the shot's launch is quick.
# No colors: the port under test decides every color.
set -euo pipefail
cfg=$HOME/.config/GIMP/3.2
mkdir -p "$cfg" "$HOME/gimp-demo"

# gimprc may already hold the theme from the recipe's apply step: add to it, keep that.
# Single-window mode is a sessionrc setting: in gimprc it is a parse error that drops the whole file.
cat >> "$cfg/gimprc" <<'EOF'
(show-welcome-dialog no)
(show-tips no)
(check-updates no)
(restore-session no)
(save-session-info no)
EOF

cat > "$cfg/sessionrc" <<'EOF'
(session-info "toplevel"
    (factory-entry "gimp-single-image-window")
    (position 120 60)
    (size 1360 860))
(hide-docks no)
(single-window-mode yes)
(last-tip-shown 0)
EOF

cat > "$HOME/gimp-demo/make.py" <<'EOF'
import os
from gi.repository import Gimp, Gio
src = os.environ["SCENE_SRC"]
dst = os.environ["SCENE_DST"]
img = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(src))
w, h = img.get_width(), img.get_height()
img.scale(1600, round(h * 1600 / w))
w, h = img.get_width(), img.get_height()
photo = img.get_layers()[0]
photo.set_name("Porch")
grade = photo.copy()
img.insert_layer(grade, None, 0)
grade.set_name("Warm grade")
grade.set_visible(False)
notes = Gimp.Layer.new(img, "Notes", w, h, Gimp.ImageType.RGBA_IMAGE, 100, Gimp.LayerMode.NORMAL)
img.insert_layer(notes, None, 0)
img.set_selected_layers([notes])
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, img, Gio.File.new_for_path(dst), None)
img.delete()
EOF

# babl, GIMP's color library, times several ways to convert each pair of color formats and
# keeps the fastest, and they round differently: a few pixels came out one level apart from
# take to take. At tolerance 0 it uses only exact conversions, else its slow reference one.
# The recipe's launch sets it too.
export BABL_TOLERANCE=0

SCENE_SRC="$PWD/wallpapers/cabin-porch-view.jpg" SCENE_DST="$HOME/gimp-demo/porch.xcf" \
  timeout 300 gimp-console -i --quit --batch-interpreter=python-fu-eval \
  -b "exec(open('$HOME/gimp-demo/make.py').read())" \
  >/tmp/gimp-stage.log 2>&1 || { cat /tmp/gimp-stage.log >&2; exit 1; }
[ -s "$HOME/gimp-demo/porch.xcf" ] || { cat /tmp/gimp-stage.log >&2; echo "stage: porch.xcf was not written" >&2; exit 1; }
