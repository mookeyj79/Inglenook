# Inglenook for zsh-history-substring-search

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** zsh-history-substring-search at commit 400e58a on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

[zsh-history-substring-search](https://github.com/zsh-users/zsh-history-substring-search) highlights the part of a found command that matches what you typed, and what you typed when nothing matches. This port sets both highlights.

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

- Zsh 5.7 or later. Check with `zsh --version`.
- zsh-history-substring-search installed, loaded from `~/.zshrc`, and bound to your Up and Down keys, as its [Usage](https://github.com/zsh-users/zsh-history-substring-search#usage) section shows.
- A terminal that shows 24-bit color (Windows Terminal, GNOME Terminal, iTerm2, and most others).

## Install

The theme is one file that sets both highlights. Zsh loads it when it starts.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh-history-substring-search/dist/day/zsh-history-substring-search.zsh ~/.config/inglenook/zsh-history-substring-search.zsh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh-history-substring-search/dist/night/zsh-history-substring-search.zsh ~/.config/inglenook/zsh-history-substring-search.zsh
   ```

3. Load it from `~/.zshrc`. This adds the line once, at the end, so it comes after the line that loads the plugin (the plugin's own `source` line, or `source $ZSH/oh-my-zsh.sh` with Oh My Zsh):

   ```sh
   grep -qsxF 'source ~/.config/inglenook/zsh-history-substring-search.zsh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/zsh-history-substring-search.zsh' >> ~/.zshrc
   ```

4. Open a new terminal.

Files to use:

- Inglenook Day: `dist/day/zsh-history-substring-search.zsh`
- Inglenook Night: `dist/night/zsh-history-substring-search.zsh`

## Set the font

The plugin draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

1. Type part of a command you ran before, such as `commit`, and press Up. The matching part of the command that comes up is highlighted in solid amber.
2. Press Ctrl+U, type something you never ran, and press Up. What you typed sits on a soft red band.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   To Day:

   ```sh
   cp Ports/zsh-history-substring-search/dist/day/zsh-history-substring-search.zsh ~/.config/inglenook/zsh-history-substring-search.zsh
   ```

   To Night:

   ```sh
   cp Ports/zsh-history-substring-search/dist/night/zsh-history-substring-search.zsh ~/.config/inglenook/zsh-history-substring-search.zsh
   ```

2. Open a new terminal.

## Switch automatically

### macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme's line from `~/.zshrc`. The command saves a copy of the file first, ending in `.inglenook-bak`.

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/zsh-history-substring-search.zsh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

2. Delete the theme file:

   ```sh
   rm -f ~/.config/inglenook/zsh-history-substring-search.zsh
   ```

3. Open a new terminal. The plugin's own magenta and red highlights are back.

## Troubleshooting

- **The highlight is still magenta**: something sets the plugin's colors after the theme loads. Prezto, for one, sets them when its history-substring-search module loads. Move the `source` line to the end of `~/.zshrc`.
- **There is no highlight at all**: you set `HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_TIMEOUT` and the highlight has cleared, or the plugin is not bound to the key you pressed. Check with `bindkey | grep history-substring-search`.
- **Colors look wrong or banded**: your terminal shows only 256 colors. Turn on 24-bit color in the terminal, or use one that has it.

## Known limits

- Zsh only. The plugin is a Zsh line editor script, and Bash and PowerShell cannot load it.
- The bands are made for the Inglenook background. In a terminal with another theme they still read, but look less even.
- On a terminal with only 256 colors, Zsh picks the nearest colors, so the bands are approximate.

## Sources

- [zsh-history-substring-search README: Configuration](https://github.com/zsh-users/zsh-history-substring-search#configuration)
- [Zsh manual: Character Highlighting](https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html#Character-Highlighting)
