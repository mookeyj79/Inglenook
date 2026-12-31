# Inglenook for qBittorrent

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** qBittorrent 5.3.1 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a qBittorrent theme folder: `dist/day/` is **Inglenook Day** and `dist/night/` is **Inglenook Night**. qBittorrent loads a theme folder when you point it at the `config.json` inside it; keep `stylesheet.qss` next to it.

This is for the qBittorrent desktop app. The Web UI is not covered.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- qBittorrent 5.0 or later. Check it in **Help** > **About**.
- Nothing to install.

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make a folder for Day in qBittorrent's settings folder, and copy the theme's two files into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\qBittorrent\themes\inglenook-day"
   Copy-Item Ports/qbittorrent/dist/day/config.json, Ports/qbittorrent/dist/day/stylesheet.qss "$env:APPDATA\qBittorrent\themes\inglenook-day"
   ```

3. Do the same for Night:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\qBittorrent\themes\inglenook-night"
   Copy-Item Ports/qbittorrent/dist/night/config.json, Ports/qbittorrent/dist/night/stylesheet.qss "$env:APPDATA\qBittorrent\themes\inglenook-night"
   ```

4. Print the full path of the variant you want, and copy it. For Day:

   ```powershell
   echo "$env:APPDATA\qBittorrent\themes\inglenook-day\config.json"
   ```

   For Night:

   ```powershell
   echo "$env:APPDATA\qBittorrent\themes\inglenook-night\config.json"
   ```

5. In qBittorrent, open **Tools** > **Options** and select **Behavior**.

6. Under **Interface**, set **Style** to **Fusion**.

7. Tick **Use custom UI Theme** and paste the path into the box next to it. You can also click the folder button and pick the file.

8. Click **OK**, then quit qBittorrent with **File** > **Exit** and start it again. A theme loads only at startup.

### macOS and Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make a folder for Day in qBittorrent's settings folder, and copy the theme's two files into it:

   ```sh
   mkdir -p "$HOME/.config/qBittorrent/themes/inglenook-day"
   cp Ports/qbittorrent/dist/day/config.json Ports/qbittorrent/dist/day/stylesheet.qss "$HOME/.config/qBittorrent/themes/inglenook-day"
   ```

3. Do the same for Night:

   ```sh
   mkdir -p "$HOME/.config/qBittorrent/themes/inglenook-night"
   cp Ports/qbittorrent/dist/night/config.json Ports/qbittorrent/dist/night/stylesheet.qss "$HOME/.config/qBittorrent/themes/inglenook-night"
   ```

4. Print the full path of the variant you want, and copy it. For Day:

   ```sh
   echo "$HOME/.config/qBittorrent/themes/inglenook-day/config.json"
   ```

   For Night:

   ```sh
   echo "$HOME/.config/qBittorrent/themes/inglenook-night/config.json"
   ```

5. In qBittorrent, open **Tools** > **Options** (on macOS, **qBittorrent** > **Preferences**) and select **Behavior**.

6. Under **Interface**, set **Style** to **Fusion**.

7. Tick **Use custom UI Theme** and paste the path into the box next to it. You can also click the folder button and pick the file.

8. Click **OK**, then quit qBittorrent with **File** > **Exit** and start it again. A theme loads only at startup.

Files to use:

- Inglenook Day: `dist/day/` (`config.json`, `stylesheet.qss`)
- Inglenook Night: `dist/night/` (`config.json`, `stylesheet.qss`)

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. Click a torrent: the selected row is a soft amber tint. Torrents that are seeding or complete are green, stalled ones a muted gold, and ones that failed a muted red.

## Switch between Day and Night

1. Open **Tools** > **Options** > **Behavior**.
2. Next to **Use custom UI Theme**, paste the path of the other variant's `config.json`. Step 4 of [Install](#install) prints it.
3. Click **OK** and restart qBittorrent.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Windows

1. Open **Tools** > **Options** > **Behavior**.

2. Untick **Use custom UI Theme**. Set **Style** back to what it was, such as **System**.

3. Click **OK** and restart qBittorrent.

4. Remove the theme folders:

   ```powershell
   Remove-Item "$env:APPDATA\qBittorrent\themes\inglenook-day", "$env:APPDATA\qBittorrent\themes\inglenook-night" -Recurse -Force -ErrorAction SilentlyContinue
   ```

### macOS and Linux

1. Open **Tools** > **Options** (on macOS, **qBittorrent** > **Preferences**) > **Behavior**.

2. Untick **Use custom UI Theme**. Set **Style** back to what it was, such as **System**.

3. Click **OK** and restart qBittorrent.

4. Remove the theme folders:

   ```sh
   rm -rf "$HOME/.config/qBittorrent/themes/inglenook-day" "$HOME/.config/qBittorrent/themes/inglenook-night"
   ```

## Troubleshooting

- **Nothing changed**: qBittorrent loads a theme only when it starts. Quit it fully with **File** > **Exit** (closing the window may only hide it in the tray) and start it again.
- **Only some parts changed, or the colors look washed out**: set **Style** to **Fusion** (step 6 of [Install](#install)). Other styles, such as the macOS style, ignore part of the theme.
- **qBittorrent says it failed to load the theme**: the path must end in `config.json`, and the folder must be the one copied from `dist/`. Open **View** > **Log** to see the message.

## Known limits

- **Icons keep qBittorrent's own colors.** The toolbar and status icons are not recolored.
- **The title bar** is drawn by your system, not by qBittorrent.
- **The Web UI** keeps its own look.
- **The font** is your system's interface font. qBittorrent has no setting for it.

## Sources

- [How to use custom UI themes](https://github.com/qbittorrent/qBittorrent/wiki/How-to-use-custom-UI-themes): installing a theme, **Use custom UI Theme**
- [Create custom themes for qBittorrent](https://github.com/qbittorrent/qBittorrent/wiki/Create-custom-themes-for-qBittorrent): `config.json`, the `colors` keys, theme folders
- [qBittorrent source, `src/gui/uithemecommon.h`](https://github.com/qbittorrent/qBittorrent/blob/release-5.3.1/src/gui/uithemecommon.h): every color key qBittorrent 5 reads
