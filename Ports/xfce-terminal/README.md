# Inglenook for Xfce Terminal

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Xfce Terminal 1.1.3 on Linux Mint 22.3

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Xfce Terminal is the default terminal in Xfce desktops such as Xubuntu and Linux Mint Xfce. Each variant is a color preset file. Once the file is in place, it shows in the terminal's **Presets** list as **Inglenook Day** or **Inglenook Night**.

## Before you start

- Xfce Terminal 0.8 or later. Check it in **Help** > **About**.
- Nothing else to install.

## Install

1. Create the folder `~/.local/share/xfce4/terminal/colorschemes/`:

   ```sh
   mkdir -p ~/.local/share/xfce4/terminal/colorschemes
   ```

2. Save [`dist/day/inglenook-day.theme`](dist/day/inglenook-day.theme), [`dist/night/inglenook-night.theme`](dist/night/inglenook-night.theme), or both into that folder.
3. Open Xfce Terminal and pick **Edit** > **Preferences**. If the menu bar is hidden, right-click in the window and pick **Preferences**.
4. Open the **Colors** tab.
5. Open the **Presets** list at the bottom of the tab and pick **Inglenook Day** or **Inglenook Night**.
6. Click **Close**.

Every open window changes at once: the background turns soft off-white in Day or warm dark brown in Night.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme`
- Inglenook Night: `dist/night/inglenook-night.theme`

## Set the font

Inglenook uses [IBM Plex Mono](https://github.com/IBM/plex). In a terminal, where prompts and file listings show icons, use [BlexMono Nerd Font](https://www.nerdfonts.com/font-downloads) instead, the same font with icons added. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open **Edit** > **Preferences** and the **Appearance** tab.
2. Untick **Use system font**.
3. Click the font button next to it, search for `BlexMono Nerd Font Mono`, pick it, set the size, and click **Select**.

## Check that it worked

Run `ls --color` in a folder with some files: folders show in a muted blue, and the cursor is a solid amber block. Select some text: it gets a soft amber band and stays readable.

## Switch between Day and Night

1. Open **Edit** > **Preferences** > **Colors**.
2. Pick the other variant in **Presets**.

Xfce Terminal cannot switch presets when the system switches between light and dark. The window frame, menu bar, and tabs follow your desktop theme.

## Make it see-through (optional)

The theme is solid. Xfce Terminal has its own transparency setting:

1. Open **Edit** > **Preferences** > **Appearance**.
2. Under **Background**, pick **Transparent Background** and move the **Opacity** slider.

## Uninstall

1. Open **Edit** > **Preferences** > **Colors** and pick another preset, such as **Tango**, in **Presets**.
2. Delete `inglenook-day.theme` and `inglenook-night.theme` from `~/.local/share/xfce4/terminal/colorschemes/`.

## Troubleshooting

- **Inglenook is not in the Presets list**: check that the file name ends in `.theme` and that it is in `~/.local/share/xfce4/terminal/colorschemes/`, then close and reopen **Preferences**.
- **The colors look right but the font is wrong**: BlexMono Nerd Font is not installed, or **Use system font** is still ticked. See [Set the font](#set-the-font).

## Known limits

- **The window frame, menu bar, tabs, and scrollbar** follow your desktop theme, not the preset.
- **No automatic light and dark switching.** Switching variants means picking the other preset.
- **Bold text keeps its color.** The preset turns off **Show bold text in bright colors**, so bold text is bold, not brighter.

## Sources

- [Xfce Terminal docs: Preferences](https://docs.xfce.org/apps/xfce4-terminal/preferences)
- [Xfce Terminal source: the built-in color presets](https://gitlab.xfce.org/apps/xfce4-terminal/-/tree/master/colorschemes)
