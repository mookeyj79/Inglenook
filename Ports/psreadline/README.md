# Inglenook for PSReadLine

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** PSReadLine as shipped with PowerShell 7.6.10 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

PSReadLine is the command line editor in PowerShell. It colors what you type as you type it, and draws the suggestion list.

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

- PowerShell 7, or Windows PowerShell 5.1. Both come with PSReadLine. Check with `(Get-Module PSReadLine).Version`: 2.0 or later colors the command line, 2.2 or later also the suggestion list.
- A terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others).

## Install

Run these commands in PowerShell. They are the same on Windows, macOS and Linux.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/psreadline/dist/day/psreadline.ps1 ~/.config/inglenook/psreadline.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/psreadline/dist/night/psreadline.ps1 ~/.config/inglenook/psreadline.ps1
   ```

3. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end, after any other `Set-PSReadLineOption -Colors` line:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/psreadline.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/psreadline.ps1" }
   ```

4. Open a new PowerShell window.

Windows PowerShell 5.1 and PowerShell 7 each have their own `$PROFILE`. To theme both, run step 3 in each of them.

Files to use:

- Inglenook Day: `dist/day/psreadline.ps1`
- Inglenook Night: `dist/night/psreadline.ps1`

## Set the font

PSReadLine draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Type `Get-Content -Raw ./notes.txt # read it` without pressing Enter. The command is blue, `-Raw` is terracotta and the comment is a soft gray. Press Shift+Left Arrow a few times: the selected text sits on a soft amber band.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   To Day:

   ```powershell
   Copy-Item Ports/psreadline/dist/day/psreadline.ps1 ~/.config/inglenook/psreadline.ps1
   ```

   To Night:

   ```powershell
   Copy-Item Ports/psreadline/dist/night/psreadline.ps1 ~/.config/inglenook/psreadline.ps1
   ```

2. Open a new PowerShell window.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme's line from your profile. The command saves a copy of your profile first, ending in `.inglenook-bak`. If you added it to both PowerShell versions, run this in each of them.

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/psreadline.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   ```

2. Delete the theme file:

   ```powershell
   Remove-Item ~/.config/inglenook/psreadline.ps1 -ErrorAction Ignore
   ```

3. Open a new PowerShell window. PSReadLine is back to its own colors.

## Troubleshooting

- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.
- **"is not digitally signed"**: the file is marked as downloaded, as files from a ZIP are. Run `Unblock-File ~/.config/inglenook/psreadline.ps1`, then open a new window.
- **The colors look wrong or banded**: your terminal shows only 256 colors. Turn on 24-bit color in the terminal, or use one that has it.
- **Your own colors stopped working**: the file sets every PSReadLine color it knows. Put your own `Set-PSReadLineOption -Colors` line after the line that loads the file.

## Known limits

- Brackets, braces, pipes and dots take the color of plain text. PSReadLine has no color for them of their own.
- The count of suggestions by source at the top right of the suggestion list (`<History(1/3)>`) partly keeps PSReadLine's own gray.
- PSReadLine 2.0 and 2.1 (Windows PowerShell 5.1 out of the box) have no suggestion list, so there is nothing there to color. Update PSReadLine to get it: `Install-Module PSReadLine -Scope CurrentUser -Force`.
- Output of commands, error messages and `Get-ChildItem` listings are colored by PowerShell itself, not by PSReadLine.

## Sources

- [Set-PSReadLineOption: `-Colors`](https://learn.microsoft.com/powershell/module/psreadline/set-psreadlineoption#-colors)
- [about_Profiles](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_profiles)
- [about_Execution_Policies](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_execution_policies)
- [PSReadLine source: the color names (`Cmdlets.cs`)](https://github.com/PowerShell/PSReadLine/blob/master/PSReadLine/Cmdlets.cs)
