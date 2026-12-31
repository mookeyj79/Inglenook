# Inglenook for carapace

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** carapace 1.8.5 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- carapace (carapace-bin) set up in your shell, following [its setup guide](https://carapace-sh.github.io/carapace-bin/setup.html). Pressing Tab after a command already shows carapace's completions.
- A shell where carapace draws colors: Zsh, PowerShell, Nushell, Elvish or Xonsh. Bash and Fish show carapace's completions without colors.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

The port is one file per variant, `styles.json`. It colors what carapace draws in a completion list: values, descriptions, flags, yes and no words, log levels, errors, and the values of tools carapace knows well, such as Git branches and tags, Docker images and GitHub issue states.

## Install

If you set `XDG_CONFIG_HOME`, carapace uses the `carapace` folder inside that folder instead, on every system. Use that folder in the commands.

The file replaces any styles you set before with `carapace --style`.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create carapace's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/carapace
   ```

3. If you already have a `styles.json` of your own, keep a copy of it. This saves it as `styles.json.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```sh
   if [ -e ~/.config/carapace/styles.json ] &&
     ! cmp -s ~/.config/carapace/styles.json Ports/carapace/dist/day/styles.json && ! cmp -s ~/.config/carapace/styles.json Ports/carapace/dist/night/styles.json; then
     cp ~/.config/carapace/styles.json ~/.config/carapace/styles.json.bak
   fi
   ```

4. Copy the file for your variant. The name must stay `styles.json`.

   For Day:

   ```sh
   cp Ports/carapace/dist/day/styles.json ~/.config/carapace/styles.json
   ```

   For Night:

   ```sh
   cp Ports/carapace/dist/night/styles.json ~/.config/carapace/styles.json
   ```

5. Open a new shell.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create carapace's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/"Library/Application Support/carapace"
   ```

3. If you already have a `styles.json` of your own, keep a copy of it. This saves it as `styles.json.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```sh
   if [ -e ~/"Library/Application Support/carapace/styles.json" ] &&
     ! cmp -s ~/"Library/Application Support/carapace/styles.json" Ports/carapace/dist/day/styles.json && ! cmp -s ~/"Library/Application Support/carapace/styles.json" Ports/carapace/dist/night/styles.json; then
     cp ~/"Library/Application Support/carapace/styles.json" ~/"Library/Application Support/carapace/styles.json.bak"
   fi
   ```

4. Copy the file for your variant. The name must stay `styles.json`.

   For Day:

   ```sh
   cp Ports/carapace/dist/day/styles.json ~/"Library/Application Support/carapace/styles.json"
   ```

   For Night:

   ```sh
   cp Ports/carapace/dist/night/styles.json ~/"Library/Application Support/carapace/styles.json"
   ```

5. Open a new shell.

### Windows

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create carapace's config folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\carapace"
   ```

3. If you already have a `styles.json` of your own, keep a copy of it. This saves it as `styles.json.bak`, and does nothing if there is no file or it is already from Inglenook:

   ```powershell
   if ((Test-Path "$env:APPDATA\carapace\styles.json") -and (Get-FileHash "$env:APPDATA\carapace\styles.json").Hash -notin (Get-FileHash Ports/carapace/dist/*/styles.json).Hash) {
       Copy-Item "$env:APPDATA\carapace\styles.json" "$env:APPDATA\carapace\styles.json.bak"
   }
   ```

4. Copy the file for your variant. The name must stay `styles.json`.

   For Day:

   ```powershell
   Copy-Item Ports/carapace/dist/day/styles.json "$env:APPDATA\carapace\styles.json"
   ```

   For Night:

   ```powershell
   Copy-Item Ports/carapace/dist/night/styles.json "$env:APPDATA\carapace\styles.json"
   ```

5. Open a new shell.

Files to use:

- Inglenook Day: `dist/day/styles.json`
- Inglenook Night: `dist/night/styles.json`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

carapace draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

Type `carapace --style carapace.` and press Tab (in Zsh, Ctrl+D also lists). Each style name shows in its own color, with its description in a softer gray.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   Linux, to Day:

   ```sh
   cp Ports/carapace/dist/day/styles.json ~/.config/carapace/styles.json
   ```

   Linux, to Night:

   ```sh
   cp Ports/carapace/dist/night/styles.json ~/.config/carapace/styles.json
   ```

   macOS, to Day:

   ```sh
   cp Ports/carapace/dist/day/styles.json ~/"Library/Application Support/carapace/styles.json"
   ```

   macOS, to Night:

   ```sh
   cp Ports/carapace/dist/night/styles.json ~/"Library/Application Support/carapace/styles.json"
   ```

   Windows, to Day:

   ```powershell
   Copy-Item Ports/carapace/dist/day/styles.json "$env:APPDATA\carapace\styles.json"
   ```

   Windows, to Night:

   ```powershell
   Copy-Item Ports/carapace/dist/night/styles.json "$env:APPDATA\carapace\styles.json"
   ```

2. Open a new shell.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Delete `styles.json` from carapace's config folder.

   Linux:

   ```sh
   rm -f ~/.config/carapace/styles.json
   ```

   macOS:

   ```sh
   rm -f ~/"Library/Application Support/carapace/styles.json"
   ```

   Windows:

   ```powershell
   Remove-Item "$env:APPDATA\carapace\styles.json" -ErrorAction Ignore
   ```

2. If you saved a copy of your own `styles.json` before installing, put it back. The copy stays where it is.

   Linux:

   ```sh
   if [ -e ~/.config/carapace/styles.json.bak ]; then cp ~/.config/carapace/styles.json.bak ~/.config/carapace/styles.json; fi
   ```

   macOS:

   ```sh
   if [ -e ~/"Library/Application Support/carapace/styles.json.bak" ]; then cp ~/"Library/Application Support/carapace/styles.json.bak" ~/"Library/Application Support/carapace/styles.json"; fi
   ```

   Windows:

   ```powershell
   if (Test-Path "$env:APPDATA\carapace\styles.json.bak") { Copy-Item "$env:APPDATA\carapace\styles.json.bak" "$env:APPDATA\carapace\styles.json" }
   ```

3. Open a new shell. carapace is back to its own colors, or to yours.

## Troubleshooting

- **No colors in the list**: check your shell is one carapace colors (not Bash or Fish), and that the file is named `styles.json` in the folder for your system, or in `XDG_CONFIG_HOME/carapace` if you set it.
- **PowerShell shows codes such as `^[[39;49m` instead of colors**: carapace needs `Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete` in your `$PROFILE`, as its setup guide says.
- **A few values keep their old colors**: `carapace --style` writes to the same file. Copy this port's `styles.json` again.

## Known limits

- carapace sets text colors only. The background, and the highlight on the entry you pick in a menu, come from your terminal and your shell.
- File and folder names follow `LS_COLORS`, not `styles.json`, so they keep the colors your `ls` already uses, or none if `LS_COLORS` is not set. For Inglenook file colors too, install the `LS_COLORS` file from the eza port: [Zsh or Bash](../eza/README.md#color-ls-and-other-tools-zsh-or-bash) or [PowerShell](../eza/README.md#color-ls-and-other-tools-powershell).
- In Zsh, carapace turns its colors off for very long lists, to stay fast.

## Sources

- [carapace-bin: Style](https://carapace-sh.github.io/carapace-bin/style.html)
- [carapace-bin: Setup](https://carapace-sh.github.io/carapace-bin/setup.html)
- [carapace-bin: UserConfigDir](https://carapace-sh.github.io/carapace-bin/setup/userConfigDir.html)
