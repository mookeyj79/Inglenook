# Inglenook for Kitty

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Kitty is a fast, GPU-drawn terminal for Linux and macOS. Each variant is a Kitty theme file: `dist/day/inglenook-day.conf` is **Inglenook Day** and `dist/night/inglenook-night.conf` is **Inglenook Night**. It colors the text, the cursor, selections, links, the tab bar and window borders, and all sixteen terminal colors.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- Kitty 0.23 or later. Check it with `kitty --version`.
- For switching between Day and Night with your system's light and dark mode, Kitty 0.38 or later. Ubuntu 24.04 and Linux Mint 22 ship 0.32: use the first install below there.
- Nothing else to install.

## Install

1. Create Kitty's theme folder:

   ```sh
   mkdir -p ~/.config/kitty/themes
   ```

   On macOS, Kitty reads the same `~/.config/kitty/` folder.
2. Save [`dist/day/inglenook-day.conf`](dist/day/inglenook-day.conf) and [`dist/night/inglenook-night.conf`](dist/night/inglenook-night.conf) into that folder.
3. Open `~/.config/kitty/kitty.conf` in a text editor. Create it if it is missing.
4. Add this line at the end, for Day:

   ```
   include themes/inglenook-day.conf
   ```

   For Night, use `include themes/inglenook-night.conf` instead.
5. Save the file, then press **Ctrl+Shift+F5** in Kitty (**Ctrl+Cmd+,** on macOS) to reload it, or open a new Kitty window.

The background turns soft off-white in Day or warm dark brown in Night, and the cursor is a solid amber block.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.conf`
- Inglenook Night: `dist/night/inglenook-night.conf`

### Or pick it from Kitty's theme list

With both files in `~/.config/kitty/themes/` (steps 1 and 2), run `kitten themes`, type `Inglenook`, and press **Enter** on **Inglenook Day** or **Inglenook Night**, then **M** to modify `kitty.conf`. Kitty adds the theme to its config for you.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

Add these lines to `~/.config/kitty/kitty.conf`, and set the size you like:

```
font_family FiraCode Nerd Font Mono
font_size   12
```

## Check that it worked

Run `ls --color` in a folder with some files: folders show in a muted blue, and the cursor is a solid amber block. Select some text with the mouse: it gets a soft amber band and stays readable. Open a second tab with **Ctrl+Shift+T**: the tab bar is a shade darker than the background.

## Switch between Day and Night

1. In `~/.config/kitty/kitty.conf`, change `inglenook-day.conf` to `inglenook-night.conf` on the `include` line, or the other way round.
2. Press **Ctrl+Shift+F5** to reload.

## Switch automatically

### Linux and macOS

**Follows the system by itself.** This needs Kitty 0.38 or later.

1. Copy `dist/day/inglenook-day.conf` to `~/.config/kitty/light-theme.auto.conf`.
2. Copy `dist/night/inglenook-night.conf` to `~/.config/kitty/dark-theme.auto.conf`.
3. Copy `dist/day/inglenook-day.conf` to `~/.config/kitty/no-preference-theme.auto.conf` as well. Some desktops, GNOME among them, report "no preference" until dark mode is turned on.
4. Restart Kitty.

These files win over any colors in `kitty.conf`, so you can leave out the `include` line from [Install](#install).

## Make it see-through (optional)

The theme is solid. Kitty has its own transparency setting: add `background_opacity 0.9` to `kitty.conf`, with any value from 0 to 1.

## Uninstall

1. Remove the `include themes/inglenook-...` line from `~/.config/kitty/kitty.conf`, or the theme lines `kitten themes` added.
2. Delete `inglenook-day.conf` and `inglenook-night.conf` from `~/.config/kitty/themes/`, and any `*-theme.auto.conf` files you made.
3. Press **Ctrl+Shift+F5** to reload.

## Troubleshooting

- **Nothing changed**: Kitty reads `kitty.conf` from top to bottom, and a color line after the `include` line wins. Put the `include` line last.
- **The light and dark files do nothing**: they need Kitty 0.38 or later. Check `kitty --version`, or use the `include` line instead.
- **Icons show as boxes**: FiraCode Nerd Font is not installed. See [Set the font](#set-the-font).

## Known limits

- **The window's title bar** on Linux is drawn by your desktop, except on Wayland desktops that let Kitty draw its own.
- **Bold text keeps its color**, not a brighter one.

## Sources

- [Kitty docs: kitty.conf, color scheme](https://sw.kovidgoyal.net/kitty/conf/#color-scheme)
- [Kitty docs: the themes kitten, and automatic light and dark themes](https://sw.kovidgoyal.net/kitty/kittens/themes/)
