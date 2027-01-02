# Inglenook for Typora

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Typora on Linux Mint\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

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

- Typora 1.0 or later, on Windows, macOS, or Linux
- Ubuntu Sans installed, for text, and FiraCode Nerd Font Mono, for code (see [Set the font](#set-the-font))

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. In Typora, open **File > Preferences**, go to **Appearance**, and click **Open Theme Folder**. File Explorer opens Typora's `themes` folder.
3. Click the address bar in File Explorer and copy the path. Put it where `<theme folder>` is:

   ```powershell
   $themes = "<theme folder>"
   ```

4. Copy the Day and Night themes into it. Keep the file names as they are: Typora ignores theme files with capital letters or spaces in their names.

   ```powershell
   Copy-Item Ports/typora/dist/day/inglenook-day.css $themes
   Copy-Item Ports/typora/dist/night/inglenook-night.css $themes
   ```

5. Quit Typora and open it again.
6. Open the **Themes** menu and pick **Inglenook Day** or **Inglenook Night**.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Set the theme folder. This is the usual one:

   ```sh
   themes="$HOME/Library/Application Support/abnerworks.Typora/themes"
   ```

   To check it, open **Typora > Settings** (Cmd+,), go to **Appearance**, and click **Open Theme Folder**. If another folder opens, use its path instead.

3. Copy the Day and Night themes into it. Keep the file names as they are: Typora ignores theme files with capital letters or spaces in their names.

   ```sh
   cp Ports/typora/dist/day/inglenook-day.css "$themes/"
   cp Ports/typora/dist/night/inglenook-night.css "$themes/"
   ```

4. Quit Typora and open it again.
5. Open the **Themes** menu and pick **Inglenook Day** or **Inglenook Night**.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Set the theme folder. This is the usual one:

   ```sh
   themes="$HOME/.config/Typora/themes"
   ```

   To check it, open **File > Preferences**, go to **Appearance**, and click **Open Theme Folder**. If another folder opens, as it can with the Flatpak version, use its path instead.

3. Copy the Day and Night themes into it. Keep the file names as they are: Typora ignores theme files with capital letters or spaces in their names.

   ```sh
   cp Ports/typora/dist/day/inglenook-day.css "$themes/"
   cp Ports/typora/dist/night/inglenook-night.css "$themes/"
   ```

4. Quit Typora and open it again.
5. Open the **Themes** menu and pick **Inglenook Day** or **Inglenook Night**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.css`
- Inglenook Night: `dist/night/inglenook-night.css`

## Set the font

The theme sets both fonts itself, so there is nothing to change in Typora:

- **Ubuntu Sans** for text. Linux Mint 22 and later already has it.
- **FiraCode Nerd Font Mono** for inline code, code blocks, and source code mode.

If either is not installed yet, follow [Font](../../README.md#font) in the main README, then restart Typora. Without them, Typora uses a plain system font.

## Check that it worked

The page is a soft off-white in Day or a warm dark brown in Night. Links and the text cursor are amber, and code blocks are colored with keywords, strings, and numbers each in their own color.

## Switch between Day and Night

1. Open the **Themes** menu.
2. Pick **Inglenook Day** or **Inglenook Night**.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Open preferences, go to **Appearance**, and find **Themes**.
2. Turn on **Use separate theme in dark mode**.
3. Set **Light Theme** to **Inglenook Day** and **Dark Theme** to **Inglenook Night**.

## Uninstall

1. Open the **Themes** menu and pick another theme, such as **Github**.
2. Quit Typora.
3. Delete the theme files. Set `themes` first, as in [Install](#install).

   On Windows, in PowerShell:

   ```powershell
   Remove-Item "$themes\inglenook-day.css", "$themes\inglenook-night.css" -ErrorAction Ignore
   ```

   On macOS and Linux:

   ```sh
   rm -f "$themes/inglenook-day.css" "$themes/inglenook-night.css"
   ```

## Troubleshooting

- **The theme is not in the Themes menu**: check that the files sit directly in the theme folder, not in a subfolder, and that their names are all lowercase. Then restart Typora.
- **Text is not in Ubuntu Sans, or code is not in FiraCode Nerd Font Mono**: the font is not installed, or Typora was open while you installed it. Install it and restart Typora.

## Known limits

- Diagrams (Mermaid, flowcharts, sequence diagrams) keep Typora's own colors.
- Math formulas are drawn in the text color only.
- Some window parts drawn by the system, such as the macOS title bar and native menus, keep the system's colors.

## Sources

- [Write Custom Theme for Typora](https://theme.typora.io/doc/Write-Custom-Theme/) (Typora)
- [Install Theme](https://theme.typora.io/doc/Install-Theme/) (Typora)
- [Code Block Styles](https://support.typora.io/Code-Block-Styles/) (Typora)
- [Dark Mode](https://support.typora.io/Dark-Mode/) (Typora)
- Structure informed by the [Rosé Pine theme for Typora](https://github.com/rose-pine/typora) (MIT License, Copyright (c) Rosé Pine)
