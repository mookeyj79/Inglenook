# Meld: color mapping

For maintainers. The install guide is [README.md](README.md).

One template, `template/{{variant.slug}}.xml`, builds one GtkSourceView 4 style scheme per variant. It names every color it uses in `<color>` elements, then sets the editor styles, Meld's own `meld:*` styles, the shared `def:*` syntax styles, and the `diff:*` styles for patch files.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `text` | text on base | |
| `selection`, `selection-unfocused` | text on accent wash | Selections are a firelight wash |
| `cursor` | accent | |
| `secondary-cursor` | dim | |
| `current-line` | raised | |
| `line-numbers` | faint on deep | Metadata on a recessed gutter |
| `current-line-number` | text on raised, bold | Matches `current-line` |
| `right-margin` | line on deep | |
| `draw-spaces` | faint | |
| `background-pattern` | line | |
| `bracket-match` | text on accent wash, bold | |
| `bracket-mismatch` | error on error wash, bold | |
| `search-match` | text on steel wash | Every match is a steel wash |
| `snippet-focus` | hover | |
| `meld:insert` | success wash fill, success outline and folder text | Additions |
| `meld:delete` | error wash fill, error outline and folder text | Removals; see Gaps |
| `meld:replace` | warning wash fill, warning outline and folder text | Changes are cautions |
| `meld:conflict`, `meld:error` | error wash fill, error outline and text | |
| `meld:inline` (changed words inside a change block) | line | The palette has one wash strength, so a second, stronger brass wash is not available; line is the closest neutral step that stays readable under text |
| `meld:current-line-highlight` | accent on raised | |
| `meld:current-chunk-highlight` | base, fully transparent (`#rgba(...)` from `{{base\|rgb}}`) | Meld paints this over the current block and, in the gutter, mixes the block color toward white by its alpha. Any solid color would cover the block or turn the gutter white, so it is switched off |
| `meld:overscroll` | deep | |
| `meld:unknown-text`, `meld:dimmed` | faint | |
| `meld:syncpoint-outline` | dim | |
| Syntax (`def:*`) | per the syntax mapping in PHILOSOPHY.md | Identifiers and functions steel, strings moss, numbers clay, keywords and constants heather, types dusk, preprocessor rosewood, comments faint, operators dim |
| `def:net-address`, `def:link-destination` | reference, underlined | |
| `def:link-text` | accent | Links |
| `diff:added-line`, `diff:removed-line`, `diff:changed-line` | success, error, warning | |
| `diff:location` | info | |
| `diff:diff-file` | reference, bold | A path |

## Gaps and trade-offs

- Meld 3.22 draws a deletion with its insert style: `meld/style.py` looks up `meld:insert` for the "delete" tag. Deleted lines therefore show moss, not ember. `meld:delete` is still set, and colors folder comparison text.
- `meld:current-chunk-highlight` is `#rgba(r, g, b, 0)` built from `{{base|rgb}}`, not `{{base|clear}}`: GtkSourceView 4.8 rejects `#rrggbb00` ("could not parse color"), while its `#rgba(...)` form parses (Meld's own schemes use it). So the current change block has no highlight of its own. "You are here" is the cursor and Meld's firelight flash on the block when you jump to it (`meld:current-line-highlight` foreground). A firelight overlay would need a translucent value, which the palette does not have.
- `meld:current-line-highlight` background (raised) is solid and drawn over the block fill on the cursor line. Meld draws it only with **Highlight current line** on, which is off by default and in the shots.
- The minimap overlay (`map-overlay`) is left unset: GtkSourceView draws it over the map with transparency.
- The window chrome is GTK's, so the GTK port covers it on Linux.
- **Colors the screenshots cannot show:** conflicts and `meld:error` (a two-way diff has none), folder comparison text, `meld:current-line-highlight` (flash and current line), bracket match and mismatch, search matches, selection, `meld:syncpoint-outline`, and the `diff:*` patch styles.

## Research

- [GtkSourceView style scheme reference](https://gnome.pages.gitlab.gnome.org/gtksourceview/gtksourceview5/style-reference.html) (the GtkSourceView 5 page; the version 4 page is gone, and the format is the same): the format, the editor style names and the `def:*` styles.
- Meld source at the 3.22 branch: `meld/style.py` for the `meld:*` names and how each is used, `meld/resources/ui/preferences.ui` for the setting labels (**Syntax highlighting color scheme:**, **Prefer dark theme**, **Editor font:**).
- [Meld's own schemes](https://gitlab.gnome.org/GNOME/meld/-/tree/3.22.2/data/styles) (`meld-base`, `meld-dark`): the full list of `meld:*` styles and which attributes each takes. Any style a scheme leaves out falls back to these.
- [Catppuccin for gedit](https://github.com/catppuccin/gedit) (MIT): Catppuccin has no Meld port. Its GtkSourceView scheme sets no `meld:*` styles, so Meld keeps its own diff colors under it. Taken: ship one file per variant, installed by copying to the user styles folder.
- [Dracula for GtkSourceView](https://github.com/dracula/gtksourceview) (MIT): no `meld:*` styles either. [ospalh/dracula-meld](https://github.com/ospalh/dracula-meld) is an empty template repo.
- Nord and Gruvbox: no Meld port found; [xelser/gruvbox-gtksourceview](https://github.com/xelser/gruvbox-gtksourceview) sets no `meld:*` styles.
- [Matcha GTK theme's scheme](https://github.com/vinceliuice/Matcha-gtk-theme/blob/master/src/extra/gtksourceview/matcha.xml) (GPL-3.0): one of the few third-party schemes that sets `meld:*`. Taken: the `#rgba(...)` color form for Meld's overlay styles. Its translucent washes are not used here.

## Screenshot recipe

- Meld is free software (GPL-2.0) and needs no login or license.
- `screenshot.json` installs Ubuntu noble's `meld` package. The version `3.22.2-1` is the noble universe package in the pinned snapshot (checked with `apt-cache policy meld` in the base image).
- **apply** copies both schemes to `~/.local/share/gtksourceview-4/styles/` (Linux install steps 2 and 3), then sets `style-scheme` and `prefer-dark-theme` with gsettings, the commands in Linux install step 5. Picking them in Preferences instead is not tested by hand.
- **stage** runs `build/photograph/scenes/app/meld/stage.sh`: it copies two versions of `hearth.py` (one insert, one delete, two changes) and sets syntax highlighting, line numbers, FiraCode Nerd Font Mono 11, a fixed window size and no overview map. No color changes.
