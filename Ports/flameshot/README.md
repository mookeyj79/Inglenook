# Inglenook for Flameshot

**Tier:** 3 Minimal\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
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

1. Quit Flameshot: right-click its tray icon and choose **Quit**. Flameshot writes its settings file while it runs, so a change made with it open can be lost.
2. Open the folder that holds Flameshot's settings, and create it if it does not exist:
   - Windows: `%APPDATA%\flameshot\`
   - Linux and macOS: `~/.config/flameshot/`
3. If the folder has no `flameshot.ini` yet, save [`dist/day/flameshot.ini`](dist/day/flameshot.ini) or [`dist/night/flameshot.ini`](dist/night/flameshot.ini) there as `flameshot.ini`, and go to step 6.
4. If `flameshot.ini` is already there, open it in a text editor and find the `[General]` line. Add it at the top of the file if it is missing.
5. Open the variant's file from step 3 and copy its four lines (`uiColor`, `contrastUiColor`, `drawColor`, `userColors`) under `[General]`. Where one of those names is already in the section, replace that line instead of adding a second one. Save the file.
6. Start Flameshot again.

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
2. Replace the four lines in `flameshot.ini` with the ones from the other variant's file, as in Install steps 4 and 5.
3. Start Flameshot again.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Quit Flameshot.
2. Delete the `uiColor`, `contrastUiColor`, `drawColor` and `userColors` lines from `flameshot.ini`. If the file holds nothing else, delete the file.
3. Start Flameshot again. It goes back to its own colors.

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
