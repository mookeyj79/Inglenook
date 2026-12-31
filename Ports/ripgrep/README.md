# Inglenook for ripgrep

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** ripgrep 14.1.0 on Linux Mint 22.3\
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

- ripgrep, in a terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others).
- If you already have a ripgrep config file, you will add the theme's lines to it instead of using the file as is.

## Install

ripgrep reads its settings from the file named by the `RIPGREP_CONFIG_PATH` environment variable. The theme is one such file. If you already have a ripgrep config file of your own, follow [If you already have a ripgrep config file](#if-you-already-have-a-ripgrep-config-file) instead of the two lists before it.

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` and copy the file for your variant into it. For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/ripgrep/dist/day/ripgreprc ~/.config/inglenook/ripgreprc
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/ripgrep/dist/night/ripgreprc ~/.config/inglenook/ripgreprc
   ```

3. Point ripgrep at it when your shell starts. This adds one line to the end of your startup file, unless the line is already there. For Zsh:

   ```sh
   grep -qsxF 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' ~/.zshrc || printf '\n%s\n' 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' ~/.bashrc || printf '\n%s\n' 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' >> ~/.bashrc
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`) and copy the file for your variant into it. For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/ripgrep/dist/day/ripgreprc ~/.config/inglenook/ripgreprc
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/ripgrep/dist/night/ripgreprc ~/.config/inglenook/ripgreprc
   ```

3. Point ripgrep at it when PowerShell starts. This creates your profile if you have none, and adds one line to the end of it, unless the line is already there:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/ripgreprc' -Quiet)) { Add-Content $PROFILE '', '$env:RIPGREP_CONFIG_PATH = "$HOME/.config/inglenook/ripgreprc"' }
   ```

4. Open a new PowerShell window.

### If you already have a ripgrep config file

This adds the theme to the end of the file `RIPGREP_CONFIG_PATH` already points at, and keeps your own settings.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Add the theme to your file. It does nothing if an Inglenook theme is already in there. In Zsh or Bash, for Day:

   ```sh
   grep -q '^# Inglenook .* for ripgrep' "$RIPGREP_CONFIG_PATH" || { echo; cat Ports/ripgrep/dist/day/ripgreprc; } >> "$RIPGREP_CONFIG_PATH"
   ```

   For Night:

   ```sh
   grep -q '^# Inglenook .* for ripgrep' "$RIPGREP_CONFIG_PATH" || { echo; cat Ports/ripgrep/dist/night/ripgreprc; } >> "$RIPGREP_CONFIG_PATH"
   ```

   In PowerShell, for Day:

   ```powershell
   if (-not (Select-String -Path $env:RIPGREP_CONFIG_PATH -Pattern '^# Inglenook .* for ripgrep' -Quiet)) { Add-Content $env:RIPGREP_CONFIG_PATH '', (Get-Content Ports/ripgrep/dist/day/ripgreprc) }
   ```

   For Night:

   ```powershell
   if (-not (Select-String -Path $env:RIPGREP_CONFIG_PATH -Pattern '^# Inglenook .* for ripgrep' -Quiet)) { Add-Content $env:RIPGREP_CONFIG_PATH '', (Get-Content Ports/ripgrep/dist/night/ripgreprc) }
   ```

Files to use:

- Inglenook Day: `dist/day/ripgreprc`
- Inglenook Night: `dist/night/ripgreprc`

## Set the font

ripgrep prints in your terminal's font, so set the font in the terminal. Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads); if it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `rg --column moss` in a folder with text files. File names are blue-green, line and column numbers are gray, and each match is bold on a soft blue-gray band.

`rg --debug moss` shows which config file ripgrep read.

## Switch between Day and Night

1. Copy the other variant's file over the one you have. Run this from the `Inglenook` folder you cloned. In Zsh or Bash, for Night:

   ```sh
   cp Ports/ripgrep/dist/night/ripgreprc ~/.config/inglenook/ripgreprc
   ```

   For Day:

   ```sh
   cp Ports/ripgrep/dist/day/ripgreprc ~/.config/inglenook/ripgreprc
   ```

   In PowerShell, for Night:

   ```powershell
   Copy-Item Ports/ripgrep/dist/night/ripgreprc ~/.config/inglenook/ripgreprc
   ```

   For Day:

   ```powershell
   Copy-Item Ports/ripgrep/dist/day/ripgreprc ~/.config/inglenook/ripgreprc
   ```

If you added the theme to a config file of your own, delete its lines there, from the `# Inglenook` line to the last `--colors` line below it, and add the other variant as in [If you already have a ripgrep config file](#if-you-already-have-a-ripgrep-config-file).

The next `rg` command uses the new colors.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the line from your startup file. In Zsh or Bash, this saves a copy of the file first, with `.inglenook.bak` at the end of its name. For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook.bak &&
   grep -vxF 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' ~/.zshrc.inglenook.bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook.bak &&
   grep -vxF 'export RIPGREP_CONFIG_PATH="$HOME/.config/inglenook/ripgreprc"' ~/.bashrc.inglenook.bak > ~/.bashrc
   ```

   In PowerShell, open your profile (on macOS and Linux, open `$PROFILE` in any editor), delete the `$env:RIPGREP_CONFIG_PATH = "$HOME/.config/inglenook/ripgreprc"` line, and save:

   ```powershell
   notepad $PROFILE
   ```

2. Delete the theme from `~/.config/inglenook/`. In Zsh or Bash:

   ```sh
   rm -f ~/.config/inglenook/ripgreprc
   ```

   In PowerShell:

   ```powershell
   if (Test-Path ~/.config/inglenook/ripgreprc) { Remove-Item ~/.config/inglenook/ripgreprc }
   ```

3. Open a new terminal.

If you added the theme to a config file of your own, delete its lines there instead, from the `# Inglenook` line to the last `--colors` line below it.

## Troubleshooting

- **No colors at all**: ripgrep only colors output to a terminal. Piped output is plain unless you add `--color=always`.
- **`rg: error parsing flag --colors`**: a line was changed or split. Copy the file again.
- **The theme stops working in one command**: `--no-config` on the command line, or a script that sets `RIPGREP_CONFIG_PATH` itself, skips the file.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- ripgrep colors only file names, line and column numbers, and matches. The background and the rest of each line come from your terminal's theme.
- The band behind each match is made for the Inglenook background. On another terminal background it still reads, but looks less even.
- Color names in your own config, such as `match:fg:red`, use the terminal's colors, not the theme's.

## Sources

- [ripgrep user guide: configuration file](https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md#configuration-file)
- [ripgrep `--colors` reference](https://github.com/BurntSushi/ripgrep/blob/master/crates/core/flags/defs.rs) (also `rg --help`)
