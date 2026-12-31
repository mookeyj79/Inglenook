# GIMP: color mapping

For maintainers. The install guide is [README.md](README.md).

The port is one GIMP theme folder, `Inglenook` (`{{meta.name}}`), holding one stylesheet per variant, named after the variant's mode: `gimp-light.css` (Day) and `gimp-dark.css` (Night). GIMP picks the file from its **Color scheme** setting, so one theme in the list serves both variants and **System Colors** follows the OS. Each `dist/<variant>/` holds the folder with its one file; copying both into GIMP's `themes/` merges them.

The stylesheet starts from the GTK port's GTK 3 stylesheet (`Ports/gtk/template/.../gtk-3.0/gtk.css`, written for this repo), so GIMP's widgets match the GTK and MATE port, then adds GIMP's own widgets at the end. Each palette color is named once in `@define-color` lines at the top. Nothing else in the file is a color.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| Window and dock background | deep | As in the GTK port: content views sit on base |
| Views: layer, channel, path and brush lists, tree views, text views, `GimpView` previews | base | Where content lives |
| Text | text | |
| Canvas padding (the area around the image, `GimpCanvas`), menu bar, dock tab strips | deeper | The area behind content, title bars |
| Empty-window Wilber (`#gimp-canvas` color) | faint | Decoration that should recede |
| Rulers (`GimpRuler`) | deep, ticks and numbers in dim | Supporting text |
| Status bar, dock and dialog captions | dim | Supporting text |
| Buttons, entries, spin buttons, spin scales, menus, popovers, tooltips | raised | Lifted surfaces and inputs |
| Hovered buttons, rows, menu items, tool buttons | hover | |
| Borders, separators, paned handles, scrollbar sliders | line | |
| Insensitive text, placeholders | faint | |
| Selected layer, channel, path and list rows, text selection | accent wash, text | Selections are a firelight wash |
| Spin scale fill (the value of a slider such as Opacity or Size) | accent wash | It is a value under text, so a wash, as text sits on it |
| Selected tool in the toolbox, checked enum buttons in tool options, checked toggles, check boxes, radio buttons, switches | accent, mark in on_accent | "You are here" |
| Focus rings, focused entry and spin scale borders, caret | accent | |
| Active dock tab underline, scale fill, progress bar | accent | |
| Drop target line in the Layers dock | accent | Where the drop goes |
| Suggested-action button | accent, on_accent | Primary button |
| Destructive-action button | error border and label, error wash on hover | |
| Links | accent; visited links dim | |
| Error, warning, success labels and entries; info bars | error, warning, success; steel, brass, ember washes | |
| Ink tool nib (`GimpBlobEditor`) | text on deep | The nib must read against its box |

## Gaps and trade-offs

- **Tier 2.** GIMP's interface is covered; its color preferences are not. The checkerboard, a custom canvas padding color, guides, grids, the selection outline, and the quick-mask color are set in **Preferences** or **View**, stored in `gimprc`, and a theme cannot reach them.
- **No Middle Gray.** The palette has two variants. With **Middle Gray**, GIMP falls back to `gimp-dark.css`, so Night shows.
- **On top of GIMP's GTK theme.** A GIMP theme's stylesheet is loaded over the GTK theme GIMP bundles (Adwaita on Windows, macOS and the Flatpak). The `*` rule turns off `background-image` and `box-shadow`, so none of Adwaita's gradients or shadows show through. Rare dialogs that use widgets the stylesheet does not name keep Adwaita's shapes, in Inglenook colors where they inherit them.
- **No GIMP style properties.** GIMP's own themes import `../System/gimp.css` for icon sizes and spacing (`-GimpDock-tool-icon-size` and the like). That path resolves only for themes in GIMP's install folder, so this theme leaves them at GIMP's built-in defaults. They carry no color.
- **Font.** GIMP has no interface font setting; it uses the system font. The theme does not set one.
- **Search matches (ADR 0009)**: GIMP has no search-match highlight in its interface, so the port sets none.
- **Named colors not used**: oxblood, ivy, clay, pine, dusk, heather and rosewood. An image editor's chrome has no syntax.
- **Colors the screenshots cannot show:** menus, popovers, tooltips, info bars, hovered and pressed states, check boxes and radio buttons, the destructive button, links, and the error, warning and success colors. The shot shows the image window with the canvas padding, rulers, toolbox with the selected tool, tool options with spin scales and enum buttons, and the Layers dock with a selected row.

## Research

- GIMP's source, at tag `GIMP_3_2_8`: `app/gui/themes.c` reads a theme folder for `gimp-light.css`, `gimp-gray.css`, `gimp-dark.css` or `gimp.css`, picks one by the color scheme with fallbacks, and imports it into `theme.css` with the user's `gimp.css` after it. `themes/Default/` (the shipped theme) shows which GIMP widgets a theme styles: `GimpRuler`, `GimpSpinScale`, `GimpView`, `#gimp-canvas`, `GimpBlobEditor`, the color dialogs and `buttonbox button.radio`. `app/display/gimpdisplayshell-draw.c` paints the canvas padding only when it is not the default mode; the default takes the canvas widget's background. `app/config/gimpguiconfig.c` names the `theme` and `theme-color-scheme` settings the recipe writes.
- Catppuccin has no official GIMP port. The community "Catppuccin-Gimp-Theme" (Hatboxforses) and the "GIMP-3-Themes" collection (bunnywaffle) were studied for method: both copy GIMP's Default theme files whole and change its `@define-color` values. That ties a theme to GIMP's GPL stylesheets and to `../System/gimp.css`, which only resolves inside GIMP's install folder. This port reuses the repo's own GTK 3 stylesheet instead and adds GIMP's widget names. No files from either were reused.
- GIMP's configuration folder per platform comes from the GIMP manual (Running GIMP); the Flatpak keeps `XDG_CONFIG_HOME` at `~/.var/app/org.gimp.GIMP/config`.

## Screenshot recipe

- No login or license: GIMP is free software (GPL 3).
- The recipe installs GIMP's official AppImage (`download.gimp.org`, checked against its SHA256SUMS), extracted, because the Photographer's container cannot run Flatpak. Mint 22.3's own `gimp` package is 2.10, which has a different theme format. The theme files are the same for every GIMP 3.2 build.
- The apply step copies both dist folders into `~/.config/GIMP/3.2/themes/` (the README's copy commands) and writes `theme` and `theme-color-scheme` to `gimprc`, which stands in for picking the theme and color scheme in **Preferences** (**Pick the theme in GIMP** in the README). Not tested by hand.
- The stage step (`build/photograph/scenes/app/gimp/stage.sh`) turns off the welcome dialog, tips and update checks, sizes the single window, and builds a three-layer `porch.xcf` from a repo wallpaper in a batch run, which also fills GIMP's plug-in cache before the shot.
- The stage and launch steps set `BABL_TOLERANCE=0`. babl, GIMP's color library, times several ways to convert a pair of color formats and keeps the fastest (`babl-fish-path.c`), and those ways round differently, so 15 to 17 canvas pixels came out one level apart between takes. At tolerance 0 it uses only exact conversions, or else its slower reference one. The photo is Display P3, so the canvas always needs one.
