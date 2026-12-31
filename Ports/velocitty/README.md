# Inglenook for Velocitty

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Velocitty 1.1.3 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Velocitty is the default terminal in Linux Mint 27. The theme is one palette named **Inglenook**, with Day for its light style and Night for its dark style.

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

- Velocitty 1.1 or later, which Linux Mint 27 comes with. Check it in the menu button > **About**.
- Nothing else to install.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder for your own palettes:

   ```sh
   mkdir -p ~/.local/share/velocitty/palettes
   ```

3. Put the Day file and the Night file together there, as one palette:

   ```sh
   cat Ports/velocitty/dist/day/inglenook-day.palette Ports/velocitty/dist/night/inglenook-night.palette > ~/.local/share/velocitty/palettes/Inglenook.palette
   ```

4. Open Velocitty, click the menu button and pick **Preferences**. If **Preferences** was open already, close it and open it again.
5. On the **Appearance** page, click **Inglenook** under **Palette**.
6. Turn off **Bright Colors for Bold** on the same page, so bold text keeps its color.
7. Close **Preferences**, click the menu button, and pick a style at the top: **Light Style** for Day, **Dark Style** for Night, or **Follow System Style** for the one your desktop uses.

Every open window changes at once: the background turns soft off-white in Day or warm dark brown in Night.

Files to use, always both:

- Inglenook Day: [`dist/day/inglenook-day.palette`](dist/day/inglenook-day.palette)
- Inglenook Night: [`dist/night/inglenook-night.palette`](dist/night/inglenook-night.palette)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Click the menu button, pick **Preferences**, and stay on the **Appearance** page.
2. Turn off **Use System Font**.
3. Click **Font** below it, pick `FiraCode Nerd Font Mono` and a size, and click **Select**.

## Check that it worked

Run `ls --color` in a folder with some files: folders show in a muted blue. The bar at the top is a shade darker than the terminal below it.

## Switch between Day and Night

1. Click the menu button.
2. Pick the light style for Day or the dark style for Night, at the top of the menu.

## Switch automatically

### Linux

**Follows the system by itself.** Click the menu button and pick the style that follows the system, at the top of the menu. Velocitty then shows Day while your desktop prefers light, and Night while it prefers dark.

## Uninstall

1. Click the menu button, pick **Preferences**, and click another palette, such as **Espresso**, the default.
2. Turn **Bright Colors for Bold** back on if you want it.
3. Delete the palette:

   ```sh
   rm ~/.local/share/velocitty/palettes/Inglenook.palette
   ```

## Troubleshooting

- **Inglenook is not in the list of palettes**: check that `~/.local/share/velocitty/palettes/Inglenook.palette` exists, then close Velocitty and open it again.
- **Velocitty shows other colors after you pick Inglenook**: the file has only one of its two halves. Do step 3 of [Install](#install) again.
- **The colors look right but the font is wrong**: FiraCode Nerd Font is not installed, or **Use System Font** is still on. See [Set the font](#set-the-font).

## Known limits

- **The cursor** has the color of the text, and **selected text** swaps its two colors. Velocitty has no setting for either.
- **The Preferences window** keeps its own colors.

## Sources

- [Velocitty source: palettes](https://github.com/xapp-project/velocitty)
