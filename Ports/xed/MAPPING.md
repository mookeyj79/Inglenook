# xed: color mapping

For maintainers. The install guide is [README.md](README.md).

One template, `template/{{variant.slug}}.xml`, builds one GtkSourceView 4 style scheme per variant. It names every color it uses in `<color>` elements, then sets the editor styles, the shared `def:*` syntax styles, and the `diff:*` styles for patch files. xed has no styles of its own: every style it draws is a GtkSourceView one.

## Color mapping

The editor, syntax and diff styles are the same as the [Meld port](../meld/MAPPING.md)'s, so the two ports agree. Change both together.

| App setting | Color | Why |
|---|---|---|
| `text` | text on base | |
| `selection`, `selection-unfocused` | text on accent wash | Selections are a firelight wash |
| `cursor` | accent | |
| `secondary-cursor` | dim | |
| `current-line` (**Highlight the current line**) | raised | |
| `line-numbers` | faint on deep | Metadata on a recessed gutter |
| `current-line-number` | text on raised, bold | Matches `current-line` |
| `right-margin` | line on deep | GtkSourceView draws both translucent; see Gaps |
| `draw-spaces` | faint | |
| `background-pattern` | line | |
| `bracket-match` | text on accent wash, bold | |
| `bracket-mismatch` | error on error wash, bold | |
| `search-match` | text on steel wash | Every match is a steel wash |
| `snippet-focus` | hover | |
| `map-overlay` (the overview map's view box) | unset | See Gaps |
| Syntax (`def:*`) | per the syntax mapping in PHILOSOPHY.md | Identifiers and functions steel, strings moss, numbers clay, keywords and constants heather, types dusk, preprocessor rosewood, comments faint, operators dim |
| `def:net-address`, `def:link-destination` | reference, underlined | |
| `def:link-text` | accent | Links |
| `diff:added-line`, `diff:removed-line`, `diff:changed-line` | success, error, warning | |
| `diff:location` | info | |
| `diff:diff-file` | reference, bold | A path |

## Scheme ids and the Meld port

The schemes keep the ids `inglenook-day` and `inglenook-night`, the same as the Meld port's, and install to xed's own folder, `~/.local/share/xed/styles/` (what xed's **Install scheme** button does), not to `~/.local/share/gtksourceview-4/styles/`, where the Meld port goes.

- The same file names in one folder would overwrite each other, and Meld would lose its `meld:*` styles. Separate folders avoid that.
- xed reads both folders. GtkSourceView 4.8 searches its own user folder first and xed appends its folder last (`xed/xed-app.c`); for two schemes with the same id, the first one found wins (`reload_if_needed` in `gtksourcestyleschememanager.c`). So with both ports installed, xed shows one Inglenook Day and one Inglenook Night, from Meld's files. xed ignores the `meld:*` styles, and every other style is the same, so nothing changes on screen.
- Distinct ids (`inglenook-xed-day`) would list two schemes with the same name in xed when both ports are installed, which is worse than one entry.

## Gaps and trade-offs

- **The match at the cursor**: xed selects the match it jumps to, and GtkSourceView 4 has no style for the current match, so it is the selection, a firelight wash, not a firelight fill with on_accent text (PHILOSOPHY "Search and matches"). Every other match is a steel wash, as specified.
- **Right margin**: GtkSourceView 4.8 forces the alpha of the `right-margin` colors (40 of 255 for the line, 15 of 255 for the area past it, `RIGHT_MARGIN_LINE_ALPHA` and `RIGHT_MARGIN_OVERLAY_ALPHA` in `gtksourceview.c`). The scheme's colors are solid; what is drawn is a faint tint of deep over base. Meld has the same.
- **Overview map**: `map-overlay` is left unset, as in the Meld port. GtkSourceMap draws any `map-overlay` background as given, which would cover the map text in the view box; without it, it draws the `selection` background at 75% alpha, a translucent firelight wash. The map itself is the scheme's text at a small font.
- The window chrome (menus, toolbar, tabs, search bar, status bar) is GTK's, so the GTK port covers it on Linux. The shots show the stock Adwaita frame.
- **Colors the screenshots cannot show:** the cursor (focus is in the search bar), bracket match and mismatch (GtkSourceView draws no bracket match while text is selected, and the scene's selection is the current search match), `draw-spaces`, `background-pattern`, `snippet-focus`, strings in other languages, links, and the `diff:*` patch styles.

## Research

- [GtkSourceView style scheme reference](https://gnome.pages.gitlab.gnome.org/gtksourceview/gtksourceview5/style-reference.html) (the GtkSourceView 5 page; the version 4 page is gone, and the format is the same): the format, the editor style names and the `def:*` styles.
- xed source at tag [3.8.9](https://github.com/linuxmint/xed/tree/3.8.9), the version Linux Mint 22.3 ships (`master.mint22` is already at 3.9.x): `xed/xed-dirs.c` (the user styles folder is `$XDG_DATA_HOME/xed/styles`), `xed/xed-app.c` (appends it to the default GtkSourceView search path), `xed/xed-settings.c` (the `scheme` key, falling back to `classic`), `xed/xed-preferences-dialog.c` (**Install scheme** copies the file into that folder; **Remove scheme** works only there), `data/org.x.editor.gschema.xml.in` (setting keys), `xed/resources/ui/xed-preferences-dialog.ui` (labels), `data/xed.xml` (xed's own default scheme, for which styles it sets). xed uses GtkSourceView 4 since 2.8; 2.6 and earlier used GtkSourceView 3.
- GtkSourceView [4.8.4](https://gitlab.gnome.org/GNOME/gtksourceview/-/tree/4.8.4) source: `gtksourcestyleschememanager.c` (first id found wins), `gtksourcemap.c` (`map-overlay` and the selection fallback), `gtksourceview.c` (right margin alphas).
- [Catppuccin for xed](https://github.com/catppuccin/xed) (MIT): one GtkSourceView scheme file per flavor, installed with the Preferences **+** button. Taken: one file per variant and the **Install scheme** button as an alternative install. It sets no `map-overlay` either.
- [Dracula for xed](https://github.com/koolhand/dracula-theme-xed): a single GtkSourceView scheme, same method.
- Nord and Gruvbox: no xed port found beyond generic GtkSourceView schemes.

## Screenshot recipe

- xed is free software (GPL-2.0) and needs no login or license.
- `screenshot.json` installs xed from Linux Mint's own repo, which has no snapshots, so the recipe pins the exact version: `3.8.9+zena` (checked with `apt-cache policy xed` in the base image). It also installs Ubuntu's `fonts-ibm-plex`, pinned by the snapshot date.
- **apply** copies both schemes to `~/.local/share/xed/styles/` (Install steps 1 to 3), then sets `scheme` and `prefer-dark-theme` in `org.x.editor.preferences.editor` with gsettings. That stands in for Install steps 5 to 8 in Preferences: not tested by hand.
- **stage** runs the editor scene's shared `repo.sh`, then `build/photograph/scenes/editor/xed/stage.sh`: IBM Plex Mono 12, line numbers, current line, bracket matching, search highlighting, a right margin at column 72, the overview map, no side or bottom panel, and a fixed window size. No color changes.
- **launch** runs `build/photograph/scenes/editor/xed/launch.sh`: it opens the shared `Contrast.psm1` and types "Hex" into the search bar, so every match is highlighted and the first one is selected.
