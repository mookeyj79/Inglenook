# Inglenook for fzf

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** fzf 0.44.1 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

The same file also colors the interactive picker of [zoxide](https://github.com/ajeetdsouza/zoxide) (`zi`, or `cdi` with `--cmd cd`), which runs fzf.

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

- fzf 0.41 or later. Check with `fzf --version`.
- A terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others).

## Install

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/fzf/dist/day/fzf.sh ~/.config/inglenook/fzf.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/fzf/dist/night/fzf.sh ~/.config/inglenook/fzf.sh
   ```

3. Load it from your shell's startup file. This adds the line once, at the end, after any line that sets `FZF_DEFAULT_OPTS`.

   For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/fzf.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/fzf.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/fzf.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/fzf.sh' >> ~/.bashrc
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/fzf/dist/day/fzf.ps1 ~/.config/inglenook/fzf.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/fzf/dist/night/fzf.ps1 ~/.config/inglenook/fzf.ps1
   ```

3. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end, after any line that sets `FZF_DEFAULT_OPTS`:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/fzf.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/fzf.ps1" }
   ```

4. Open a new PowerShell window.

### Setting the variable another way

The file sets one environment variable, `FZF_DEFAULT_OPTS`. To set it yourself (Windows system variables, a dotfiles manager), copy the value between the single quotes from the file for your variant.

Files to use:

- Inglenook Day: `dist/day/fzf.sh` (Zsh, Bash) or `dist/day/fzf.ps1` (PowerShell)
- Inglenook Night: `dist/night/fzf.sh` (Zsh, Bash) or `dist/night/fzf.ps1` (PowerShell)

## Set the font

fzf draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `ls | fzf`. The list sits on the theme's background, the line under the pointer has a soft amber band, and the prompt and pointer are amber.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   Zsh or Bash, to Day:

   ```sh
   cp Ports/fzf/dist/day/fzf.sh ~/.config/inglenook/fzf.sh
   ```

   Zsh or Bash, to Night:

   ```sh
   cp Ports/fzf/dist/night/fzf.sh ~/.config/inglenook/fzf.sh
   ```

   PowerShell, to Day:

   ```powershell
   Copy-Item Ports/fzf/dist/day/fzf.ps1 ~/.config/inglenook/fzf.ps1
   ```

   PowerShell, to Night:

   ```powershell
   Copy-Item Ports/fzf/dist/night/fzf.ps1 ~/.config/inglenook/fzf.ps1
   ```

2. Open a new terminal.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Zsh or Bash

1. Remove the theme's line from your shell's startup file. The command saves a copy of the file first, ending in `.inglenook-bak`.

   For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/fzf.sh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/fzf.sh' ~/.bashrc.inglenook-bak > ~/.bashrc
   ```

2. Delete the theme file:

   ```sh
   rm -f ~/.config/inglenook/fzf.sh
   ```

3. Open a new terminal. fzf is back to its own colors.

### PowerShell

1. Remove the theme's line from your profile. The command saves a copy of your profile first, ending in `.inglenook-bak`.

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/fzf.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   ```

2. Delete the theme file:

   ```powershell
   Remove-Item ~/.config/inglenook/fzf.ps1 -ErrorAction Ignore
   ```

3. Open a new PowerShell window. fzf is back to its own colors.

## Troubleshooting

- **Your own fzf options stopped working**: the file sets `FZF_DEFAULT_OPTS`, which replaces a value set before it. Add your options after the line that loads the file: `export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS --height=40%"` (Zsh, Bash) or `$env:FZF_DEFAULT_OPTS += ' --height=40%'` (PowerShell).
- **zoxide's picker is not themed**: if you set `_ZO_FZF_OPTS`, zoxide hands fzf that instead of `FZF_DEFAULT_OPTS`. Start it with the theme's value: `export _ZO_FZF_OPTS="$FZF_DEFAULT_OPTS --height=45%"`.
- **fzf says "invalid color specification"**: your fzf is older than 0.41. Update it.
- **Colors look wrong or banded**: your terminal shows only 256 colors. Turn on 24-bit color in the terminal, or use one that has it.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- The cursor in the query line is drawn by your terminal, so it takes the terminal's color.
- Colored output from a preview command (such as `bat` or `ls --color`) keeps that tool's own colors.

## Sources

- [fzf README: environment variables](https://github.com/junegunn/fzf#environment-variables)
- [fzf man page: `--color`](https://github.com/junegunn/fzf/blob/master/man/man1/fzf.1)
- [fzf color schemes wiki](https://github.com/junegunn/fzf/wiki/Color-schemes)
- [zoxide README: `_ZO_FZF_OPTS`](https://github.com/ajeetdsouza/zoxide#environment-variables)
