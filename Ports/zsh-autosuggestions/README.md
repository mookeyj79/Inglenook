# Inglenook for zsh-autosuggestions

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** zsh-autosuggestions at commit 85919cd on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- Zsh 5.7 or newer, with [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) installed and loading from `~/.zshrc`. Check with `zsh --version`, and look for the gray suggestion after the cursor as you type.
- A terminal that shows 24-bit color, such as GNOME Terminal or Windows Terminal (for Zsh in WSL). For the full look, theme the terminal with Inglenook too.

## Install

zsh-autosuggestions reads its color from a shell variable. The theme is a file that sets it, which Zsh loads when it starts.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh-autosuggestions/dist/day/zsh-autosuggestions.zsh ~/.config/inglenook/zsh-autosuggestions.zsh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh-autosuggestions/dist/night/zsh-autosuggestions.zsh ~/.config/inglenook/zsh-autosuggestions.zsh
   ```

3. Load it from `~/.zshrc`. This adds the line once, at the end, below the line that loads zsh-autosuggestions:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/zsh-autosuggestions.zsh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/zsh-autosuggestions.zsh' >> ~/.zshrc
   ```

4. Open a new terminal.

### Setting the variable another way

Copy the `ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE` line from [`dist/day/zsh-autosuggestions.zsh`](dist/day/zsh-autosuggestions.zsh) for Inglenook Day or [`dist/night/zsh-autosuggestions.zsh`](dist/night/zsh-autosuggestions.zsh) for Inglenook Night.

Files to use:

- Inglenook Day: `dist/day/zsh-autosuggestions.zsh`
- Inglenook Night: `dist/night/zsh-autosuggestions.zsh`

## Set the font

zsh-autosuggestions uses your terminal's font. Set it there, for example in GNOME Terminal under **Preferences**, your profile, **Text**, **Custom font**, or in Windows Terminal under **Settings**, your profile, **Appearance**, **Font face**.

1. Pick **FiraCode Nerd Font Mono**. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Type the first letters of a command you ran before. The rest of it shows after the cursor in a quiet gray-blue (Day) or warm gray (Night), lighter than the text you typed.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   To Day:

   ```sh
   cp Ports/zsh-autosuggestions/dist/day/zsh-autosuggestions.zsh ~/.config/inglenook/zsh-autosuggestions.zsh
   ```

   To Night:

   ```sh
   cp Ports/zsh-autosuggestions/dist/night/zsh-autosuggestions.zsh ~/.config/inglenook/zsh-autosuggestions.zsh
   ```

2. Open a new terminal.

## Switch automatically

### macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme's line from `~/.zshrc`. The command saves a copy of the file first, ending in `.inglenook-bak`.

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/zsh-autosuggestions.zsh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

2. Delete the theme file:

   ```sh
   rm -f ~/.config/inglenook/zsh-autosuggestions.zsh
   ```

3. Open a new terminal. Suggestions are back to the plugin's own gray.

## Troubleshooting

- **The suggestion is still the old gray**: the line runs before something else sets `ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE`, such as an Oh My Zsh setting. Move the line to the end of `~/.zshrc`.
- **The suggestion color looks wrong**: your terminal may not show 24-bit color. In a 256-color terminal, add `zmodload zsh/nearcolor` above the line, so Zsh picks the nearest color it can show.
- **No suggestion at all**: zsh-autosuggestions is not loading. Follow its [install guide](https://github.com/zsh-users/zsh-autosuggestions/blob/master/INSTALL.md).

## Known limits

- Zsh only. zsh-autosuggestions is a Zsh plugin, and Bash has no such suggestions to color.
- The plugin colors only the suggestion. The text you type, the prompt, and the background come from your terminal, your prompt, and other plugins.
- In a terminal without 24-bit color, the suggestion is the nearest color the terminal has, or none, unless you load `zsh/nearcolor`.

## Sources

- [zsh-autosuggestions: Suggestion Highlight Style](https://github.com/zsh-users/zsh-autosuggestions#suggestion-highlight-style)
- [Zsh manual: Character Highlighting](https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html#Character-Highlighting)
