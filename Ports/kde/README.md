# Inglenook for KDE apps and Kdenlive

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a KDE color scheme: `dist/day/inglenook-day.colors` is **Inglenook Day** and `dist/night/inglenook-night.colors` is **Inglenook Night**. KDE apps pick a color scheme from their own menu, on any desktop, so this works in Kdenlive on Cinnamon or Windows as well as on KDE Plasma. Okular, K3b, Krita and other KDE apps read the same files.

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

- Kdenlive, or another KDE app with a **Color Scheme** menu under **Settings**.
- Nothing to install.

## Install

### Kdenlive

1. Download or clone this repo.
2. Open the color scheme folder, and make it if it is missing:
   - **Windows**: press **Win+R**, type `%LOCALAPPDATA%`, and press **Enter**. Make a folder named `color-schemes` there.
   - **Linux, Kdenlive from Flathub**: `~/.var/app/org.kde.kdenlive/data/color-schemes/`
   - **Linux, any other install** (AppImage, distro package): `~/.local/share/color-schemes/`
3. Copy `dist/day/inglenook-day.colors` and `dist/night/inglenook-night.colors` into it.
4. Quit Kdenlive if it is open, and start it again.
5. Open **Settings** > **Color Scheme** and pick **Inglenook Day** or **Inglenook Night**.

Kdenlive remembers the pick. The window recolors right away.

### Other KDE apps

Okular, K3b and other KDE apps read the same folder (step 2 above, `~/.local/share/color-schemes/` on Linux). An app from Flathub reads its own: `~/.var/app/<app id>/data/color-schemes/`, such as `org.kde.okular`.

1. Copy both `.colors` files into the folder.
2. Restart the app.
3. Open **Settings** > **Color Scheme** (in some apps **Settings** > **Window Color Scheme**) and pick **Inglenook Day** or **Inglenook Night**.

### KDE Plasma

On Plasma, the scheme can color every KDE app at once.

1. Open **System Settings** > **Colors & Themes** > **Colors**.
2. Click **Install from File...** and pick `dist/day/inglenook-day.colors`. Do the same for `dist/night/inglenook-night.colors`.
3. Click **Inglenook Day** or **Inglenook Night**, then **Apply**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.colors`
- Inglenook Night: `dist/night/inglenook-night.colors`

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for the desktop and its apps, and its fixed-width version, [Ubuntu Sans Mono](https://github.com/canonical/Ubuntu-Sans-Mono-fonts), as the desktop's fixed-width font. If they are not installed yet, follow [Font](../../README.md#font) in the main README.

Kdenlive has no font setting of its own: it uses your desktop's interface font. On KDE Plasma, set it in **System Settings** > **Text & Fonts** > **Fonts**, pick **Ubuntu Sans** for **General**, and **Ubuntu Sans Mono** for **Fixed width**.

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. Click a clip in the Project Bin: the selected row is a soft amber tint.

## Switch between Day and Night

1. Open **Settings** > **Color Scheme**.
2. Pick the other variant.

Picking **Default** in the menu follows the desktop again.

## Switch automatically

### Windows and Linux

**Coming soon...**

## Uninstall

1. Open **Settings** > **Color Scheme** and pick **Default**.
2. Delete `inglenook-day.colors` and `inglenook-night.colors` from the `color-schemes` folder.

On Plasma, pick another scheme in **System Settings** > **Colors & Themes** > **Colors**, then remove Inglenook there with its delete button.

## Troubleshooting

- **Inglenook is not in the menu**: the files are in the wrong folder, or the app was open when you copied them. For Kdenlive from Flathub, use the `~/.var/app/org.kde.kdenlive/` folder, not `~/.local/share`. Then restart the app.
- **Only some parts changed**: the app is not using the Breeze style. In Kdenlive, open **Settings** > **Style** and pick **Breeze**.

## Known limits

- **Clip colors on the timeline**, the monitor overlays, and the audio meters are Kdenlive's own and keep their colors.
- **The title bar** is drawn by your desktop, not by the app, except on KDE Plasma.
- **Icons** keep the colors of the app's icon theme. Outside KDE Plasma they stay dark, so in Inglenook Night some toolbar icons are hard to see.
- **Disabled controls and some soft tints** (error and warning banners, hover shading) are blended by KDE from the scheme's colors.

## Sources

- [Kdenlive manual: Color Scheme](https://docs.kdenlive.org/en/user_interface/menu/settings_menu/themes.html): the **Settings** > **Color Scheme** menu
- [KColorScheme API](https://api.kde.org/frameworks/kcolorscheme/html/classKColorScheme.html): the color sets and roles a scheme defines
- [KColorScheme source](https://invent.kde.org/frameworks/kcolorscheme/-/blob/master/src/kcolorschememodel.cpp): schemes are the `*.colors` files in each `color-schemes` data folder
- [Breeze color schemes](https://invent.kde.org/plasma/breeze/-/tree/master/colors): the file format, as KDE ships it
- [Plasma manual: Colors](https://docs.kde.org/stable_kf6/en/plasma-workspace/kcontrol/colors/): installing a scheme from a file
- [Qt: QStandardPaths](https://doc.qt.io/qt-6/qstandardpaths.html): the data folders on Windows and Linux
- [Flatpak: Sandbox permissions](https://docs.flatpak.org/en/latest/sandbox-permissions.html): a Flatpak app's own data folder
