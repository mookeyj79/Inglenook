# Inglenook for GitHub CLI

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** GitHub CLI 2.106.0 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This colors the Markdown that `gh` shows in the terminal: READMEs in `gh repo view`, and the text of issues, pull requests, comments and releases in `gh issue view`, `gh pr view` and `gh release view`.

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

- GitHub CLI (`gh`). Check with `gh --version`.
- A terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others), best set to Inglenook in the same variant, such as [GNOME Terminal](../gnome-terminal/README.md).

## Install

The theme is two files: `gh-markdown.json`, the Markdown style, and a small shell file that points gh at it through the `GLAMOUR_STYLE` environment variable.

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` and copy both files for your variant into it. For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/gh/dist/day/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   cp Ports/gh/dist/day/gh.sh ~/.config/inglenook/gh.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/gh/dist/night/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   cp Ports/gh/dist/night/gh.sh ~/.config/inglenook/gh.sh
   ```

3. Load it when your shell starts. This adds one line to the end of your startup file, after any line that sets `GLAMOUR_STYLE`, unless the line is already there. For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/gh.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/gh.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/gh.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/gh.sh' >> ~/.bashrc
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`) and copy both files for your variant into it. For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/gh/dist/day/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   Copy-Item Ports/gh/dist/day/gh.ps1 ~/.config/inglenook/gh.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/gh/dist/night/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   Copy-Item Ports/gh/dist/night/gh.ps1 ~/.config/inglenook/gh.ps1
   ```

3. Load it when PowerShell starts. This creates your profile if you have none, and adds one line to the end of it, after any line that sets `GLAMOUR_STYLE`, unless the line is already there:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/gh.ps1' -Quiet)) { Add-Content $PROFILE '', '. ~/.config/inglenook/gh.ps1' }
   ```

4. Open a new PowerShell window.

### Setting the variable another way

The shell file sets one environment variable, `GLAMOUR_STYLE`, to the full path of `gh-markdown.json`. To set it yourself (Windows system variables, a dotfiles manager), use the full path, such as `/home/you/.config/inglenook/gh-markdown.json` or `C:\Users\you\.config\inglenook\gh-markdown.json`. gh does not expand `~` in it.

Files to use:

- Inglenook Day: `dist/day/gh-markdown.json`, with `dist/day/gh.sh` (Zsh, Bash) or `dist/day/gh.ps1` (PowerShell)
- Inglenook Night: `dist/night/gh-markdown.json`, with `dist/night/gh.sh` (Zsh, Bash) or `dist/night/gh.ps1` (PowerShell)

## Set the font

gh draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `gh repo view cli/cli`. Headings are a soft purple, link text is amber, and inline code is a warm terracotta on a slightly darker strip.

## Switch between Day and Night

1. Copy the other variant's `gh-markdown.json` over the one you have. The shell file works the same for both. Run this from the `Inglenook` folder you cloned. In Zsh or Bash, for Night:

   ```sh
   cp Ports/gh/dist/night/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   ```

   For Day:

   ```sh
   cp Ports/gh/dist/day/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   ```

   In PowerShell, for Night:

   ```powershell
   Copy-Item Ports/gh/dist/night/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   ```

   For Day:

   ```powershell
   Copy-Item Ports/gh/dist/day/gh-markdown.json ~/.config/inglenook/gh-markdown.json
   ```

2. Run the gh command again. No new terminal is needed.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the line from your startup file. In Zsh or Bash, this saves a copy of the file first, with `.inglenook.bak` at the end of its name. For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/gh.sh' ~/.zshrc.inglenook.bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/gh.sh' ~/.bashrc.inglenook.bak > ~/.bashrc
   ```

   In PowerShell, open your profile (on macOS and Linux, open `$PROFILE` in any editor), delete the `. ~/.config/inglenook/gh.ps1` line, and save:

   ```powershell
   notepad $PROFILE
   ```

2. Delete the theme from `~/.config/inglenook/`. In Zsh or Bash:

   ```sh
   rm -f ~/.config/inglenook/gh-markdown.json ~/.config/inglenook/gh.sh
   ```

   In PowerShell:

   ```powershell
   if (Test-Path ~/.config/inglenook/gh-markdown.json) { Remove-Item ~/.config/inglenook/gh-markdown.json }
   if (Test-Path ~/.config/inglenook/gh.ps1) { Remove-Item ~/.config/inglenook/gh.ps1 }
   ```

3. Open a new terminal. gh goes back to its own light or dark style.

## Troubleshooting

- **gh says "glamour: error reading file"**: `gh-markdown.json` is not where `GLAMOUR_STYLE` points. Check with `echo $GLAMOUR_STYLE` (or `$env:GLAMOUR_STYLE`) and save the file there.
- **Colors look wrong or banded**: your terminal shows only 256 colors. Turn on 24-bit color in the terminal, or use one that has it.
- **No colors at all**: gh only colors output that goes to a terminal. Piped output, and `NO_COLOR` set, stay plain.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- Only Markdown is themed. gh's own lines around it (titles, issue states, the "View this on GitHub" line, tables from `gh issue list`) take the terminal's colors.
- Label colors in `gh issue view` and `gh pr view` come from the labels on GitHub.
- List bullets, numbers, check boxes and table borders take the color of the text around them.
- Code blocks that name a language keep their syntax colors, but gh draws them with the nearest of 256 terminal colors, not the exact theme colors, and a theme cannot change that. Most tokens stay close, but strings in Day come out noticeably off.
- Code blocks have no background of their own: they sit on the terminal's background.
- The setting is shared: other tools that read `GLAMOUR_STYLE` use the same style.

## Sources

- [GitHub CLI manual: environment variables (`GLAMOUR_STYLE`)](https://cli.github.com/manual/gh_help_environment)
- [Glamour: styles](https://github.com/charmbracelet/glamour#styles)
- [Glamour style guide (the style file format)](https://github.com/charmbracelet/glamour/tree/master/styles)
