# Inglenook for OBS Studio

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** OBS Studio 32.2.0 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is one style file for Yami, the theme OBS Studio ships with: `dist/day/inglenook-day.ovt` is **Inglenook Day** and `dist/night/inglenook-night.ovt` is **Inglenook Night**. Install both, then pick one in OBS.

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

- OBS Studio 30.2 or later. Check it in **Help** > **About**. Older versions use a different theme format and will not list these styles.
- Nothing else.

## Install

Follow the part for your system, then pick the style in OBS.

### Windows

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close OBS Studio.

3. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\obs-studio\themes"
   Copy-Item Ports/obs-studio/dist/day/inglenook-day.ovt, Ports/obs-studio/dist/night/inglenook-night.ovt "$env:APPDATA\obs-studio\themes"
   ```

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close OBS Studio.

3. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p "$HOME/Library/Application Support/obs-studio/themes"
   cp Ports/obs-studio/dist/day/inglenook-day.ovt Ports/obs-studio/dist/night/inglenook-night.ovt "$HOME/Library/Application Support/obs-studio/themes/"
   ```

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close OBS Studio.

3. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p ~/.config/obs-studio/themes
   cp Ports/obs-studio/dist/day/inglenook-day.ovt Ports/obs-studio/dist/night/inglenook-night.ovt ~/.config/obs-studio/themes/
   ```

### Linux, OBS from Flathub

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close OBS Studio.

3. Make the `themes` folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p ~/.var/app/com.obsproject.Studio/config/obs-studio/themes
   cp Ports/obs-studio/dist/day/inglenook-day.ovt Ports/obs-studio/dist/night/inglenook-night.ovt ~/.var/app/com.obsproject.Studio/config/obs-studio/themes/
   ```

### Pick the style in OBS

1. Open OBS Studio.
2. Open **File** > **Settings** (on macOS, **OBS Studio** > **Settings**), then click **Appearance** in the list on the left.
3. Set **Theme** to **Yami**.
4. Set **Style** to **Inglenook Day** or **Inglenook Night**.
5. Click **OK**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.ovt`
- Inglenook Night: `dist/night/inglenook-night.ovt`

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. Click a source in **Sources**: its row turns a soft amber tint. While you record, the recording button gets the same tint.

## Switch between Day and Night

1. Open **File** > **Settings** > **Appearance**.
2. Change **Style** to the other variant and click **OK**.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **File** > **Settings** > **Appearance**.
2. Set **Style** to **Default** (or any other style) and click **OK**.
3. Close OBS Studio.
4. Delete both style files. On Windows:

   ```powershell
   Remove-Item "$env:APPDATA\obs-studio\themes\inglenook-day.ovt", "$env:APPDATA\obs-studio\themes\inglenook-night.ovt" -ErrorAction SilentlyContinue
   ```

   On macOS:

   ```sh
   rm -f "$HOME/Library/Application Support/obs-studio/themes/inglenook-day.ovt" "$HOME/Library/Application Support/obs-studio/themes/inglenook-night.ovt"
   ```

   On Linux:

   ```sh
   rm -f ~/.config/obs-studio/themes/inglenook-day.ovt ~/.config/obs-studio/themes/inglenook-night.ovt
   ```

   On Linux, OBS from Flathub:

   ```sh
   rm -f ~/.var/app/com.obsproject.Studio/config/obs-studio/themes/inglenook-day.ovt ~/.var/app/com.obsproject.Studio/config/obs-studio/themes/inglenook-night.ovt
   ```

## Troubleshooting

- **The styles are not in the Style list**: check that **Theme** is set to **Yami**, that both files are in the `themes` folder of your OBS settings (not the program folder), and that OBS was restarted after copying them. In OBS, **File** > **Show Settings Folder** opens the folder that holds `themes`.
- **Styles show "No Styles Available"**: another theme is selected. Set **Theme** to **Yami**.

## Known limits

- **The preview shows your scene's own colors.** The theme colors the window around it.
- **Icons are OBS's own**, in its gray.
- **Pinned and preview groups in the audio mixer** look the same as the default group. Their header names tell them apart.
- **Hovering over a selected row** does not change its color.
- **Plugin docks and dialogs** that bring their own colors keep them.
- **The font** of the OBS window stays its default. OBS has no setting for it.

## Sources

- [Custom Themes](https://github.com/obsproject/obs-studio/wiki/Custom-Themes): the themes folder on each system, and where the theme setting is
- [OBS Studio Theme System](https://github.com/obsproject/obs-studio/wiki/OBS-Studio-Theme-System): `.obt` and `.ovt` files, `@OBSThemeMeta`, `@OBSThemeVars`, variants extending variants
- [Yami theme files](https://github.com/obsproject/obs-studio/tree/32.2.0/frontend/data/themes): the variables and rules these styles override
