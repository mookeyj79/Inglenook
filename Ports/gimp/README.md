# Inglenook for GIMP

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This port is a GIMP theme: the window around your image, the docks and their tabs, the toolbox, tool options, menus, dialogs and the area around the canvas. It does not change your images.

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

- GIMP 3.2. On Linux Mint, from Flathub (`org.gimp.GIMP`); on Windows, from the GIMP website or `winget install GIMP.GIMP.3`.
- Nothing else to install.

## Install

1. Download [`dist/day/Inglenook/gimp-light.css`](dist/day/Inglenook/gimp-light.css) (Day) and [`dist/night/Inglenook/gimp-dark.css`](dist/night/Inglenook/gimp-dark.css) (Night).
2. Open GIMP's folder for themes, and create it if it does not exist:
   - Windows: `%APPDATA%\GIMP\3.2\themes\`
   - Linux, GIMP from Flathub: `~/.var/app/org.gimp.GIMP/config/GIMP/3.2/themes/`
   - Linux, any other GIMP: `~/.config/GIMP/3.2/themes/`
   - macOS: `~/Library/Application Support/GIMP/3.2/themes/`
3. In that folder, create a folder named `Inglenook`.
4. Save both files in the `Inglenook` folder.
5. Close GIMP if it is open, then start it again.
6. Choose **Edit > Preferences**, then **Interface > Theme** in the list on the left.
7. In the theme list, select **Inglenook**.
8. Under the theme list, choose the color scheme: **Light Colors** for Inglenook Day, **Dark Colors** for Inglenook Night.
9. Click **OK**.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. GIMP has no setting for its interface font: it uses your system's. **Font Scaling** on the same Theme page changes only the size.

## Check that it worked

The docks and menus turn the warm neutral of the variant, the area around your image is a shade deeper, and the selected tool and the selected layer are marked in the amber accent.

## Switch between Day and Night

1. Choose **Edit > Preferences**, then **Interface > Theme**.
2. Pick **Light Colors** for Day or **Dark Colors** for Night.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Choose **Edit > Preferences**, then **Interface > Theme**.
2. Pick **System Colors**.

On Linux, this needs a desktop that tells apps about dark mode.

## Uninstall

1. Choose **Edit > Preferences**, then **Interface > Theme**, and select **Default**.
2. Delete the `Inglenook` folder from the folder in Install step 2.

## Troubleshooting

- **Inglenook is not in the theme list**: the files are not in a folder of their own, or GIMP was open when you saved them. The path must end in `themes/Inglenook/gimp-light.css`. Restart GIMP.
- **Night shows when you wanted Day**: the color scheme is **Dark Colors**, **Middle Gray**, or **System Colors** with a dark system. Pick **Light Colors**.
- **Only one variant is installed, and it shows for every color scheme**: GIMP falls back to the file it has. Save the other file in the same `Inglenook` folder.

## Known limits

- **Middle Gray** shows Inglenook Night: the theme has no gray variant.
- The interface font stays your system's.
- The checkerboard behind transparent areas, the canvas padding color you set under **View > Padding Color**, and the colors of guides, grids, and selection outlines are GIMP preferences, not part of a theme, so they keep their own colors.
- Icons come from GIMP's icon theme. Symbolic icons take the theme's text color; color icons keep their own colors.
- Rarely used dialogs that GIMP draws with plain GTK widgets may look plainer than the main window.

## Sources

- [GIMP manual: Theme preferences](https://docs.gimp.org/3.2/en/gimp-prefs-theme.html)
- [GIMP manual: where GIMP keeps its configuration folder](https://docs.gimp.org/3.2/en/gimp-fire-up.html)
- [GIMP source: how a theme folder is read (`app/gui/themes.c`) and the themes it ships (`themes/`)](https://gitlab.gnome.org/GNOME/gimp)
- [GTK 3 CSS overview](https://docs.gtk.org/gtk3/css-overview.html)
