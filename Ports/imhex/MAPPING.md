# ImHex: color mapping

For maintainers. The install guide is [README.md](README.md).

## Layout

One theme file per variant. Day builds on ImHex's built-in **Light** theme and Night on **Dark** (`base` in `values.json`): ImHex loads the base first, then the file's colors over it, so a color the file leaves out keeps the base's value. `image_theme` is the variant's mode, which picks ImHex's light or dark artwork. The file has no `styles`: sizes and rounding come from the base.

Every color is written `#rrggbbFF`, opaque. ImHex reads only that nine-character form. No color carries the `*` prefix, which would let ImHex's **Accent color** setting rotate its hue.

- **Content** (`base`): windows, the hex editor, the pattern editor, plots, the node editor grid, the open tab.
- **Recessed** (`deep`): tab strips, table headers and alternate rows, scrollbar tracks, node title bars.
- **Frame** (`deeper`): the menu bar, title bars, the empty dock area.
- **Raised** (`raised`): buttons, inputs, popups, nodes, the pattern editor's current line.
- **Hover** (`hover`): hovered buttons, rows, tabs and inputs.

## Color mapping

**ImGui** (`colors.imgui`)

| App setting | Color | Why |
|---|---|---|
| `window-background`, `tab-active`, `tab-unfocused-active` | `base` | the open tab joins the content |
| `tab`, `tab-unfocused`, `table-header-background`, `table-row-background-alt`, `scrollbar-background` | `deep` |  |
| `menu-bar-background`, `title-background*`, `docking-empty-background` | `deeper` |  |
| `button`, `frame-background`, `popup-background` | `raised` |  |
| `button-hovered`, `frame-background-hovered`, `frame-background-active`, `header-hovered`, `tab-hovered` | `hover` |  |
| `header`, `header-active`, `button-active`, `text-selected-background`, `docking-preview` | `accent` wash | selected rows and items, pressed buttons, selected text |
| `check-mark`, `slider-grab*`, `nav-highlight`, `nav-windowing-highlight`, `input-text-cursor`, `tab-active-overline`, `text-link`, `drag-drop-target`, `resize-grip-active`, `plot-*-hovered` | `accent` |  |
| `border`, `separator`, `table-border-*`, `tree-lines`, `resize-grip`, `scrollbar-grab` | `line` |  |
| `separator-hovered`, `resize-grip-hovered`, `scrollbar-grab-hovered`, `text-disabled` | `faint` | `text-disabled` also grays out null bytes in the hex editor, hexyl's null color |
| `separator-active`, `scrollbar-grab-active`, `plot-lines` | `dim` | `separator-active` is also the hex editor's segment line and label, which are not "you are here" |
| `plot-histogram` | `info` |  |
| `text` | `text` | also the address column and every byte the hex editor does not color |

Left out, so the base keeps them: `border-shadow`, `child-background`, `table-row-background` and `tab-unfocused-active-overline` (clear in the base), `modal-window-dim-background`, `nav-windowing-background` and `window-shadow` (see-through dims and shadows).

**ImHex** (`colors.imhex`)

| App setting | Color | Why |
|---|---|---|
| `desc-button` | `raised` | the welcome screen's large buttons |
| `desc-button-hovered` | `hover` |  |
| `desc-button-active` | `accent` wash |  |
| `highlight` | `accent` | the drop zone frame and highlighted footer text |
| `advanced-encoding-ascii` | `success` | letters and digits in a custom encoding column; hexyl's printable text |
| `advanced-encoding-single` | `literal` | other one-byte characters; hexyl's other ASCII |
| `advanced-encoding-multi` | `keyword` | one byte that decodes to several characters; hexyl's non-ASCII |
| `advanced-encoding-unknown` | `faint` | the placeholder dot |
| `find-highlight` | `steel` | every match, per ADR 0009. ImHex draws it see-through, so it reads as a wash |
| `pattern-selected` | `accent` | the bytes of the pattern selected in the pattern data list: "you are here" |
| `patches` | `warning` | changed bytes |
| `diff-added`, `diff-removed`, `diff-changed` | `success`, `error`, `warning` |  |
| `logger-debug` | `dim` |  |
| `logger-info`, `logger-warning`, `logger-error`, `logger-fatal` | `info`, `warning`, `error`, `error` |  |
| `toolbar-*` | `steel`, `clay`, `dim`, `moss`, `heather`, `ember`, `brass` | the toolbar icon colors by name: blue, brown, gray, green, purple, red, yellow. Save, undo and redo are blue; open is brown; bookmarks are green |
| `achievement-unlocked` | `ivy` | a badge, no meaning |
| `IEEE-tool-sign`, `IEEE-tool-exp`, `IEEE-tool-mantissa` | `dusk` wash, `pine` wash, `clay` wash | the three fields of the float decoder: three hues apart, none with a state meaning |

