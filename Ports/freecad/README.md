# Inglenook for FreeCAD

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a FreeCAD theme (a preference pack): `dist/day/inglenook-day/` is **Inglenook Day** and `dist/night/inglenook-night/` is **Inglenook Night**. A theme colors FreeCAD's windows, panels and dialogs through FreeCAD's own stylesheet, and sets the colors of the 3D view, the Sketcher, the Report view, the Python console and the macro editor.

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

- FreeCAD 1.1 or later. Check it in **Help** > **About FreeCAD**.
- Nothing to install.

## Install

1. Download or clone this repo.
2. Open FreeCAD.
3. Open **View** > **Panels** > **Python console**.
4. Type `App.getUserAppDataDir()` in the console and press **Enter**. It prints FreeCAD's user data folder, such as:
   - Windows: `C:\Users\<you>\AppData\Roaming\FreeCAD\v1-1\`
   - Linux: `~/.local/share/FreeCAD/v1-1/`, or for the Flatpak, `~/.var/app/org.freecad.FreeCAD/data/FreeCAD/v1-1/`
   - macOS: `~/Library/Application Support/FreeCAD/v1-1/`
5. Open that folder in your file manager and make a folder named `Mod` in it, if there is none.
6. Copy the folder `Ports/freecad/dist/day/inglenook-day` into `Mod`.
7. Copy the folder `Ports/freecad/dist/night/inglenook-night` into `Mod`.
8. Close FreeCAD completely, then open it again. FreeCAD finds new themes only when it starts.
9. Open **Edit** > **Preferences** (on macOS, **FreeCAD** > **Settings**) and select **General**.
10. Under **Application**, set **Theme** to **Inglenook Day** or **Inglenook Night**.
11. Click **Apply**, then **OK**.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day/`](dist/day/inglenook-day/package.xml)
- Inglenook Night: [`dist/night/inglenook-night/`](dist/night/inglenook-night/package.xml)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

FreeCAD's menus and panels use your system font. The Python console and the macro editor have their own:

1. Open **Edit** > **Preferences** and select **Python** > **Editor**.
2. Set **Family** to **FiraCode Nerd Font Mono**.
3. Click **OK**.

## Check that it worked

In Inglenook Night the panels turn a warm dark brown and the 3D view behind your model is a smoked-walnut color. In Inglenook Day both are a soft off-white. Selected faces and the selected row in the Model tree are amber.

## Switch between Day and Night

1. Open **Edit** > **Preferences** and select **General**.
2. Set **Theme** to the other variant.
3. Click **OK**.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Edit** > **Preferences** and select **General**.
2. Set **Theme** to **FreeCAD Light**, **FreeCAD Dark** or **FreeCAD Classic**, and click **OK**.
3. Close FreeCAD.
4. Delete the folders `inglenook-day` and `inglenook-night` from the `Mod` folder of step 5 of the install.

## Troubleshooting

- **The theme is not in the list**: check that each folder sits right inside `Mod`, with its `package.xml` at the top (`Mod/inglenook-day/package.xml`), and that `Mod` is in the folder FreeCAD printed in step 4. Then close FreeCAD and open it again.
- **Some colors stay as they were**: FreeCAD applies a theme when you pick it in the list. If you picked it before you copied a newer version of the files, pick another theme, click **Apply**, then pick the Inglenook theme again.
- **The 3D view has a gradient**: open **Edit** > **Preferences** > **Display** > **Colors** and pick **Simple color**. The theme sets it, but changing that page afterwards keeps your choice.

## Known limits

- **Parts you already made keep their colors.** The theme sets the color of new shapes. A shape's color is saved in its document, so files you open show the colors they were saved with.
- **A few small details keep FreeCAD's colors**: links in a few labels, the red frame around an input with a wrong value, and the digital number display some add-ons use. FreeCAD's stylesheet sets them directly.
- **Workbenches the theme does not cover** (BIM, CAM and FEM objects, for example) keep their own colors, or those the theme you used before set.
- **Checkboxes and arrows** are FreeCAD's own gray images; the theme picks the set that suits each variant.

## Sources

- [FreeCAD wiki: Preference Packs](https://wiki.freecad.org/Preferences_Editor#Preference_packs)
- [FreeCAD wiki: Package Metadata](https://wiki.freecad.org/Package_Metadata)
- [FreeCAD wiki: Stylesheets](https://wiki.freecad.org/Std_DlgPreferences)
- [FreeCAD source: the built-in themes, FreeCAD Light and FreeCAD Dark](https://github.com/FreeCAD/FreeCAD/tree/26.3/src/Gui/PreferencePacks)
- [FreeCAD source: style parameters of the built-in stylesheet](https://github.com/FreeCAD/FreeCAD/tree/26.3/src/Gui/Stylesheets/parameters)
