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

1. Download [`dist/day/inglenook-day.xml`](dist/day/inglenook-day.xml) and [`dist/night/inglenook-night.xml`](dist/night/inglenook-night.xml).
2. Open the folder for color schemes, and create it if it does not exist:
   - Windows: `%LOCALAPPDATA%\gtksourceview-4\styles\`
   - Linux: `~/.local/share/gtksourceview-4/styles/`
3. Save both files in that folder.
4. Close Meld if it is open, then start it again.
5. Open the menu (the button with three lines at the top right) and choose **Preferences**.
6. Go to the **Editor** tab.
7. Under **Syntax highlighting color scheme:**, choose **Inglenook Day** or **Inglenook Night**.
8. For Inglenook Night, turn on **Prefer dark theme** on the same tab. For Inglenook Day, turn it off.
9. Close the Preferences window.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. In **Preferences**, on the **Editor** tab, turn off **Use the system fixed width font**.
2. Click the button next to **Editor font:** and pick **FiraCode Nerd Font Mono**.

## Check that it worked

Compare two files. The background matches the variant, inserted lines sit on a soft green block, changed lines on a soft yellow block, and the line numbers are a quiet gray.

## Switch between Day and Night

1. In **Preferences**, on the **Editor** tab, choose the other scheme under **Syntax highlighting color scheme:**.
2. Turn **Prefer dark theme** on for Night or off for Day.

## Switch automatically

### Windows and Linux

**Coming soon...**

## Uninstall

1. In **Preferences**, on the **Editor** tab, choose another scheme, such as **Meld base**.
2. Delete `inglenook-day.xml` and `inglenook-night.xml` from the folder in Install step 2.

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
