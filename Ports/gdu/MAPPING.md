# gdu: color mapping

For maintainers. The install guide is [README.md](README.md).

gdu takes each color as a string that tcell's `GetColor` reads: a color name or `#rrggbb`. The values are quoted, because `#` starts a comment in YAML.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `style.header.background-color` | deeper | A bar, recessed like tmux's status line |
| `style.header.text-color` | dim | Supporting text: the key hint |
| `style.footer.background-color` | deeper | As the header |
| `style.footer.text-color` | dim | Labels such as "Total disk usage:" |
| `style.footer.number-color` | text | The totals are the content of the bar. Drawn bold by gdu |
| `style.selected-row.background-color` | accent wash | The row under the cursor: "you are here", as a wash so the row keeps reading |
| `style.selected-row.text-color` | text | Text on a wash meets the floor. Drawn bold by gdu |
| `style.marked.background-color` | tag wash | A marked row is a bookmark, as tmux's `copy-mode-mark-style`. Marks feed delete, but also print and copy, so not the error wash |
| `style.marked.text-color` | text | |
| `style.result-row.number-color` | literal | Sizes and counts are numbers |
| `style.result-row.directory-color` | `ansi.blue` (steel) | `ls` and eza draw folders in ANSI blue, so gdu matches them in an Inglenook terminal |

## Gaps and trade-offs

- Tier 2: gdu exposes the eleven colors above and draws the rest itself.
- **Not configurable, terminal colors:** the size bars (default foreground), symlink names (ANSI cyan, pine), dialog backgrounds (ANSI black, or gray while scanning), the scan-progress red, the "scanning" yellow in preview, and the help text. These come from the terminal's palette, so they match in an Inglenook terminal. The README says so.
- **Not configurable, fixed RGB:** the disk list (`gdu -d`) draws device names in a fixed blue and used sizes in a fixed yellow (`internal/tui/show.go`). The README says so.
- No automatic light and dark switching: one config file.
- **Colors the screenshots cannot show:** the dialogs and the disk list.

## Research

- [gdu configuration options](https://github.com/dundee/gdu/blob/master/configuration.md): every `style.*` key.
- gdu source, v6.0.0: `cmd/gdu/config.go` holds the defaults (a blue header and footer, orange numbers, blue folders); `internal/tui/tui.go` (`apply`, `CreateUI`) shows which widget each key colors; `internal/tui/format.go` and `show.go` show what is drawn with fixed or terminal colors.
- `selected-row` colors came in 2022, `header`, `footer` and `result-row` in v5.30.0 (December 2024), and `marked` in v5.37.0 (August 2026), per the commit history of `cmd/gdu/app/app.go`. So the README asks for 5.37.
- No Catppuccin, Nord, Dracula, Gruvbox or Rosé Pine port for gdu was found. The method follows this repo's other YAML-config CLI ports, such as k9s: a file holding only the theme's section.

## Screenshot recipe

- gdu needs no login or license (MIT, [license](https://github.com/dundee/gdu/blob/master/LICENSE.md)).
- `screenshot.json` installs the pinned v6.0.0 release binary (`gdu_linux_amd64.tgz`, sha256 `a65ac69f50eba435e3a095e1e83a6749e1c90674773c471887050bee9ea21e66` from the release's `sha256sums.txt`).
- **apply** runs Install steps 1 and 2 (a new account has no config).
- The host is the GNOME Terminal port, so the scene uses its font.
- **stage** writes `~/.inglenook-cli`, which opens gdu on a fixed analysis (`build/photograph/scenes/cli/gdu/inglenook.json`, loaded with `gdu -f`), so every take shows the same tree and sizes. One Space marks the top row and moves the cursor down, so the shot shows both the marked and the selected row. Reading a saved analysis instead of scanning stands in for running `gdu` on a folder: not tested by hand.
