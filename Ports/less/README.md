# Inglenook for less

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** less 590 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- less 581 or later. Run `less --version` to check. On Windows, less comes with Git for Windows.
- Your terminal set to Inglenook in the same variant, such as [GNOME Terminal](../gnome-terminal/README.md). less only picks from the terminal's 16 colors, so the terminal decides how they look.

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
   cp Ports/less/dist/day/less.sh ~/.config/inglenook/less.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/less/dist/night/less.sh ~/.config/inglenook/less.sh
   ```

3. Load it from your shell's startup file. This adds the line once, at the end, after anything that sets `LESS`.

   For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/less.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/less.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/less.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/less.sh' >> ~/.bashrc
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
   Copy-Item Ports/less/dist/day/less.ps1 ~/.config/inglenook/less.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/less/dist/night/less.ps1 ~/.config/inglenook/less.ps1
   ```

3. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end, after anything that sets `LESS`:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/less.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/less.ps1" }
   ```

4. Open a new PowerShell window.

### Setting the variable another way

The file adds these options to the end of `LESS`, and adds `-R` first when `LESS` was empty. Use them as they are if you set `LESS` yourself. Each `-D` option ends with `$`, which tells less where its color ends.

- Inglenook Day: `--use-color -DPkW$ -DSWb$ -DEr$ -DNK$ -DMc$ -DBK$ -DCK$ -DRK$ -DWkW$ -Dd+b$ -Du+c$`
- Inglenook Night: `--use-color -DPWk$ -DSkb$ -DEr$ -DNK$ -DMc$ -DBK$ -DCK$ -DRK$ -DWWk$ -Dd+b$ -Du+c$`

Files to use:

- Inglenook Day: `dist/day/less.sh`, `dist/day/less.ps1`
- Inglenook Night: `dist/night/less.sh`, `dist/night/less.ps1`

## Set the font

less uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal, as its Inglenook guide shows. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

1. Run `echo $LESS` (or `$env:LESS` in PowerShell). It ends with the options above.
2. Run `man less` and type `/color`. Headings and options are blue, arguments are cyan and underlined, and every match is a solid blue block.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   Zsh or Bash, to Day:

   ```sh
   cp Ports/less/dist/day/less.sh ~/.config/inglenook/less.sh
   ```

   Zsh or Bash, to Night:

   ```sh
   cp Ports/less/dist/night/less.sh ~/.config/inglenook/less.sh
   ```

   PowerShell, to Day:

   ```powershell
   Copy-Item Ports/less/dist/day/less.ps1 ~/.config/inglenook/less.ps1
   ```

   PowerShell, to Night:

   ```powershell
   Copy-Item Ports/less/dist/night/less.ps1 ~/.config/inglenook/less.ps1
   ```

2. Switch your terminal to the same variant.

3. Open a new terminal.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Zsh or Bash

1. Remove the theme's line from your shell's startup file. The command saves a copy of the file first, ending in `.inglenook-bak`.

   For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/less.sh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/less.sh' ~/.bashrc.inglenook-bak > ~/.bashrc
   ```

2. Delete the theme file:

   ```sh
   rm -f ~/.config/inglenook/less.sh
   ```

3. Open a new terminal. less is back to its own look.

### PowerShell

1. Remove the theme's line from your profile. The command saves a copy of your profile first, ending in `.inglenook-bak`.

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/less.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   ```

2. Delete the theme file:

   ```powershell
   Remove-Item ~/.config/inglenook/less.ps1 -ErrorAction Ignore
   ```

3. Open a new PowerShell window. less is back to its own look.

## Troubleshooting

- **less says "Invalid color string"**: an option before the Inglenook ones in `LESS` takes a string and does not end with `$`. Add `$` after it.
- **Raw codes such as `ESC[31m` show in git or man output**: `LESS` lost `-R`. Add `-R` to the start of `LESS`.
- **Colors look wrong**: the terminal is not set to Inglenook, or not to the same variant.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- less shows only the terminal's 16 colors, so its colors are approximate: they match Inglenook only in a terminal set to Inglenook.
- less cannot set the background. It is the terminal's.
- Search matches are a solid block, not a soft tint, and the match you jumped to looks the same as the others.
- On Windows, the bold and underline colors also apply to bold and underlined text from other programs, such as `git diff`.
- Text that a program already colored, such as `git log` output, keeps its own colors.

## Sources

- [less manual: the -D and --use-color options, and the LESS variable](https://github.com/gwsw/less/blob/master/less.nro.VER)
- [less home page](https://www.greenwoodsoftware.com/less/)
