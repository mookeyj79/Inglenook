# Inglenook for PowerShell

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** PowerShell 7.6.10 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Colors the output PowerShell formats itself through `$PSStyle`: errors, warnings, verbose and debug messages, table headers and list labels, progress bars, and file and folder names from `Get-ChildItem`. The colors of the command line as you type come from PSReadLine, which has its own port.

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

- PowerShell 7.4 or later. Check with `$PSVersionTable.PSVersion`. Windows PowerShell 5.1 has no `$PSStyle`.
- A terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others).

## Install

Run these commands in PowerShell 7. They are the same on Windows, macOS and Linux.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/powershell/dist/day/psstyle.ps1 ~/.config/inglenook/psstyle.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/powershell/dist/night/psstyle.ps1 ~/.config/inglenook/psstyle.ps1
   ```

3. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/psstyle.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/psstyle.ps1" }
   ```

4. Open a new PowerShell window.

Files to use:

- Inglenook Day: `dist/day/psstyle.ps1`
- Inglenook Night: `dist/night/psstyle.ps1`

## Set the font

PowerShell draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `Get-ChildItem`. The column headers are blue, folder names are blue and bold with no colored block behind them, and `.ps1` files are a soft rose. Run `Write-Warning 'test'`: the warning is a muted yellow.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   To Day:

   ```powershell
   Copy-Item Ports/powershell/dist/day/psstyle.ps1 ~/.config/inglenook/psstyle.ps1
   ```

   To Night:

   ```powershell
   Copy-Item Ports/powershell/dist/night/psstyle.ps1 ~/.config/inglenook/psstyle.ps1
   ```

2. Open a new PowerShell window.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme's line from your profile. The command saves a copy of your profile first, ending in `.inglenook-bak`.

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/psstyle.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   ```

2. Delete the theme file:

   ```powershell
   Remove-Item ~/.config/inglenook/psstyle.ps1 -ErrorAction Ignore
   ```

3. Open a new PowerShell window. PowerShell's own colors are back.

## Troubleshooting

- **"cannot be loaded because running scripts is disabled" or "is not digitally signed"**: on Windows, a file from a downloaded ZIP is blocked until you run `Unblock-File ~/.config/inglenook/psstyle.ps1`. If scripts are off altogether, allow your own with `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- **Nothing changed**: check `$PSVersionTable.PSVersion`. On versions before 7.4 the file does nothing. Also check that you opened the profile of the PowerShell you run: `$PROFILE` differs between PowerShell 7 and Windows PowerShell, and between terminals and editors.
- **Colors look wrong or banded**: your terminal shows only 256 colors. Turn on 24-bit color in the terminal, or use one that has it.
- **No colors at all**: `NO_COLOR` is set, or `TERM` is `xterm` or `dumb`, which make PowerShell print plain text.

## Known limits

- The command line as you type is colored by PSReadLine, not by this file.
- Only `Get-ChildItem` file names are colored by kind: folders, links, programs, archives and PowerShell files. Other files keep the text color.
- `Select-String` marks matches by swapping text and background colors, not with a theme color.
- `Show-Markdown` has its own colors, set with `Set-MarkdownOption`.
- Output from other programs, such as `git` or `ls`, keeps that program's own colors.

## Sources

- [about_ANSI_Terminals: `$PSStyle`](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_ansi_terminals)
- [about_Profiles](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_profiles)
- [about_Execution_Policies](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_execution_policies)
