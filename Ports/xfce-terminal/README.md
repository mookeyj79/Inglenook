# Inglenook for Xfce Terminal

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Xfce Terminal 1.1.3 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Xfce Terminal is the default terminal in Xfce desktops such as Xubuntu and Linux Mint Xfce. Each variant is a color preset file. Once the file is in place, it shows in the terminal's **Presets** list as **Inglenook Day** or **Inglenook Night**.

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

- Xfce Terminal 0.8 or later. Check it in **Help** > **About**.
- Nothing else to install.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder for color presets, if it is not there yet:

   ```sh
   mkdir -p ~/.local/share/xfce4/terminal/colorschemes
   ```

3. Copy both variants into it:

   ```sh
   cp Ports/xfce-terminal/dist/day/inglenook-day.theme Ports/xfce-terminal/dist/night/inglenook-night.theme ~/.local/share/xfce4/terminal/colorschemes/
   ```

4. Open Xfce Terminal and pick **Edit** > **Preferences**. If the menu bar is hidden, right-click in the window and pick **Preferences**.
5. Open the **Colors** tab.
6. Open the **Presets** list at the bottom of the tab and pick **Inglenook Day** or **Inglenook Night**.
7. Click **Close**.

Every open window changes at once: the background turns soft off-white in Day or warm dark brown in Night.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme`
- Inglenook Night: `dist/night/inglenook-night.theme`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open **Edit** > **Preferences** and the **Appearance** tab.
2. Untick **Use system font**.
3. Click the font button next to it, search for `FiraCode Nerd Font Mono`, pick it, set the size, and click **Select**.

Or, in Xfce Terminal 1.1 or later, set it from a terminal. The number is the size:

```sh
xfconf-query -c xfce4-terminal -p /font-use-system -n -t bool -s false
xfconf-query -c xfce4-terminal -p /font-name -n -t string -s 'FiraCode Nerd Font Mono 12'
```

## Check that it worked

Run `ls --color` in a folder with some files: folders show in a muted blue, and the cursor is a solid amber block. Select some text: it gets a soft amber band and stays readable.

## Switch between Day and Night

1. Open **Edit** > **Preferences** > **Colors**.
2. Pick the other variant in **Presets**.

Or, in Xfce Terminal 1.1 or later, run a script from the `Inglenook` folder that sets the same colors. For Day:

```sh
bash Ports/xfce-terminal/dist/day/day.sh
```

For Night:

```sh
bash Ports/xfce-terminal/dist/night/night.sh
```

The window frame, menu bar, and tabs follow your desktop theme.

## Switch automatically

### Linux

**Switches with a command.** The Cinnamon applet runs it for you, and every open window changes at once. This needs Xfce Terminal 1.1 or later.

1. In the `Inglenook` folder, copy the two scripts to a place that stays put:

   ```sh
   mkdir -p ~/.local/share/inglenook/xfce-terminal
   cp Ports/xfce-terminal/dist/day/day.sh Ports/xfce-terminal/dist/night/night.sh ~/.local/share/inglenook/xfce-terminal/
   ```

2. Try one. This turns Xfce Terminal to Day:

   ```sh
   bash ~/.local/share/inglenook/xfce-terminal/day.sh
   ```

3. Set up the applet once, for all your apps: see [Switch your apps too](../cinnamon/README.md#switch-your-apps-too) in the Cinnamon guide. If you have done that for another app, there is nothing more to do.

Switching changes only the colors. Your font and other settings stay. On another desktop, a tool that can run a command at each switch can run the same scripts. That is not tested.

## Make it see-through (optional)

The theme is solid. Xfce Terminal has its own transparency setting:

1. Open **Edit** > **Preferences** > **Appearance**.
2. Under **Background**, pick **Transparent Background** and move the **Opacity** slider.

## Uninstall

1. If you set up automatic switching, delete its scripts first, or the next switch puts the colors back:

   ```sh
   rm -rf ~/.local/share/inglenook/xfce-terminal
   ```

2. Open **Edit** > **Preferences** > **Colors** and pick another preset, such as **Tango**, in **Presets**.
3. Delete both presets:

   ```sh
   rm -f ~/.local/share/xfce4/terminal/colorschemes/inglenook-day.theme ~/.local/share/xfce4/terminal/colorschemes/inglenook-night.theme
   ```

## Troubleshooting

- **Inglenook is not in the Presets list**: check that the file name ends in `.theme` and that it is in `~/.local/share/xfce4/terminal/colorschemes/`, then close and reopen **Preferences**.
- **The colors look right but the font is wrong**: FiraCode Nerd Font is not installed, or **Use system font** is still ticked. See [Set the font](#set-the-font).

## Known limits

- **The window frame, menu bar, tabs, and scrollbar** follow your desktop theme, not the preset.
- **Bold text keeps its color.** The preset turns off **Show bold text in bright colors**, so bold text is bold, not brighter.

## Sources

- [Xfce Terminal docs: Preferences](https://docs.xfce.org/apps/xfce4-terminal/preferences)
- [Xfce Terminal source: the built-in color presets](https://gitlab.xfce.org/apps/xfce4-terminal/-/tree/master/colorschemes)
