# Inglenook for Git

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Git 2.43.0 on Linux Mint 22.3\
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

- Git 2.12 or newer, in a terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others do).
- Git colors its output in the terminal by default. If you turned that off, turn it back on: `git config --global color.ui auto`.

## Install

### Linux and macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`. For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/git/dist/day/gitconfig ~/.config/inglenook/gitconfig
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/git/dist/night/gitconfig ~/.config/inglenook/gitconfig
   ```

3. Add it to your Git config, unless it is already there:

   ```sh
   git config --global --get-all include.path inglenook/gitconfig || git config --global --add include.path '~/.config/inglenook/gitconfig'
   ```

   This adds an `[include]` section to `~/.gitconfig`. Git reads `~` as your home folder.

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/` (`%USERPROFILE%\.config\inglenook\`). For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports\git\dist\day\gitconfig ~/.config/inglenook/gitconfig
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports\git\dist\night\gitconfig ~/.config/inglenook/gitconfig
   ```

3. Add it to your Git config, unless it is already there:

   ```powershell
   if (-not (git config --global --get-all include.path inglenook/gitconfig)) { git config --global --add include.path '~/.config/inglenook/gitconfig' }
   ```

   This adds an `[include]` section to `%USERPROFILE%\.gitconfig`. Git reads `~` as your home folder on Windows too.

Files to use:

- Inglenook Day: `dist/day/gitconfig`
- Inglenook Night: `dist/night/gitconfig`

## Set the font

Git uses your terminal's font and cannot change it. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `git status` in any repository. The current branch name is orange and bold, and the file lists are green for staged and yellow for changed files.

## Switch between Day and Night

1. Copy the other variant's file over the one you have, from the `Inglenook` folder you cloned. On Linux and macOS, for Night:

   ```sh
   cp Ports/git/dist/night/gitconfig ~/.config/inglenook/gitconfig
   ```

   For Day:

   ```sh
   cp Ports/git/dist/day/gitconfig ~/.config/inglenook/gitconfig
   ```

   On Windows, for Night:

   ```powershell
   Copy-Item Ports\git\dist\night\gitconfig ~/.config/inglenook/gitconfig
   ```

   For Day:

   ```powershell
   Copy-Item Ports\git\dist\day\gitconfig ~/.config/inglenook/gitconfig
   ```

The next Git command uses the new colors.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the include line:

   ```sh
   git config --global --unset-all include.path inglenook/gitconfig
   ```

2. Delete the file. On Linux and macOS:

   ```sh
   rm -f ~/.config/inglenook/gitconfig
   ```

   On Windows:

   ```powershell
   if (Test-Path ~/.config/inglenook/gitconfig) { Remove-Item ~/.config/inglenook/gitconfig }
   ```

## Troubleshooting

- **Some colors did not change**: a `[color "..."]` section of your own in `~/.gitconfig` that comes after the `[include]` section wins. Move the `[include]` section to the end of the file, or remove your own color lines.
- **No colors at all**: run `git config --global color.ui auto`. A pager that does not understand colors also hides them: Git's default pager, `less`, does.
- **Colors look wrong or blocky**: the terminal shows only 256 colors. Use a terminal with 24-bit color.

## Known limits

- Git colors only its own text. The background, the plain text, and the cursor are your terminal's.
- Search matches in `git grep` get a soft background that is made for the Inglenook background. On another terminal background it still reads, but looks less even.

## Sources

- [git-config: color values and every `color.*` setting](https://git-scm.com/docs/git-config#_values)
- [git-config: includes](https://git-scm.com/docs/git-config#_includes)
