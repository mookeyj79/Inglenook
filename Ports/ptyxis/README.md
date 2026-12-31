# Inglenook for Ptyxis

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Ptyxis 50.1 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Ptyxis is the default terminal in newer Ubuntu releases and other GNOME desktops. The theme is one palette named **Inglenook**, with Day for its light style and Night for its dark style.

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

- Ptyxis from your distribution's packages. The Flatpak keeps its files in another folder, which is not tested.
- Nothing else to install.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder for your own palettes, if it is not there yet:

   ```sh
   mkdir -p ~/.local/share/org.gnome.Ptyxis/palettes
   ```

3. Put the Day file and the Night file together there, as one palette:

   ```sh
   cat Ports/ptyxis/dist/day/inglenook-day.palette Ports/ptyxis/dist/night/inglenook-night.palette > ~/.local/share/org.gnome.Ptyxis/palettes/Inglenook.palette
   ```

4. Close every Ptyxis window and open it again.
5. Click the menu button and pick **Preferences**.
6. On the **Appearance** page, click **Show All Palettes** and then **Inglenook**.
7. Close **Preferences**, click the menu button, and pick a style at the top: light for Day, dark for Night, or the one that follows the system.

Every open window changes at once: the background turns soft off-white in Day or warm dark brown in Night.

Files to use, always both:

- Inglenook Day: [`dist/day/inglenook-day.palette`](dist/day/inglenook-day.palette)
- Inglenook Night: [`dist/night/inglenook-night.palette`](dist/night/inglenook-night.palette)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Click the menu button, pick **Preferences**, and stay on the **Appearance** page.
2. Turn off **Use System Font**.
3. Click **Custom Font** below it, pick `FiraCode Nerd Font Mono` and a size, and click **Select**.

## Check that it worked

Run `ls --color` in a folder with some files: folders show in a muted blue, and the cursor is a solid amber block. The bar at the top is a shade darker than the terminal below it.

## Switch between Day and Night

1. Click the menu button.
2. Pick the light style for Day or the dark style for Night, at the top of the menu.

## Switch automatically

### Linux

**Follows the system by itself.** Click the menu button and pick the style that follows the system, at the top of the menu. Ptyxis then shows Day while your desktop prefers light, and Night while it prefers dark.

## Make it see-through (optional)

The theme is solid. Ptyxis has its own **Transparency** setting, in the settings of a profile: **Preferences** > **Profiles**.

## Uninstall

1. Click the menu button, pick **Preferences**, and click another palette.
2. Delete the palette:

   ```sh
   rm -f ~/.local/share/org.gnome.Ptyxis/palettes/Inglenook.palette
   ```

## Troubleshooting

- **Inglenook is not in the list of palettes**: check that `~/.local/share/org.gnome.Ptyxis/palettes/Inglenook.palette` exists, then close Ptyxis and open it again.
- **Ptyxis shows other colors after you pick Inglenook**: the file has only one of its two halves. Do step 3 of [Install](#install) again.
- **The colors look right but the font is wrong**: FiraCode Nerd Font is not installed, or **Use System Font** is still on. See [Set the font](#set-the-font).

## Known limits

- **Selected text** swaps its two colors. A palette cannot set them.
- **The Preferences window** keeps its own colors.

## Sources

- [Ptyxis source: how a palette is read](https://gitlab.gnome.org/chergert/ptyxis/-/blob/main/src/ptyxis-palette.c)
