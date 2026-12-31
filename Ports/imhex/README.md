# Inglenook for ImHex

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** ImHex 1.38.1 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

ImHex reads color themes as JSON files from its `themes` folder. Each variant here is one theme file. A theme colors the whole window: menus, panels, tabs and tables, the hex editor and its text columns, the pattern editor's code, the data processor's nodes, plots, the log and the diff view.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- ImHex 1.38 or later. Check it in **Help** > **About**.
- Nothing else to install.

## Install

Follow the part for your system, then pick the theme in ImHex.

### Windows

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\imhex\themes"
   Copy-Item Ports/imhex/dist/day/inglenook-day.json, Ports/imhex/dist/night/inglenook-night.json "$env:LOCALAPPDATA\imhex\themes"
   ```

### Windows, portable version

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. The portable version reads the `themes` folder next to `imhex.exe`. Change the first line to the folder that holds your `imhex.exe`, then run this. It makes the `themes` folder, if it is not there yet, and copies both variants into it:

   ```powershell
   $imhex = "C:\Tools\ImHex"
   New-Item -ItemType Directory -Force "$imhex\themes"
   Copy-Item Ports/imhex/dist/day/inglenook-day.json, Ports/imhex/dist/night/inglenook-night.json "$imhex\themes"
   ```

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p ~/.local/share/imhex/themes
   cp Ports/imhex/dist/day/inglenook-day.json Ports/imhex/dist/night/inglenook-night.json ~/.local/share/imhex/themes/
   ```

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p "$HOME/Library/Application Support/imhex/themes"
   cp Ports/imhex/dist/day/inglenook-day.json Ports/imhex/dist/night/inglenook-night.json "$HOME/Library/Application Support/imhex/themes/"
   ```

### Pick the theme in ImHex

1. Close ImHex completely, then open it again. ImHex reads theme files only when it starts.
2. Open **Extras** > **Settings** and select **Interface**.
3. Under **Styling**, pick **Inglenook Night** (or **Inglenook Day**) in **Color theme**. ImHex switches at once.
4. Close the settings window.

If the themes are not in the list, open **Help** > **About** and the **Directories** tab. It lists the folders ImHex reads; the theme files go in a `themes` folder inside one of them.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day.json`](dist/day/inglenook-day.json)
- Inglenook Night: [`dist/night/inglenook-night.json`](dist/night/inglenook-night.json)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open **Extras** > **Settings** and select **Font**.
2. Open **Hex Editor Font**, click **Font** and pick **FiraCode Nerd Font Mono** from the list, or browse to its `.ttf` file. Set **Font Size** to taste, such as 12 pt.
3. Open **Code Editor Font** and pick the same font. This is the pattern editor's font.
4. Leave **General UI Font** as it is: ImHex's own font carries the icons in its menus and toolbar.

## Check that it worked

Open any file. Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. The menu bar is a shade deeper than the hex view, the active tab has an amber line on top, and in the pattern editor keywords are soft purple, types a dusky blue, numbers terracotta and comments a quiet gray.

## Switch between Day and Night

1. Open **Extras** > **Settings** and select **Interface**.
2. Pick **Inglenook Day** or **Inglenook Night** in **Color theme**.

ImHex can follow the system's light or dark setting only with its own **Native** theme choice, which uses its built-in themes. Inglenook is picked by hand.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Extras** > **Settings** > **Interface** and pick **Dark**, **Light** or **Classic** in **Color theme**.
2. Delete both theme files. On Windows:

   ```powershell
   Remove-Item "$env:LOCALAPPDATA\imhex\themes\inglenook-day.json", "$env:LOCALAPPDATA\imhex\themes\inglenook-night.json" -ErrorAction SilentlyContinue
   ```

   On Windows, portable version, with the folder that holds your `imhex.exe` in the first line:

   ```powershell
   $imhex = "C:\Tools\ImHex"
   Remove-Item "$imhex\themes\inglenook-day.json", "$imhex\themes\inglenook-night.json" -ErrorAction SilentlyContinue
   ```

   On Linux:

   ```sh
   rm -f ~/.local/share/imhex/themes/inglenook-day.json ~/.local/share/imhex/themes/inglenook-night.json
   ```

   On macOS:

   ```sh
   rm -f "$HOME/Library/Application Support/imhex/themes/inglenook-day.json" "$HOME/Library/Application Support/imhex/themes/inglenook-night.json"
   ```

## Troubleshooting

- **Inglenook is not in the Color theme list**: ImHex was not restarted after copying the files, or they are in a folder ImHex does not read. Check **Help** > **About** > **Directories** and restart.
- **The hex editor font is not FiraCode Nerd Font Mono**: the font is set per area. Follow **Set the font** above for both the hex editor and the code editor.

## Known limits

- The selection in the hex editor keeps ImHex's own see-through blue-violet. Its color is a separate setting, **Selection highlight color** under **Extras** > **Settings** > **Hex Editor**, which a theme cannot set.
- The colors a pattern paints over the bytes it reads, in the hex editor and in the pattern data list, come from ImHex or from the pattern itself, not from the theme.
- ImHex draws highlights in the hex editor see-through, so the bytes under them stay readable. Pattern, search and diff highlights are therefore lighter than the theme's other colors.
- The dimmed background behind a popup and the shadow under windows keep ImHex's own.
- The application icons and the welcome screen's pictures follow ImHex's own light or dark artwork.

## Sources

- [ImHex built-in themes](https://github.com/WerWolv/ImHex/tree/v1.38.1/plugins/builtin/romfs/themes): the theme format, every color name, and the `base` theme a file builds on
- [Theme loader](https://github.com/WerWolv/ImHex/blob/v1.38.1/lib/libimhex/source/api/theme_manager.cpp): how ImHex reads a theme file and its colors
- [ImHex settings](https://docs.werwolv.net/imhex/misc/settings): the Interface and Font settings
- [Default paths](https://github.com/WerWolv/ImHex/blob/v1.38.1/lib/libimhex/source/helpers/default_paths.cpp): where ImHex looks for its folders on each system
