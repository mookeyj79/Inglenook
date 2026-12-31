# Inglenook for Meld

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Meld 3.22.2 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This port is a color scheme for Meld's file comparison: the text, the line numbers, syntax highlighting, and the colored blocks that mark inserted, changed and conflicting lines.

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

- Meld 3.20 or newer (it uses GtkSourceView 4).
- Nothing else to install.

## Install

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder for color schemes, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\gtksourceview-4\styles"
   ```

3. Copy both variants into it:

   ```powershell
   Copy-Item Ports/meld/dist/day/inglenook-day.xml, Ports/meld/dist/night/inglenook-night.xml "$env:LOCALAPPDATA\gtksourceview-4\styles"
   ```

4. Close Meld if it is open, then start it again.
5. Open the menu (the button with three lines at the top right) and choose **Preferences**.
6. Go to the **Editor** tab.
7. Under **Syntax highlighting color scheme:**, choose **Inglenook Day** or **Inglenook Night**.
8. For Inglenook Night, turn on **Prefer dark theme** on the same tab. For Inglenook Day, turn it off.
9. Close the Preferences window.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder for color schemes, if it is not there yet:

   ```sh
   mkdir -p ~/.local/share/gtksourceview-4/styles
   ```

3. Copy both variants into it:

   ```sh
   cp Ports/meld/dist/day/inglenook-day.xml Ports/meld/dist/night/inglenook-night.xml ~/.local/share/gtksourceview-4/styles/
   ```

4. Close Meld if it is open, then start it again.
5. Pick the scheme, and the light or dark window around it. For Day:

   ```sh
   gsettings set org.gnome.meld style-scheme "inglenook-day"
   gsettings set org.gnome.meld prefer-dark-theme false
   ```

   For Night:

   ```sh
   gsettings set org.gnome.meld style-scheme "inglenook-night"
   gsettings set org.gnome.meld prefer-dark-theme true
   ```

   Or in Meld: open the menu (the button with three lines at the top right), choose **Preferences**, and go to the **Editor** tab. Under **Syntax highlighting color scheme:**, choose **Inglenook Day** or **Inglenook Night**. On the same tab, turn **Prefer dark theme** on for Night or off for Day.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day.xml`](dist/day/inglenook-day.xml)
- Inglenook Night: [`dist/night/inglenook-night.xml`](dist/night/inglenook-night.xml)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. In **Preferences**, on the **Editor** tab, turn off **Use the system fixed width font**.
2. Click the button next to **Editor font:** and pick **FiraCode Nerd Font Mono**.

Or, on Linux, set it from a terminal. The number is the size:

```sh
gsettings set org.gnome.meld use-system-font false
gsettings set org.gnome.meld custom-font "FiraCode Nerd Font Mono 12"
```

## Check that it worked

Compare two files. The background matches the variant, inserted lines sit on a soft green block, changed lines on a soft yellow block, and the line numbers are a quiet gray.

## Switch between Day and Night

1. In **Preferences**, on the **Editor** tab, choose the other scheme under **Syntax highlighting color scheme:**.
2. Turn **Prefer dark theme** on for Night or off for Day.

Or, on Linux, from a terminal. For Day:

```sh
gsettings set org.gnome.meld style-scheme "inglenook-day"
gsettings set org.gnome.meld prefer-dark-theme false
```

For Night:

```sh
gsettings set org.gnome.meld style-scheme "inglenook-night"
gsettings set org.gnome.meld prefer-dark-theme true
```

## Switch automatically

### Windows and Linux

**Coming soon...**

## Uninstall

1. In **Preferences**, on the **Editor** tab, choose another scheme, such as **Meld base**. Or, on Linux, put the scheme and the window back to their defaults from a terminal:

   ```sh
   gsettings reset org.gnome.meld style-scheme
   gsettings reset org.gnome.meld prefer-dark-theme
   ```

2. Delete both files. On Windows, in PowerShell:

   ```powershell
   Remove-Item "$env:LOCALAPPDATA\gtksourceview-4\styles\inglenook-day.xml", "$env:LOCALAPPDATA\gtksourceview-4\styles\inglenook-night.xml" -ErrorAction SilentlyContinue
   ```

   On Linux:

   ```sh
   rm -f ~/.local/share/gtksourceview-4/styles/inglenook-day.xml ~/.local/share/gtksourceview-4/styles/inglenook-night.xml
   ```

## Troubleshooting

- **The schemes are not in the list**: the files are in the wrong folder or Meld was open when you saved them. Check the folder name (`gtksourceview-4`, not `gtksourceview-3.0` or `-5`), then restart Meld.
- **Night looks dark only in the text area**: turn on **Prefer dark theme**, so the window around the text is dark too.

## Known limits

- The window around the comparison (title bar, toolbar, tabs, the file and folder lists) follows your system's GTK theme. On Linux, the Inglenook GTK port covers it.
- Meld shows deleted lines with the same green block as inserted ones. That is how Meld draws a deletion, and no scheme can change it.
- The highlight on the current change block is switched off, so the block keeps its own color.

## Sources

- [GtkSourceView style scheme format](https://gnome.pages.gitlab.gnome.org/gtksourceview/gtksourceview5/style-reference.html)
- [Meld source: diff styles (`meld/style.py`) and Preferences (`preferences.ui`)](https://gitlab.gnome.org/GNOME/meld)
