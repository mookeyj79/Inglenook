# Xfce Terminal: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `ColorBackground` (Background color) | base | |
| `ColorForeground` (Text color) | text | |
| `ColorBackgroundVary` (Vary the background color for each tab) | off | It picks random hues |
| `ColorCursor` (Cursor color) | accent | "You are here" |
| `ColorCursorForeground` (text under the cursor) | on_accent | Text on an accent fill |
| `ColorCursorUseDefault` | off, so the two cursor colors apply | |
| `ColorSelectionBackground` (Text selection color, background) | accent wash | Selections are a wash, so the selected text keeps reading |
| `ColorSelection` (Text selection color, text) | text | Text on a wash meets the floor |
| `ColorSelectionUseDefault` | off, so the selection colors apply | The default reverses text and background |
| `ColorBold`, `ColorBoldUseDefault` (Bold selection color) | text, and on: bold uses the text color | As GNOME Terminal's port |
| `ColorBoldIsBright` (Show bold text in bright colors) | off | Bright slots are the same hue, slightly stronger, so bold-as-bright adds nothing |
| `ColorUseTheme` (Use system theme colors) | off | |
| `TabActivityColor` (Tab activity color) | info | Output arrived in a tab you are not in: information, not "you are here" and not a warning |
| `ColorPalette` 0 to 15 (Palette) | `ansi.black` to `ansi.bright_white` | ADR 0005 |

Every color key the app knows is written, even the ones at their default. Picking a preset resets any color key the file leaves out to the app's default, so a full file means the preset gives the same result whatever was set before.

## Gaps and trade-offs

- Tier 1: every color a preset can hold is set. The window frame, menu bar, tabs and scrollbar are drawn by the GTK theme, not the preset.
- The app has one set of colors at a time and no light and dark switching of its own. `day.sh` and `night.sh` write the preset's color keys to the `xfce4-terminal` Xfconf channel, the way the Presets menu does. A color key added to the `.theme` template goes in the script's template too. Older versions keep their settings in `terminalrc`, which the scripts do not touch: they stop with an error when `xfconf-query` is missing.
- Named colors with no ANSI slot (clay, oxblood, ivy, dusk, rosewood) appear only when a program prints them in 24-bit color. Firelight appears as the cursor.
- The font is not part of a preset (the Presets menu loads only keys with `Color` in their name), so the README sets it by hand.
- **Colors the screenshots cannot show:** the selection wash and its text (the scene selects nothing), on_accent (the cursor sits on an empty cell), the tab activity color (one tab), `ansi.black` and `ansi.white` and the bright slots other than bright black (the scene prints none of them).

## Research

- [Xfce Terminal docs: Preferences](https://docs.xfce.org/apps/xfce4-terminal/preferences): the Colors tab's settings and the Appearance tab's font.
- Xfce Terminal source ([mirror](https://github.com/xfce-mirror/xfce4-terminal)): `terminal/terminal-preferences.c` lists every preference with its key name (the param spec blurb, such as `ColorCursorUseDefault`) and default. `terminal/terminal-preferences-dialog.c`, `terminal_preferences_dialog_presets_changed`, is the Presets menu: it reads the `[Scheme]` group and sets every preference whose key has `Color` in it, resetting the ones the file leaves out. `terminal_preferences_dialog_presets_load` finds presets in `xfce4/terminal/colorschemes/` under the XDG data dirs (so `~/.local/share/...` and `/usr/share/...`) and the config dir. The bundled presets in `colorschemes/` show the file format.
- Since 1.1.0 the settings live in the `xfce4-terminal` Xfconf channel, not `terminalrc`.
- [Catppuccin for Xfce Terminal](https://github.com/catppuccin/xfce4-terminal) (MIT): studied for the file layout and the install path, `~/.local/share/xfce4/terminal/colorschemes/`, then **Presets**. No files or code were reused.

## Switching

Tested in a Mint 22.3 container with Xfce Terminal 1.1.3, through the Cinnamon guide's command: Day, Night, Night again and Day, with a window open. The window changed each time, and a changed font stayed.

## Screenshot recipe

- Xfce Terminal needs no login or license (GPL-2.0, [license](https://gitlab.xfce.org/apps/xfce4-terminal/-/blob/master/COPYING)).
- `screenshot.json` shoots the terminal scene in the Ubuntu package at the snapshot date in `build/photograph/pins.json`.
- **apply** runs Install steps 2 and 3 for the shot's variant. Steps 4 to 7, picking the preset, are stood in for by `build/photograph/scenes/terminal/xfce-terminal/preset.sh`, which writes the file's color keys to the Xfconf channel the way the Presets menu does: not tested by hand.
- **stage** sets the font (FiraCode Nerd Font Mono 12, as the README's font steps) and turns off the cursor blink, so two grabs can match. No color changes.
