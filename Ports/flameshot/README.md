# Inglenook for Flameshot

**Tier:** 3 Minimal\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Flameshot 13.3.0 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This port sets Flameshot's capture screen colors: the selection frame and tool buttons, the button of the tool in use, and the pen colors in the color wheel.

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

- Flameshot 12 or newer.
- Nothing else to install.

## Install

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Quit Flameshot: right-click its tray icon and choose **Quit**. Flameshot writes its settings file while it runs, so a change made with it open can be lost.
3. Check whether you already have a settings file:

   ```powershell
   Test-Path "$env:APPDATA\flameshot\flameshot.ini"
   ```

   If it prints `True`, go to step 5. If it prints `False`, do step 4.

4. Create the settings folder and copy the variant's file into it, then go to step 9. This never replaces a file you already have. For Day:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\flameshot"
   if (-not (Test-Path "$env:APPDATA\flameshot\flameshot.ini")) { Copy-Item Ports/flameshot/dist/day/flameshot.ini "$env:APPDATA\flameshot\flameshot.ini" }
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\flameshot"
   if (-not (Test-Path "$env:APPDATA\flameshot\flameshot.ini")) { Copy-Item Ports/flameshot/dist/night/flameshot.ini "$env:APPDATA\flameshot\flameshot.ini" }
   ```

5. Save a copy of your settings file. If the copy is already there, this keeps it:

   ```powershell
   if (-not (Test-Path "$env:APPDATA\flameshot\flameshot.ini.before-inglenook")) { Copy-Item "$env:APPDATA\flameshot\flameshot.ini" "$env:APPDATA\flameshot\flameshot.ini.before-inglenook" }
   ```

6. Show the variant's colors, and copy its four lines (`uiColor`, `contrastUiColor`, `drawColor`, `userColors`). For Day:

   ```powershell
   Get-Content Ports/flameshot/dist/day/flameshot.ini
   ```

   For Night:

   ```powershell
   Get-Content Ports/flameshot/dist/night/flameshot.ini
   ```

7. Open your settings file:

   ```powershell
   notepad "$env:APPDATA\flameshot\flameshot.ini"
   ```

8. Paste the four lines under `[General]`, and save the file. Add `[General]` at the top if it is missing. Where one of those names is already in the section, replace that line instead of adding a second one.
9. Start Flameshot again.

### Linux and macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Quit Flameshot: right-click its tray icon and choose **Quit**. Flameshot writes its settings file while it runs, so a change made with it open can be lost.
3. Check whether you already have a settings file:

   ```sh
   ls ~/.config/flameshot/flameshot.ini
   ```

   If it prints the path, go to step 5. If it says there is no such file, do step 4.

4. Create the settings folder and copy the variant's file into it, then go to step 9. This never replaces a file you already have. For Day:

   ```sh
   mkdir -p ~/.config/flameshot
   [ -e ~/.config/flameshot/flameshot.ini ] || cp Ports/flameshot/dist/day/flameshot.ini ~/.config/flameshot/flameshot.ini
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/flameshot
   [ -e ~/.config/flameshot/flameshot.ini ] || cp Ports/flameshot/dist/night/flameshot.ini ~/.config/flameshot/flameshot.ini
   ```

5. Save a copy of your settings file. If the copy is already there, this keeps it:

   ```sh
   [ -e ~/.config/flameshot/flameshot.ini.before-inglenook ] || cp ~/.config/flameshot/flameshot.ini ~/.config/flameshot/flameshot.ini.before-inglenook
   ```

6. Show the variant's colors, and copy its four lines (`uiColor`, `contrastUiColor`, `drawColor`, `userColors`). For Day:

   ```sh
   cat Ports/flameshot/dist/day/flameshot.ini
   ```

   For Night:

   ```sh
   cat Ports/flameshot/dist/night/flameshot.ini
   ```

7. Open your settings file:

   ```sh
   nano ~/.config/flameshot/flameshot.ini
   ```

8. Paste the four lines under `[General]`, and save the file. Add `[General]` at the top if it is missing. Where one of those names is already in the section, replace that line instead of adding a second one.
9. Start Flameshot again.

Files to use:

- Inglenook Day: [`dist/day/flameshot.ini`](dist/day/flameshot.ini)
- Inglenook Night: [`dist/night/flameshot.ini`](dist/night/flameshot.ini)

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

Flameshot's buttons and menus use your system font. The font for text you type on a screenshot is set in the capture screen:

1. Take a screenshot, select an area, and pick the **Text** tool.
2. Press **Space** to open the side panel.
3. Pick **Ubuntu Sans** in the font list.

## Check that it worked

Take a screenshot and select an area. The frame around the selection and the tool buttons are amber, the button of the tool you pick turns light in Day and dark at Night, and the color wheel (right-click while drawing) shows the theme's pen colors.

## Switch between Day and Night

1. Quit Flameshot.
2. Replace the four lines in `flameshot.ini` with the ones from the other variant's file, as in steps 6 to 8 of [Install](#install).
3. Start Flameshot again.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Quit Flameshot.
2. Open the settings file. On Windows, in PowerShell:

   ```powershell
   notepad "$env:APPDATA\flameshot\flameshot.ini"
   ```

   On Linux and macOS:

   ```sh
   nano ~/.config/flameshot/flameshot.ini
   ```

3. Delete the `uiColor`, `contrastUiColor`, `drawColor` and `userColors` lines and save the file. If you had colors of your own before, copy them back from `flameshot.ini.before-inglenook` in the same folder.
4. Start Flameshot again. It goes back to its own colors, or to yours.

## Troubleshooting

- **The colors did not change**: Flameshot was running when the file was saved and wrote its old settings back. Quit it, make the change again, then start it.
- **The pen colors are back to Flameshot's own**: a `userColors` line with fewer than three colors, or a typo in one, is ignored. Copy the line again from the variant's file.

## Known limits

- The icons on the tool buttons are pure black or pure white. Flameshot picks one of the two to suit the button color, and no setting changes them.
- The area outside the selection is darkened with a see-through black. Its strength is **Opacity of area outside selection** under **Interface** in the configuration window; the theme leaves it alone.
- The configuration window, the save dialog and the tray menu follow your system theme.
- The pen color is whatever you used last. The theme sets it once, at install.

## Sources

- [Flameshot README: Config file](https://github.com/flameshot-org/flameshot#config-file)
- [Flameshot example configuration (`flameshot.example.ini`)](https://github.com/flameshot-org/flameshot/blob/v12.1.0/flameshot.example.ini)
- [Qt `QSettings`: where INI settings files are stored on each platform](https://doc.qt.io/qt-6/qsettings.html#platform-specific-notes)
