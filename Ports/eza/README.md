# Inglenook for eza

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** eza 0.23.5 on Linux Mint 22.3\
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

- eza 0.19.2 or newer (`eza --version`). Older versions ignore `theme.yml`.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

The port has two files per variant:

- `theme.yml` colors everything eza shows: file names, permissions, sizes, users, dates, and Git status.
- `eza.sh` (Bash and Zsh) or `eza.ps1` (PowerShell) sets `LS_COLORS`, so `ls`, fd, carapace and Zsh's completion list color file names the same way. It is optional for eza itself.

## Install

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create eza's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/eza
   ```

3. If you already have a `theme.yml` of your own, keep a copy of it. This saves it as `theme.yml.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```sh
   if [ -e ~/.config/eza/theme.yml ] && ! grep -q Inglenook ~/.config/eza/theme.yml; then
     cp ~/.config/eza/theme.yml ~/.config/eza/theme.yml.bak
   fi
   ```

4. Copy the file for your variant. The name must stay `theme.yml`.

   For Day:

   ```sh
   cp Ports/eza/dist/day/theme.yml ~/.config/eza/theme.yml
   ```

   For Night:

   ```sh
   cp Ports/eza/dist/night/theme.yml ~/.config/eza/theme.yml
   ```

5. List a folder. Folders, sizes and dates now show in the theme's colors:

   ```sh
   eza -l
   ```

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create eza's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/"Library/Application Support/eza"
   ```

3. If you already have a `theme.yml` of your own, keep a copy of it. This saves it as `theme.yml.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```sh
   if [ -e ~/"Library/Application Support/eza/theme.yml" ] && ! grep -q Inglenook ~/"Library/Application Support/eza/theme.yml"; then
     cp ~/"Library/Application Support/eza/theme.yml" ~/"Library/Application Support/eza/theme.yml.bak"
   fi
   ```

4. Copy the file for your variant. The name must stay `theme.yml`.

   For Day:

   ```sh
   cp Ports/eza/dist/day/theme.yml ~/"Library/Application Support/eza/theme.yml"
   ```

   For Night:

   ```sh
   cp Ports/eza/dist/night/theme.yml ~/"Library/Application Support/eza/theme.yml"
   ```

5. List a folder. Folders, sizes and dates now show in the theme's colors:

   ```sh
   eza -l
   ```

### Windows

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create eza's config folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\eza"
   ```

3. If you already have a `theme.yml` of your own, keep a copy of it. This saves it as `theme.yml.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```powershell
   if ((Test-Path "$env:APPDATA\eza\theme.yml") -and -not (Select-String -Path "$env:APPDATA\eza\theme.yml" -SimpleMatch Inglenook -Quiet)) {
       Copy-Item "$env:APPDATA\eza\theme.yml" "$env:APPDATA\eza\theme.yml.bak"
   }
   ```

4. Copy the file for your variant. The name must stay `theme.yml`.

   For Day:

   ```powershell
   Copy-Item Ports/eza/dist/day/theme.yml "$env:APPDATA\eza\theme.yml"
   ```

   For Night:

   ```powershell
   Copy-Item Ports/eza/dist/night/theme.yml "$env:APPDATA\eza\theme.yml"
   ```

5. List a folder. Folders, sizes and dates now show in the theme's colors:

   ```powershell
   eza -l
   ```

### Color ls and other tools: Zsh or Bash

This part is optional. It also colors `ls`, fd, carapace and Zsh's completion list. If you do not have the `Inglenook` folder yet, get it with step 1 above.

1. In the `Inglenook` folder, copy your variant's file into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/eza/dist/day/eza.sh ~/.config/inglenook/eza.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/eza/dist/night/eza.sh ~/.config/inglenook/eza.sh
   ```

2. Load it from your shell's startup file. This adds the line once, at the end, so it comes after anything else that sets `LS_COLORS` (such as `eval "$(dircolors)"`).

   For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/eza.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/eza.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/eza.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/eza.sh' >> ~/.bashrc
   ```

3. Open a new shell.

### Color ls and other tools: PowerShell

This part is optional. It also colors other tools that read `LS_COLORS`, such as `ls`, fd and carapace. If you do not have the `Inglenook` folder yet, get it with step 1 above.

1. In the `Inglenook` folder, copy your variant's file into `~/.config/inglenook/`.

   For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/eza/dist/day/eza.ps1 ~/.config/inglenook/eza.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/eza/dist/night/eza.ps1 ~/.config/inglenook/eza.ps1
   ```

2. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end, so it comes after anything else that sets `LS_COLORS`:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/eza.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/eza.ps1" }
   ```

3. Open a new PowerShell window.

### Setting the variable another way

The value of `LS_COLORS` is the quoted text in `eza.sh`.

### Keeping eza's config elsewhere

To keep eza's config somewhere else, set `EZA_CONFIG_DIR` to that folder and put `theme.yml` in it.

Files to use:

