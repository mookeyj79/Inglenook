# Inglenook for xed

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** xed 3.8.9 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This port is a color scheme for xed, the Text Editor in Linux Mint: the text, syntax highlighting, line numbers, the current line, matching brackets, search matches and the overview map.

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

- xed 2.8 or newer (Linux Mint 20 and later).
- Nothing else to install.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create xed's styles folder, if it is not there yet:

   ```sh
   mkdir -p ~/.local/share/xed/styles
   ```

3. Copy both variants into it:

   ```sh
   cp Ports/xed/dist/day/inglenook-day.xml Ports/xed/dist/night/inglenook-night.xml ~/.local/share/xed/styles/
   ```

4. Close every xed window, then start xed again.
5. Pick the scheme, and the light or dark window around it. For Day:

   ```sh
   gsettings set org.x.editor.preferences.editor scheme "inglenook-day"
   gsettings set org.x.editor.preferences.editor prefer-dark-theme false
   ```

   For Night:

   ```sh
   gsettings set org.x.editor.preferences.editor scheme "inglenook-night"
   gsettings set org.x.editor.preferences.editor prefer-dark-theme true
   ```

   Or in xed: open **Edit** > **Preferences** and go to the **Theme** tab. Under **Style scheme**, choose **Inglenook Day** or **Inglenook Night**. Under **Dark theme**, turn **Use dark theme variant (if available)** on for Night or off for Day.

The **+** button under the scheme list (**Install scheme**) does steps 2 and 3 for you, one file at a time.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day.xml`](dist/day/inglenook-day.xml)
- Inglenook Night: [`dist/night/inglenook-night.xml`](dist/night/inglenook-night.xml)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. In **Edit** > **Preferences**, on the **Editor** tab, turn off **Use the system fixed width font** under **Font**.
2. Click the font button that appears and pick **FiraCode Nerd Font Mono**.

Or set it from a terminal. The number is the size:

```sh
gsettings set org.x.editor.preferences.editor use-default-font false
gsettings set org.x.editor.preferences.editor editor-font "FiraCode Nerd Font Mono 12"
```

## Check that it worked

Open a source file. The background matches the variant, keywords and strings take soft, earthy colors, and the line numbers sit on a slightly darker strip. Turn on **Highlight the current line** and **Display overview map** in **Preferences** to see the rest of the scheme.

## Switch between Day and Night

1. In **Edit** > **Preferences**, on the **Theme** tab, choose the other scheme under **Style scheme**.
2. Turn **Use dark theme variant (if available)** on for Night or off for Day.

Or from a terminal. For Day:

```sh
gsettings set org.x.editor.preferences.editor scheme "inglenook-day"
gsettings set org.x.editor.preferences.editor prefer-dark-theme false
```

For Night:

```sh
gsettings set org.x.editor.preferences.editor scheme "inglenook-night"
gsettings set org.x.editor.preferences.editor prefer-dark-theme true
```

## Switch automatically

### Linux

**Coming soon...**

## Uninstall

1. In **Edit** > **Preferences**, on the **Theme** tab, choose another scheme, such as **Xed**. Or put the scheme and the window back to their defaults from a terminal:

   ```sh
   gsettings reset org.x.editor.preferences.editor scheme
   gsettings reset org.x.editor.preferences.editor prefer-dark-theme
   ```

2. Delete both files:

   ```sh
   rm -f ~/.local/share/xed/styles/inglenook-day.xml ~/.local/share/xed/styles/inglenook-night.xml
   ```

   Or, on the **Theme** tab, select **Inglenook Day** and click the **-** button (**Remove scheme**), then do the same for **Inglenook Night**.

## Troubleshooting

- **The schemes are not in the list**: the files are in the wrong folder, or xed was open when you saved them. Check the folder name, then close every xed window and start it again.
- **Night looks dark only in the text area**: turn on **Use dark theme variant (if available)**, so the window around the text is dark too.

## Known limits

- The window around the text (title bar, menus, toolbar, tabs, search bar and side panel) follows your system's GTK theme. On Linux, the Inglenook GTK port covers it.
- The match you jumped to in a search is shown as selected text, so it looks like a selection rather than a stronger highlight.
- The right margin and the shaded part of the overview map are drawn see-through by the editor, so they show a faint tint of the color behind them.
- If the Inglenook port for Meld is also installed, xed uses Meld's copy of the scheme. The two look the same in xed.

## Sources

- [GtkSourceView style scheme format](https://gnome.pages.gitlab.gnome.org/gtksourceview/gtksourceview5/style-reference.html)
- [xed source: where it looks for schemes (`xed/xed-dirs.c`, `xed/xed-app.c`) and Preferences (`xed-preferences-dialog.ui`)](https://github.com/linuxmint/xed)
