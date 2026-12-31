# Inglenook for btop++

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** btop 1.3.0 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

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

- btop++ on Linux or macOS, or btop4win on Windows.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

## Install

### Linux and macOS

If you set `XDG_CONFIG_HOME`, use `$XDG_CONFIG_HOME/btop` in place of `~/.config/btop` below.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create btop's themes folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/btop/themes
   ```

3. Copy both variants into it:

   ```sh
   cp Ports/btop/dist/day/inglenook-day.theme Ports/btop/dist/night/inglenook-night.theme ~/.config/btop/themes/
   ```

4. Start btop, press `Esc`, and choose **Options**:

   ```sh
   btop
   ```

5. Under **Color theme**, pick `inglenook-day` or `inglenook-night`, then close the menu.

### Windows (btop4win)

btop4win reads themes from a `themes` folder next to `btop4win.exe`. Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Tell PowerShell where btop4win is. Change the path to the folder that holds your `btop4win.exe`:

   ```powershell
   $btop = 'C:\path\to\btop4win'
   ```

3. Create the themes folder, if it is not there yet, and copy both variants into it. Use the same PowerShell window:

   ```powershell
   New-Item -ItemType Directory -Force "$btop\themes"
   Copy-Item Ports\btop\dist\day\inglenook-day.theme, Ports\btop\dist\night\inglenook-night.theme "$btop\themes"
   ```

4. Open btop4win, press `Esc`, and choose **Options**.

5. Under **Color theme**, pick `inglenook-day` or `inglenook-night`, then close the menu.

### Set it in the config file instead

In place of the last two steps, you can change the `color_theme` line in btop's config file, `btop.conf`. It is in `~/.config/btop/` on Linux and macOS, and next to `btop4win.exe` on Windows. For Day:

```
color_theme = "inglenook-day"
```

For Night:

```
color_theme = "inglenook-night"
```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme`
- Inglenook Night: `dist/night/inglenook-night.theme`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

btop draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

The background turns the theme's soft neutral, the CPU graph is a muted blue, and the memory meters are four calm colors.

## Switch between Day and Night

1. In btop, press `Esc` and choose **Options**.

2. Under **Color theme**, pick the other variant. Both are in the list, because the install steps copy both.

Or change `color_theme` in `btop.conf`.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Make it see-through (optional)

The theme draws its own background. To let your terminal's background show through, set **Theme background** to off in **Options** (`theme_background = false` in `btop.conf`).

## Uninstall

1. In **Options**, set **Color theme** back to `Default`.

2. Delete the theme files. On Linux and macOS:

   ```sh
   rm -f ~/.config/btop/themes/inglenook-day.theme ~/.config/btop/themes/inglenook-night.theme
   ```

   On Windows, with the path to the folder that holds your `btop4win.exe`:

   ```powershell
   $btop = 'C:\path\to\btop4win'
   Get-ChildItem "$btop\themes" -Filter 'inglenook-*.theme' | Remove-Item
   ```

## Troubleshooting

- **The theme is not in the list**: check that the file ends in `.theme` and sits in the themes folder for your system.
- **Colors look wrong or blocky**: your terminal may not show 24-bit color. Check that **Truecolor** is on in **Options**.
- **Graphs show boxes or gaps**: your font lacks the braille characters btop draws graphs with. Set **Graph symbol** to `block` in **Options**.

## Known limits

- Each graph and meter is one color. It does not shift from cool to hot as the load rises.
- The paused and followed process banners need btop 1.4 or newer. Older versions ignore those lines.
- With **Truecolor** off, btop rounds every color to the nearest of 256, so the colors are approximate.

## Sources

- [btop++ README: Themes and the config file](https://github.com/aristocratos/btop#themes)
- [btop++ theme file keys (btop_theme.cpp)](https://github.com/aristocratos/btop/blob/main/src/btop_theme.cpp)
- [btop4win README: Themes](https://github.com/aristocratos/btop4win#themes)
