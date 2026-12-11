# Kitty: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `background` | base | |
| `foreground` | text | |
| `selection_background` | accent wash | Selections are a wash, so the selected text keeps reading |
| `selection_foreground` | text | Text on a wash meets the floor. Kitty's default reverses text and background |
| `cursor` | accent | "You are here" |
| `cursor_text_color` | on_accent | Text on an accent fill |
| `url_color` | accent | Links are the accent (PHILOSOPHY, roles). Kitty underlines a link under the pointer in this color |
| `active_border_color` | accent | The focused window, when a tab is split: "you are here" |
| `inactive_border_color` | line | Borders carry no meaning |
| `bell_border_color` | warning | A bell in a window you are not in: caution, as Xfce Terminal's activity color is information |
| `wayland_titlebar_color`, `macos_titlebar_color` | deeper | Title bars are the most recessed surface |
| `tab_bar_background`, `tab_bar_margin_color` | deeper | The area behind the tabs |
| `active_tab_background`, `active_tab_foreground` | base, text | The current tab joins the terminal below it, as in the VS Code port |
| `inactive_tab_background`, `inactive_tab_foreground` | deeper, dim | Supporting text on the recessed bar |
| `mark1_background`, `mark1_foreground` | steel wash, text | Marks highlight matches of a pattern (`create_marker`): a match is a steel wash (ADR 0009) |
| `mark2_background`, `mark3_background` and their foregrounds | brass wash, heather wash, text | Two more mark kinds, told apart by color. Not matches, so not steel |
| `color0` to `color15` | `ansi.black` to `ansi.bright_white` | ADR 0005 |

Settings Kitty added after 0.32 (`cursor_trail_color`, `window_title_bar_*`, `scrollbar_*`) are left out: Kitty 0.32, the version Ubuntu 24.04 and Linux Mint 22 ship, warns about every key it doesn't know. Their defaults follow the colors above (the cursor, the tab bar, the selection).

## Gaps and trade-offs

- Tier 1: every color Kitty 0.32 knows is set. `visual_bell_color` is left at its default, the selection background.
- `wayland_titlebar_color` reaches only Wayland desktops that let Kitty draw its own title bar (GNOME). On X11, and on Cinnamon, the desktop draws it.
- Named colors with no ANSI slot (clay, oxblood, ivy, dusk, rosewood) appear only when a program prints them in 24-bit color.
- The theme file is a `.conf` of plain `key value` lines, so the font goes in `kitty.conf` by hand (the README's font step), not in the theme.
- **Colors the screenshots cannot show:** the selection wash (nothing is selected), on_accent (the cursor sits on an empty cell), the tab bar (one tab), window borders (one window), marks, `url_color`, and the bright slots the scene doesn't print.

## Research

- [Kitty docs: kitty.conf](https://sw.kovidgoyal.net/kitty/conf/): the color scheme settings and `include`. Kitty's source, `kitty/options/definition.py`, lists every option with its default.
- [Kitty docs: the themes kitten](https://sw.kovidgoyal.net/kitty/kittens/themes/): user themes in `~/.config/kitty/themes/`, and since 0.38 the `light-theme.auto.conf`, `dark-theme.auto.conf` and `no-preference-theme.auto.conf` files that follow the system's color scheme. `tools/themes/collection.go` reads the `## name:`, `## author:`, `## license:`, `## upstream:` and `## blurb:` comments at the top of a theme file; `kittens/themes/ui.go` has the **M** (modify `kitty.conf`) choice.
- [Catppuccin for Kitty](https://github.com/catppuccin/kitty) (MIT): one `.conf` per flavor in `themes/`, installed by copying into `kitty.conf` or into `~/.config/kitty/themes/` and picking it with the themes kitten. Studied for the layout and install; no files reused.

## Screenshot recipe

- Kitty is free software (GPL-3.0) and needs no login or license.
- `screenshot.json` installs Ubuntu noble's `kitty` package, `0.32.2-1ubuntu0.4` (checked with `apt-cache policy kitty` in the base image), and Mesa's software OpenGL, which Kitty needs to draw.
- **apply** is the README's install: both files into `~/.config/kitty/themes/`, then the `include` line in `kitty.conf`.
- **stage** adds the font, a steady cursor, a fixed 110x30 window, no update check, and X11.
