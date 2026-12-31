# Inglenook for bat

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** bat 0.26.1 on Linux Mint 22.3\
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

- bat 0.25 or later, so it can pick Day or Night from your terminal's background. On an older bat, see [Switch between Day and Night](#switch-between-day-and-night).
- On Debian and Ubuntu the command is `batcat` instead of `bat`. Use `batcat` in every step below.
- Your terminal should use Inglenook too. bat colors the text, but the background, the change marks in the margin, and the font come from the terminal.

## Install

bat keeps its themes in a `themes` folder inside its settings folder. That is usually `~/.config/bat` on Linux and macOS, and `%APPDATA%\bat` on Windows. The commands ask bat for the right place, with `bat --config-dir` and `bat --config-file`.

### Linux and macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the `themes` folder, if it is not there yet:

   ```sh
   mkdir -p "$(bat --config-dir)/themes"
   ```

3. Copy both theme files into it. Keep their names: bat names a theme after its file.

   ```sh
   cp "Ports/bat/dist/day/Inglenook Day.tmTheme" "Ports/bat/dist/night/Inglenook Night.tmTheme" "$(bat --config-dir)/themes/"
   ```

4. Have bat read the new themes. It ends with `okay` lines.

   ```sh
   bat cache --build
   ```

5. Create bat's config file, if you have none yet:

   ```sh
   [ -e "$(bat --config-file)" ] || bat --generate-config-file
   ```

6. Tell bat which theme to use on a light and on a dark terminal. This adds two lines to the end of the config file, unless they are already there:

   ```sh
   grep -qxF -- '--theme-light="Inglenook Day"' "$(bat --config-file)" || printf '\n%s\n' '--theme-light="Inglenook Day"' >> "$(bat --config-file)"
   grep -qxF -- '--theme-dark="Inglenook Night"' "$(bat --config-file)" || printf '%s\n' '--theme-dark="Inglenook Night"' >> "$(bat --config-file)"
   ```

7. Look for older theme lines:

   ```sh
   grep -n -- '^--theme=' "$(bat --config-file)"
   ```

   If this prints a line, open the file, delete that line or put a `#` in front of it, and save. It would override the two lines above.

   ```sh
   nano "$(bat --config-file)"
   ```

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the `themes` folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$(bat --config-dir)\themes"
   ```

3. Copy both theme files into it. Keep their names: bat names a theme after its file.

   ```powershell
   Copy-Item "Ports\bat\dist\day\Inglenook Day.tmTheme", "Ports\bat\dist\night\Inglenook Night.tmTheme" "$(bat --config-dir)\themes"
   ```

4. Have bat read the new themes. It ends with `okay` lines.

   ```powershell
   bat cache --build
   ```

5. Create bat's config file, if you have none yet:

   ```powershell
   if (-not (Test-Path (bat --config-file))) { bat --generate-config-file }
   ```

6. Tell bat which theme to use on a light and on a dark terminal. This adds two lines to the end of the config file, unless they are already there:

   ```powershell
   $config = bat --config-file
   if (-not (Select-String -Path $config -SimpleMatch '--theme-light="Inglenook Day"' -Quiet)) { Add-Content $config '', '--theme-light="Inglenook Day"' }
   if (-not (Select-String -Path $config -SimpleMatch '--theme-dark="Inglenook Night"' -Quiet)) { Add-Content $config '--theme-dark="Inglenook Night"' }
   ```

7. Look for older theme lines:

   ```powershell
   Select-String -Path (bat --config-file) -Pattern '^--theme='
   ```

   If this prints a line, open the file, delete that line or put a `#` in front of it, and save. It would override the two lines above.

   ```powershell
   notepad (bat --config-file)
   ```

Files to use:

- Inglenook Day: `dist/day/Inglenook Day.tmTheme`
- Inglenook Night: `dist/night/Inglenook Night.tmTheme`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

bat prints into your terminal, so it uses the terminal's font. Set **FiraCode Nerd Font Mono** in your terminal's settings.

## Check that it worked

1. Run `bat --list-themes`. **Inglenook Day** and **Inglenook Night** are in the list.
2. Run `bat` on any code file. Comments are quiet, strings are green, and the line numbers and frame lines are soft gray.

## Switch between Day and Night

Switch your terminal to Inglenook Day or Night, and bat follows.

To always use one variant, open the config file and put one line in it instead of the two from the install steps. On Linux and macOS:

```sh
nano "$(bat --config-file)"
```

On Windows:

```powershell
notepad (bat --config-file)
```

The line for Day:

```
--theme="Inglenook Day"
```

The line for Night:

```
--theme="Inglenook Night"
```

You can also set it for one shell with the `BAT_THEME` environment variable. bat 0.24 and older only take one of these two ways. In Zsh or Bash, for Day:

```sh
export BAT_THEME="Inglenook Day"
```

For Night:

```sh
export BAT_THEME="Inglenook Night"
```

In PowerShell, for Day:

```powershell
$env:BAT_THEME = 'Inglenook Day'
```

For Night:

```powershell
$env:BAT_THEME = 'Inglenook Night'
```

## Switch automatically

### Windows, macOS and Linux

**Follows your terminal.** bat asks the terminal for its background color every time it runs, and picks Day or Night to match. When your terminal switches, so does bat.

## Uninstall

1. Delete both theme files. On Linux and macOS:

   ```sh
   rm -f "$(bat --config-dir)/themes/Inglenook Day.tmTheme" "$(bat --config-dir)/themes/Inglenook Night.tmTheme"
   ```

   On Windows:

   ```powershell
   Get-ChildItem "$(bat --config-dir)\themes" -Filter 'Inglenook *.tmTheme' | Remove-Item
   ```

2. Open the config file, delete the `--theme-light` and `--theme-dark` lines, or the `--theme` line, and save. On Linux and macOS:

   ```sh
   nano "$(bat --config-file)"
   ```

   On Windows:

   ```powershell
   notepad (bat --config-file)
   ```

3. Have bat forget the themes:

   ```sh
   bat cache --build
   ```

   If the `themes` folder is now empty, run this instead:

   ```sh
   bat cache --clear
   ```

## Troubleshooting

- **The themes are not in `bat --list-themes`**: run `bat cache --build` again, and check that the files are in the `themes` folder inside `bat --config-dir`, not in a folder below it.
- **bat shows Night on a light terminal, or Day on a dark one**: some terminals, and some setups inside tmux or over SSH, do not answer bat's question about the background. Use the one-variant `--theme` line from [Switch between Day and Night](#switch-between-day-and-night).
- **bat says the theme is unknown**: the name in the config file must match the file name exactly, with the capital letters and the space.

## Known limits

- The background is your terminal's own. bat colors the text and one highlighted line, never the whole page.
- The `+`, `~` and `_` change marks in the margin use your terminal's green, yellow and red, not the theme.
- The file name in the header is bold in your terminal's text color.

## Sources

- [bat: Highlighting theme, Adding new themes, and Configuration file](https://github.com/sharkdp/bat#highlighting-theme)
- [Sublime Text: tmTheme color schemes](https://www.sublimetext.com/docs/color_schemes_tmtheme.html)
