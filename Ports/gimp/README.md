# Inglenook for GIMP

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** GIMP 3.2.8 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This port is a GIMP theme: the window around your image, the docks and their tabs, the toolbox, tool options, menus, dialogs and the area around the canvas. It does not change your images.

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

- GIMP 3.2. On Linux Mint, from Flathub (`org.gimp.GIMP`); on Windows, from the GIMP website or `winget install GIMP.GIMP.3`.
- Nothing else to install.

## Install

Follow the part for your system, then pick the theme in GIMP.

### Windows

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make an `Inglenook` folder in GIMP's `themes` folder, and copy both variants into it. `gimp-light.css` is Day and `gimp-dark.css` is Night:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\GIMP\3.2\themes\Inglenook"
   Copy-Item Ports/gimp/dist/day/Inglenook/gimp-light.css, Ports/gimp/dist/night/Inglenook/gimp-dark.css "$env:APPDATA\GIMP\3.2\themes\Inglenook"
   ```

### Linux, GIMP from Flathub

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make an `Inglenook` folder in GIMP's `themes` folder, and copy both variants into it. `gimp-light.css` is Day and `gimp-dark.css` is Night:

   ```sh
   mkdir -p ~/.var/app/org.gimp.GIMP/config/GIMP/3.2/themes/Inglenook
   cp Ports/gimp/dist/day/Inglenook/gimp-light.css Ports/gimp/dist/night/Inglenook/gimp-dark.css ~/.var/app/org.gimp.GIMP/config/GIMP/3.2/themes/Inglenook/
   ```

### Linux, any other GIMP

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make an `Inglenook` folder in GIMP's `themes` folder, and copy both variants into it. `gimp-light.css` is Day and `gimp-dark.css` is Night:

   ```sh
   mkdir -p ~/.config/GIMP/3.2/themes/Inglenook
   cp Ports/gimp/dist/day/Inglenook/gimp-light.css Ports/gimp/dist/night/Inglenook/gimp-dark.css ~/.config/GIMP/3.2/themes/Inglenook/
   ```

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make an `Inglenook` folder in GIMP's `themes` folder, and copy both variants into it. `gimp-light.css` is Day and `gimp-dark.css` is Night:

   ```sh
   mkdir -p "$HOME/Library/Application Support/GIMP/3.2/themes/Inglenook"
   cp Ports/gimp/dist/day/Inglenook/gimp-light.css Ports/gimp/dist/night/Inglenook/gimp-dark.css "$HOME/Library/Application Support/GIMP/3.2/themes/Inglenook/"
   ```

### Pick the theme in GIMP

1. Close GIMP if it is open, then start it again.
2. Choose **Edit > Preferences**, then **Interface > Theme** in the list on the left.
3. In the theme list, select **Inglenook**.
4. Under the theme list, choose the color scheme: **Light Colors** for Inglenook Day, **Dark Colors** for Inglenook Night.
5. Click **OK**.

Files to use:

- Inglenook Day: [`dist/day/Inglenook/gimp-light.css`](dist/day/Inglenook/gimp-light.css)
- Inglenook Night: [`dist/night/Inglenook/gimp-dark.css`](dist/night/Inglenook/gimp-dark.css)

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
2. Delete the `Inglenook` folder. On Windows:

   ```powershell
   Remove-Item -Recurse -Force "$env:APPDATA\GIMP\3.2\themes\Inglenook" -ErrorAction SilentlyContinue
   ```

   On Linux, GIMP from Flathub:

   ```sh
   rm -rf ~/.var/app/org.gimp.GIMP/config/GIMP/3.2/themes/Inglenook
   ```

   On Linux, any other GIMP:

   ```sh
   rm -rf ~/.config/GIMP/3.2/themes/Inglenook
   ```

   On macOS:

   ```sh
   rm -rf "$HOME/Library/Application Support/GIMP/3.2/themes/Inglenook"
   ```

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