Left out: `blur-background` (clear in the base).

**Node editor** (`colors.imnodes`, the data processor)

| App setting | Color | Why |
|---|---|---|
| `grid-background`, `mini-map-canvas` | `base` |  |
| `mini-map-background*` | `deep` |  |
| `node-background`, `mini-map-node-background` | `raised` |  |
| `node-background-hovered`, `node-background-selected`, `title-bar-hovered`, `mini-map-node-background-hovered` | `hover` |  |
| `title-bar` | `deep` |  |
| `title-bar-selected`, `box-selector`, `mini-map-node-background-selected` | `accent` wash |  |
| `box-selector-outline`, `link-hovered`, `link-selected`, `mini-map-link-selected`, `pin-hovered` | `accent` |  |
| `link`, `mini-map-link` | `dim` |  |
| `pin` | `info` |  |
| `grid-line`, `node-outline`, `mini-map-*-outline` | `line` |  |
| `grid-line-primary`, `mini-map-outline-hovered` | `faint` |  |

**Plots** (`colors.implot`)

| App setting | Color | Why |
|---|---|---|
| `plot-bg` | `base` |  |
| `frame-bg` | `deep` |  |
| `legend-bg` | `raised` |  |
| `axis-grid`, `legend-border`, `plot-border` | `line` |  |
| `crosshairs` | `faint` |  |
| `axis-text` | `dim` |  |
| `inlay-text`, `legend-text`, `title-text` | `text` |  |
| `selection` | `accent` |  |

The `auto` colors (series lines, fills, markers, axis backgrounds) are left to ImPlot.

**Pattern editor** (`colors.text-editor`)

| App setting | Color | Why |
|---|---|---|
| `background` | `base` |  |
| `default`, `default-text`, `identifier`, `local-variable`, `function-variable`, `function-parameter`, `pattern-variable`, `template-variable` | `text` | plain identifiers |
| `keyword` | `keyword` |  |
| `known-identifier`, `user-defined-type`, `typedef`, `namespace`, `view` | `type` | built-in types such as `u32`, and the user's own |
| `number` | `literal` |  |
| `string`, `char-literal` | `success` |  |
| `function` | `info` |  |
| `global-variable`, `placed-variable`, `calculated-pointer` | `reference` | placed at an address: references to memory |
| `attribute`, `preprocessor`, `preproc-identifier` | `tag` | `[[attributes]]` and `#pragma` lines are annotations |
| `comment`, `multi-line-comment`, `doc-*`, `line-number`, `preprocessor-deactivated` | `faint` |  |
| `punctuation` | `dim` |  |
| `debug-text` | `dim` |  |
| `cursor` | `accent` |  |
| `selection` | `accent` wash |  |
| `current-line-fill` | `raised` |  |
| `current-line-fill-inactive` | `deep` |  |
| `current-line-edge`, `separator` | `line` |  |
| `error-text`, `unknown-identifier` | `error` |  |
| `error-marker`, `breakpoint` | `error` wash |  |
| `warning-text` | `warning` |  |

## Gaps and trade-offs

