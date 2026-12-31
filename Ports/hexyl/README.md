# Inglenook for hexyl

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** hexyl 0.17.0 on Linux Mint 22.3\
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

- hexyl 0.17 or newer. Check with `hexyl --version`. Debian and Ubuntu ship an older hexyl that ignores these colors: get 0.17 from the [release page](https://github.com/sharkdp/hexyl/releases), or with `cargo install hexyl`, Homebrew, or Scoop.
- A terminal that shows 24-bit color, such as Windows Terminal or GNOME Terminal. For the full look, theme the terminal with Inglenook too.

## Install

hexyl reads its colors from environment variables. The theme is a file that sets them, which your shell loads when it starts.

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` and copy the file for your variant into it. For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/hexyl/dist/day/hexyl.sh ~/.config/inglenook/hexyl.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/hexyl/dist/night/hexyl.sh ~/.config/inglenook/hexyl.sh
   ```

3. Load it when your shell starts. This adds one line to the end of your startup file, unless the line is already there. For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/hexyl.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/hexyl.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/hexyl.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/hexyl.sh' >> ~/.bashrc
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
   Copy-Item Ports/hexyl/dist/day/hexyl.ps1 ~/.config/inglenook/hexyl.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/hexyl/dist/night/hexyl.ps1 ~/.config/inglenook/hexyl.ps1
   ```

3. Load it when PowerShell starts. This creates your profile if you have none, and adds one line to the end of it, unless the line is already there:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/hexyl.ps1' -Quiet)) { Add-Content $PROFILE '', '. ~/.config/inglenook/hexyl.ps1' }
   ```

4. Open a new PowerShell window.

### Setting the variables another way

Copy the `HEXYL_COLOR_*` lines from [`dist/day/hexyl.sh`](dist/day/hexyl.sh) for Inglenook Day or [`dist/night/hexyl.sh`](dist/night/hexyl.sh) for Inglenook Night.

Files to use:

- Inglenook Day: `dist/day/hexyl.sh`, `dist/day/hexyl.ps1`
- Inglenook Night: `dist/night/hexyl.sh`, `dist/night/hexyl.ps1`

## Set the font

hexyl uses your terminal's font. Set it there, for example in Windows Terminal under **Settings**, your profile, **Appearance**, **Font face**, or in GNOME Terminal under **Preferences**, your profile, **Text**, **Custom font**.

1. Pick **FiraCode Nerd Font Mono**. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `hexyl --print-color-table`. Each kind of byte shows in its own color: null bytes and the offset column quiet, text green, other ASCII bytes a terracotta brown, and bytes above 0x7F a soft purple.

## Switch between Day and Night

1. Copy the other variant's file over the one you have. Run this from the `Inglenook` folder you cloned. In Zsh or Bash, for Night:

   ```sh
   cp Ports/hexyl/dist/night/hexyl.sh ~/.config/inglenook/hexyl.sh
   ```

   For Day:

   ```sh
   cp Ports/hexyl/dist/day/hexyl.sh ~/.config/inglenook/hexyl.sh
   ```

   In PowerShell, for Night:

   ```powershell
   Copy-Item Ports/hexyl/dist/night/hexyl.ps1 ~/.config/inglenook/hexyl.ps1
   ```

   For Day:

   ```powershell
   Copy-Item Ports/hexyl/dist/day/hexyl.ps1 ~/.config/inglenook/hexyl.ps1
   ```

2. Open a new terminal.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the line from your startup file. In Zsh or Bash, this saves a copy of the file first, with `.inglenook.bak` at the end of its name. For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/hexyl.sh' ~/.zshrc.inglenook.bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/hexyl.sh' ~/.bashrc.inglenook.bak > ~/.bashrc
   ```

   In PowerShell, open your profile (on macOS and Linux, open `$PROFILE` in any editor), delete the `. ~/.config/inglenook/hexyl.ps1` line, and save:

   ```powershell
   notepad $PROFILE
   ```

2. Delete the theme from `~/.config/inglenook/`. In Zsh or Bash:

   ```sh
   rm -f ~/.config/inglenook/hexyl.sh
   ```

   In PowerShell:

   ```powershell
   if (Test-Path ~/.config/inglenook/hexyl.ps1) { Remove-Item ~/.config/inglenook/hexyl.ps1 }
   ```

3. Open a new terminal. hexyl is back to its own colors.

## Troubleshooting

- **The colors did not change**: run `hexyl --version`. Versions before 0.17 ignore the variables.
- **The colors look wrong or too bright**: your terminal may not show 24-bit color. Use a terminal that does.
- **No colors at all**: the `NO_COLOR` variable is set, or the output is not going to a terminal. Use `hexyl --color=always` to force them.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- The background, the border lines, and the help text come from your terminal, not from this theme.
- `--color-scheme gradient` uses hexyl's own fixed colors and ignores the theme.
- Whitespace shows its color only in the hex columns; in the text column it is a dot or a blank.

## Sources

- [hexyl README: Configuration](https://github.com/sharkdp/hexyl#configuration)
- [hexyl releases](https://github.com/sharkdp/hexyl/releases)
