# Inglenook for the Zsh line editor and completion list

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Zsh 5.9 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

The theme colors two parts of Zsh itself:

- The line editor, where you type commands: selected text, matches while you search your history, pasted text, the slash Zsh adds after a folder name, and special characters such as `^[`.
- The completion list you see when you press Tab: files, folders, links and programs in their own colors, and the entry you are on in a selection menu.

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

- Zsh 5.7 or newer. Check with `zsh --version`.
- A terminal that shows 24-bit color, such as GNOME Terminal, iTerm2, or Windows Terminal with WSL. For the full look, theme the terminal with Inglenook too.
- For the completion list: the completion system (`compinit`) turned on. Oh My Zsh, Prezto and most `~/.zshrc` files already do this. If yours does not, add `autoload -Uz compinit && compinit` to `~/.zshrc`.
- Optional: a selection menu, so Tab lets you move through the list with the arrow keys. Add `zstyle ':completion:*' menu select` to `~/.zshrc`. The theme colors the entry you are on.

## Install

The theme is one file that your `~/.zshrc` loads when Zsh starts.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh/dist/day/zsh.zsh ~/.config/inglenook/zsh.zsh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/zsh/dist/night/zsh.zsh ~/.config/inglenook/zsh.zsh
   ```

3. Load it from `~/.zshrc`. This adds the line once, at the end, so it comes after any plugin manager or framework and nothing changes these colors after it:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/zsh.zsh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/zsh.zsh' >> ~/.zshrc
   ```

4. Open a new terminal.

Files to use:

- Inglenook Day: `dist/day/zsh.zsh`
- Inglenook Night: `dist/night/zsh.zsh`

## Set the font

Zsh uses your terminal's font. Set it there, for example in GNOME Terminal under **Preferences**, your profile, **Text**, **Custom font**, or in Windows Terminal under **Settings**, your profile, **Appearance**, **Font face**.

1. Pick **FiraCode Nerd Font Mono**. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

1. Type `ls ` and press Tab. Folders show in bold blue, programs in bold green, and links in a blue-green. With a selection menu, the entry you are on sits on a soft amber background.
2. Type a few words, press Ctrl+Space, then Alt+B. The selected words sit on the same soft amber background.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant over the one you have.

   To Day:

   ```sh
   cp Ports/zsh/dist/day/zsh.zsh ~/.config/inglenook/zsh.zsh
   ```

   To Night:

   ```sh
   cp Ports/zsh/dist/night/zsh.zsh ~/.config/inglenook/zsh.zsh
   ```

2. Open a new terminal, or run this in the one you have:

   ```sh
   source ~/.config/inglenook/zsh.zsh
   ```

## Switch automatically

### macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme's line from `~/.zshrc`. The command saves a copy of the file first, ending in `.inglenook-bak`.

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/zsh.zsh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

2. Delete the theme file:

   ```sh
   rm -f ~/.config/inglenook/zsh.zsh
   ```

3. Open a new terminal. Selected text is back to inverse video, and the completion list is back to its own colors.

## Troubleshooting

- **The completion list has no colors**: the completion system is off. Add `autoload -Uz compinit && compinit` to `~/.zshrc`, before the theme's line.
- **The completion list has other colors**: something later in `~/.zshrc` sets the `list-colors` style again, often from `LS_COLORS`. Move the theme's line to the end.
- **Selected text shows no background, or odd colors**: your terminal does not show 24-bit color. Use a terminal that does. On a 256-color terminal, add `zmodload zsh/nearcolor` above the theme's line: the line editor then picks the nearest of the 256 colors.

## Known limits

- Bash is not supported. Bash uses its own line editor, which reads none of these settings.
- The theme sets all of the line editor's highlighting, so it replaces any `zle_highlight` you set before it.
- The headings and descriptions some completions show (`-- files --`, option descriptions) keep the colors your `~/.zshrc` gives them.
- The entry you are on in a selection menu shows in plain text, not in its file color.
- The completion list always uses 24-bit color, even with `zsh/nearcolor` loaded.

## Sources

- [Zsh manual: Character Highlighting](https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html#Character-Highlighting)
- [Zsh manual: Colored completion listings](https://zsh.sourceforge.io/Doc/Release/Zsh-Modules.html#Colored-completion-listings)
- [Zsh manual: the list-colors style](https://zsh.sourceforge.io/Doc/Release/Completion-System.html#index-list_002dcolors_002c-completion-style)