- **Hex selection**: the selection color in the hex editor is the setting `hex.builtin.setting.hex_editor.highlight_color` (default see-through blue-violet), not a theme color. A theme cannot set it, and a README step would need a raw value. Tier 2 for this reason.
- **See-through highlights**: the hex editor takes the alpha of every byte background from that selection setting (`HexEditor::applySelectionColor`), so `find-highlight`, `pattern-selected`, the diff colors and pattern highlights are drawn see-through over `base`. They read as washes, not as the opaque color in the file. This is ImHex's drawing, not the theme's.
- **Pattern colors**: a pattern's own colors in the hex editor and the pattern data list come from the pattern language's palette or the pattern's `[[color]]` attribute. Not themeable.
- **Byte classes**: the hex editor itself colors only null bytes (`text-disabled`, with **Gray out zeros** on). It has no colors for printable, whitespace or other bytes like hexyl. Those hexyl colors show only in the custom encoding column.
- **Current match**: ImHex has one find color for every match, with no separate current match. It is `steel`.
- **Left to the base**: dims and shadows (see-through by design), clear backgrounds, and ImPlot's `auto` series colors.
- **Screenshot coverage**: the scene is a small file in the hex editor with a pattern run on it. It shows the menu bar, toolbar, tabs, the hex editor with grayed nulls and pattern highlights, the pattern editor's syntax, the pattern data table and the data inspector. It does not show find matches, diffs, the data processor, plots, the log, or the custom encoding column.

## Research

- [catppuccin/imhex](https://github.com/catppuccin/imhex) (MIT): one JSON file per flavor in the `themes` folder, picked in **Extras** > **Settings** > **Interface** > **Color theme**; also in ImHex's Content Store. It sets every color key and uses half-alpha colors for buttons and headers, which this port does not. Method only.
- ImHex 1.38.1 source: `theme_manager.cpp` loads `base` first and then the file's colors; a color must be `#RRGGBBAA` (nine characters), and a leading `*` marks it for the accent hue setting. `addTheme` needs `name` and `colors`.
- The key list is the built-in `dark.json` and `light.json` of the 1.38.1 tag (the same keys, `light.json` missing only `text-editor.identifier`).
- `hex_editor.cpp`: zeros use `ImGuiCol_TextDisabled`; the segment separator uses `ImGuiCol_SeparatorActive`; byte backgrounds take the selection setting's alpha. The custom encoding column uses the four `advanced-encoding-*` colors, plus `toolbar-blue` for a case none of them covers.
- `default_paths.cpp`: data folders are `%LOCALAPPDATA%\imhex` (Windows, or the executable's folder when portable), `~/Library/Application Support/imhex` (macOS), and `$XDG_DATA_HOME/imhex` plus `$XDG_DATA_DIRS` (Linux). Themes are in their `themes` subfolder.

## Screenshot recipe

- ImHex needs no login or license: it is GPL-2.0 ([LICENSE](https://github.com/WerWolv/ImHex/blob/master/LICENSE)). Its first-run questions (network use, crash reports, the tutorial) are skipped by a known `prev_launch_version` in `settings.json`, with the window restored to a fixed place and size, and with network use, crash reports, tips and achievement popups off.
- The recipe uses the official AppImage, extracted and pinned by version and sha256. The release's `.deb` files for Ubuntu need `libmbedtls14`, which Ubuntu 26.04 no longer has.
- The font settings the recipe writes include `antialiased`. Without it, ImHex 1.38.1 reads past the start of a list (`DropDown::getValue` with no value loaded) and sometimes crashes at start. `grayscale` is what it falls back to when it does not crash.
- The scene (`build/photograph/scenes/app/imhex/stage.sh`) writes a small file with null bytes, text, whitespace, control bytes and bytes above 0x7F, and a short pattern for its header. The launch (`launch.sh` there) opens the file, waits for its window, then hands the pattern to the running ImHex with a second `imhex --pattern`: ImHex ties a pattern to the open file, so a pattern given with `--open` is lost. The pattern prints its header bytes to the console, and the launch scrolls the console to its top, because the console's last line is how long the run took, which differs every take and kept the shots from matching. The window is found by its title, `ImHex - sample.bin`: matching the class also matches ImHex's startup splash, which closes.
- ImHex reads its settings from `~/.config/imhex/config/settings.json` on Linux (the `config` subfolder of each config path, `default_paths.hpp`), not `~/.config/imhex/settings.json`.
- Not tested by hand: the recipe copies the theme file into `~/.local/share/imhex/themes/` and writes **Color theme** into `~/.config/imhex/config/settings.json`, standing in for the install steps; it also writes the hex editor and code editor fonts there, standing in for **Set the font**.
