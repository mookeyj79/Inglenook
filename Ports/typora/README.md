# Inglenook for Typora

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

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
- FiraCode Nerd Font Mono installed, for code (see [Set the font](#set-the-font))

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

2. In Typora, open **File > Preferences**, go to **Appearance**, and click **Open Theme Folder**. Your file manager opens Typora's `themes` folder.
3. Copy the folder's path from the file manager. Put it where `<theme folder>` is:

   ```sh
   themes="<theme folder>"
   ```

4. Copy the Day and Night themes into it. Keep the file names as they are: Typora ignores theme files with capital letters or spaces in their names.

   ```sh
   cp Ports/typora/dist/day/inglenook-day.css "$themes/"
   cp Ports/typora/dist/night/inglenook-night.css "$themes/"
   ```

5. Quit Typora and open it again.
6. Open the **Themes** menu and pick **Inglenook Day** or **Inglenook Night**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.css`
- Inglenook Night: `dist/night/inglenook-night.css`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

The theme sets FiraCode Nerd Font Mono for inline code, code blocks, and source code mode. Typora has no font setting of its own, so there is nothing to change: once the font is installed, restart Typora and code uses it.

Body text keeps Typora's own default font. To use another one, such as Ubuntu Sans:

1. Create one small CSS file for each variant in the theme folder. Set `themes` first, as in [Install](#install). These commands leave a file you already have alone; if you have one, add the `#write` line to it yourself.

   On Windows, in PowerShell:

   ```powershell
   foreach ($file in "$themes\inglenook-day.user.css", "$themes\inglenook-night.user.css") {
       if (-not (Test-Path $file)) { Set-Content $file '#write { font-family: "Ubuntu Sans", sans-serif; }' }
   }
   ```

   On macOS and Linux:

   ```sh
   for file in "$themes/inglenook-day.user.css" "$themes/inglenook-night.user.css"; do
     [ -e "$file" ] || echo '#write { font-family: "Ubuntu Sans", sans-serif; }' > "$file"
   done
   ```

2. Restart Typora.

Typora loads a `<theme>.user.css` file after its theme, so your font survives updates to the theme file.

## Check that it worked

The page is a soft off-white in Day or a warm dark brown in Night. Links and the text cursor are amber, and code blocks are colored with keywords, strings, and numbers each in their own color.

## Switch between Day and Night

1. Open the **Themes** menu.
2. Pick **Inglenook Day** or **Inglenook Night**.

## Switch automatically

### Windows and macOS

**Follows the system by itself.**

1. Open preferences and go to **Appearance**.
2. Set the theme for light mode to **Inglenook Day** and the theme for dark mode to **Inglenook Night**.

### Linux

**Coming soon...**

## Uninstall

1. Open the **Themes** menu and pick another theme, such as **Github**.
2. Quit Typora.
3. Delete the theme files, and the font files if you made them. Set `themes` first, as in [Install](#install).

   On Windows, in PowerShell:

   ```powershell
   Remove-Item "$themes\inglenook-day.css", "$themes\inglenook-night.css" -ErrorAction Ignore
   Remove-Item "$themes\inglenook-day.user.css", "$themes\inglenook-night.user.css" -ErrorAction Ignore
   ```

   On macOS and Linux:

   ```sh
   rm -f "$themes/inglenook-day.css" "$themes/inglenook-night.css"
   rm -f "$themes/inglenook-day.user.css" "$themes/inglenook-night.user.css"
   ```

## Troubleshooting

- **The theme is not in the Themes menu**: check that the files sit directly in the theme folder, not in a subfolder, and that their names are all lowercase. Then restart Typora.
- **Code is not in FiraCode Nerd Font Mono**: the font is not installed, or Typora was open while you installed it. Install it and restart Typora.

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