- Inglenook Day: `dist/day/theme.yml`, `dist/day/eza.sh`, `dist/day/eza.ps1`
- Inglenook Night: `dist/night/theme.yml`, `dist/night/eza.sh`, `dist/night/eza.ps1`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

eza draws in your terminal's font, and its icons (`--icons`) need a Nerd Font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

Run `eza -l --git --icons` in a Git repository. Folders are bold blue, sizes are a warm orange-brown, and a changed file shows a yellow-brown `M`.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   Linux, to Day:

   ```sh
   cp Ports/eza/dist/day/theme.yml ~/.config/eza/theme.yml
   ```

   Linux, to Night:

   ```sh
   cp Ports/eza/dist/night/theme.yml ~/.config/eza/theme.yml
   ```

   macOS, to Day:

   ```sh
   cp Ports/eza/dist/day/theme.yml ~/"Library/Application Support/eza/theme.yml"
   ```

   macOS, to Night:

   ```sh
   cp Ports/eza/dist/night/theme.yml ~/"Library/Application Support/eza/theme.yml"
   ```

   Windows, to Day:

   ```powershell
   Copy-Item Ports/eza/dist/day/theme.yml "$env:APPDATA\eza\theme.yml"
   ```

   Windows, to Night:

   ```powershell
   Copy-Item Ports/eza/dist/night/theme.yml "$env:APPDATA\eza\theme.yml"
   ```

2. If you use `LS_COLORS`, copy the other variant of that file too, then open a new shell.

   Zsh or Bash, to Day:

   ```sh
   cp Ports/eza/dist/day/eza.sh ~/.config/inglenook/eza.sh
   ```

   Zsh or Bash, to Night:

   ```sh
   cp Ports/eza/dist/night/eza.sh ~/.config/inglenook/eza.sh
   ```

   PowerShell, to Day:

   ```powershell
   Copy-Item Ports/eza/dist/day/eza.ps1 ~/.config/inglenook/eza.ps1
   ```

   PowerShell, to Night:

   ```powershell
   Copy-Item Ports/eza/dist/night/eza.ps1 ~/.config/inglenook/eza.ps1
   ```

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Delete `theme.yml` from eza's config folder.

   Linux:

   ```sh
   rm -f ~/.config/eza/theme.yml
   ```

   macOS:

   ```sh
   rm -f ~/"Library/Application Support/eza/theme.yml"
   ```

   Windows:

   ```powershell
   Remove-Item "$env:APPDATA\eza\theme.yml" -ErrorAction Ignore
   ```

2. If you saved a copy of your own `theme.yml` before installing, put it back. The copy stays where it is.

   Linux:

   ```sh
   if [ -e ~/.config/eza/theme.yml.bak ]; then cp ~/.config/eza/theme.yml.bak ~/.config/eza/theme.yml; fi
   ```

   macOS:

   ```sh
   if [ -e ~/"Library/Application Support/eza/theme.yml.bak" ]; then cp ~/"Library/Application Support/eza/theme.yml.bak" ~/"Library/Application Support/eza/theme.yml"; fi
   ```

   Windows:

   ```powershell
   if (Test-Path "$env:APPDATA\eza\theme.yml.bak") { Copy-Item "$env:APPDATA\eza\theme.yml.bak" "$env:APPDATA\eza\theme.yml" }
   ```

3. If you added the `LS_COLORS` file, remove its line and delete it. The commands save a copy of your startup file first, ending in `.inglenook-bak`.

   Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/eza.sh' ~/.zshrc.inglenook-bak > ~/.zshrc
   rm -f ~/.config/inglenook/eza.sh
   ```

   Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/eza.sh' ~/.bashrc.inglenook-bak > ~/.bashrc
   rm -f ~/.config/inglenook/eza.sh
   ```

   PowerShell:

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/eza.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   Remove-Item ~/.config/inglenook/eza.ps1 -ErrorAction Ignore
   ```

4. Open a new shell. eza is back to its own colors, or to yours.

## Troubleshooting

- **eza ignores the theme**: check `eza --version` is 0.19.2 or newer, the file is named `theme.yml`, and it sits in the folder for your system (or in `EZA_CONFIG_DIR`, if you set it).
- **Folders or links keep other colors**: `LS_COLORS` and `EZA_COLORS` override `theme.yml`. Use this port's `eza.sh`, or remove the line that sets them.
- **Icons show as boxes**: set your terminal font to FiraCode Nerd Font Mono.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- eza sets text colors only. The background is your terminal's, so use it with an Inglenook terminal theme.
- `ls`, fd and the Zsh completion list color file names only by kind and extension. They do not know eza's file groups such as source and build files.

## Sources

- [eza_colors-explanation(5): the theme.yml format](https://github.com/eza-community/eza/blob/main/man/eza_colors-explanation.5.md)
- [eza_colors(5): LS_COLORS and EZA_COLORS](https://github.com/eza-community/eza/blob/main/man/eza_colors.5.md)
- [eza(1): EZA_CONFIG_DIR](https://github.com/eza-community/eza/blob/main/man/eza.1.md)
