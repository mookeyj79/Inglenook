# Qt (qt5ct and qt6ct): color mapping

For maintainers. The install guide is [README.md](README.md).

The port is one color scheme file per variant, `{{variant.name}}.conf`, which qt5ct and qt6ct both read. A scheme is an INI file with a `[ColorScheme]` group and three lists, `active_colors`, `inactive_colors` and `disabled_colors`, one color per `QPalette::ColorRole` in enum order. The files carry all 22 roles, `Accent` (Qt 6.6) included: qt5ct and qt6ct read the first `NColorRoles` entries and ignore the rest, so one file serves Qt 5, Qt 6 before 6.6 and Qt 6.6 and later.

The neutrals follow the GTK port, so a Qt app sits next to a GTK app on the same surfaces.

## Color mapping

| Palette role | Color | Why |
|---|---|---|
| `Window` | deep | The GTK port's window background (`theme_bg_color`) |
| `Base` (views, entries, lists) | base | Where content lives; the GTK port's `theme_base_color` |
| `AlternateBase` (alternating rows) | deep | A recessed neutral beside base, the same step as the window |
| `Button` | raised | Buttons are raised in the GTK port |
| `Light`, `Midlight` | raised | Bevel highlights; solid and flat, the same as the button |
| `Dark`, `Mid`, `Shadow` | line | Bevel and frame edges. No shadows: line, as the GTK port's borders |
| `WindowText`, `Text`, `ButtonText` | text | |
| `BrightText` | text | Text where `WindowText` would be poor; on this palette's surfaces text already meets the floor, so no stronger color is needed |
| `Highlight` (selection) | accent wash | Selections are a firelight wash (PHILOSOPHY.md) |
| `HighlightedText` | text | Text on a wash |
| `Link` | accent | |
| `LinkVisited` | dim | The same as the GTK port |
| `ToolTipBase`, `ToolTipText` | raised, text | Tooltips are raised in the GTK port |
| `PlaceholderText` | faint | Placeholders |
| `Accent` (Qt 6.6 and later) | accent | "You are here" |
| `NoRole` | base | Unused by Qt; a neutral so the list is complete |
| Inactive group | the same as active | The GTK port changes only the window border when a window is unfocused |
| Disabled group: every text role, `Link`, `LinkVisited`, `Accent` | faint | Insensitive text is faint in the GTK port |
| Disabled group: surfaces and `Highlight` | the same as active | |

## Gaps and trade-offs

- **Tier 2.** A color scheme sets the palette only. The Fusion style draws with it, but works out some shades itself: its outlines are the window color darkened, and its focus frame and pressed states are shades of `Highlight` or `Button`. Those shades are not palette colors and the scheme cannot change them. qt5ct and qt6ct can also load a style sheet (`qss`), which could replace them, but it would be a second file to install and a second format to keep up; left out.
- **Progress bars and slider fills use `Highlight`**, so they are the accent wash, not the accent fill the GTK port uses. Fusion has no separate role for them in Qt 5 and in the Qt 6.4 the shot uses (Qt 6.6 adds `Accent`, which the files set to the accent for any style that reads it).
- **Check marks and radio dots** are drawn in `Text` by Fusion, not in the accent as in the GTK port.
- **Named colors not used**: every named color but firelight. A palette has no state or syntax roles.
- **Search matches (ADR 0009)**: a palette has no match role; apps draw their own.
- **Colors the screenshots cannot show:** the shot is qt6ct's own window on its **Appearance** tab, with its preview. Tooltips, the disabled group, link colors, alternate rows and placeholders are not in it.

## Research

- [Catppuccin for qt5ct](https://github.com/catppuccin/qt5ct): one `.conf` per flavor and accent, 22 colors in role order, copied into `~/.config/qt5ct/colors/` or `~/.config/qt6ct/colors/` and picked as a Custom palette. Their `Highlight` is the accent fill with dark text, and their inactive and disabled groups change several surfaces; here the selection stays a wash per PHILOSOPHY.md and the other groups change only text. They recommend a separate style (Darkly) for their look; this port uses Fusion, which ships with Qt.
- qt5ct 1.8 `Qt5CT::loadColorScheme` and qt6ct 0.10 `Qt6CT::loadColorScheme` (Debian sources): both read `[ColorScheme]` with `QSettings` in INI format and take `QColor(string)` for each entry, so `#rrggbb` works. qt5ct needs at least `NColorRoles` entries (or one fewer, then makes the placeholder from text at half alpha, which this port avoids by giving all of them). qt6ct on Qt 6.6 and later fills a missing `Accent` from `Highlight`; this port gives it.
- The `[Appearance]` keys the recipe writes (`style`, `custom_palette`, `color_scheme_path`) are the ones qt6ct's `AppearancePage::writeSettings` writes.
- `QT_QPA_PLATFORMTHEME`: the qt5ct README says `qt5ct` (or `qt6ct` for compatibility), and the qt6ct README says `qt6ct` (or `qt5ct` for compatibility), so one value reaches both tools.

## Screenshot recipe

- The scene kind is `app`: qt6ct's own window brings its content (the **Appearance** tab, with a preview of common widgets), so the port has no scene folder.
- No login or license: qt6ct is free software (BSD), from the Ubuntu archive, pinned by the package date in `build/photograph/pins.json`.
- The recipe writes `~/.config/qt6ct/qt6ct.conf` (Fusion, Custom palette, the variant's scheme) instead of clicking through the **Appearance** tab, and launches qt6ct with `QT_QPA_PLATFORMTHEME=qt6ct` instead of the `~/.profile` line. Not tested by hand. qt5ct is not shot; it reads the same file the same way.
