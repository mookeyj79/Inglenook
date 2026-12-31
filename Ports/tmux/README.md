# Inglenook for tmux

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** tmux 3.4 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- tmux 3.4 or later. Run `tmux -V` to check.
- A terminal that shows 24-bit color. Most do: GNOME Terminal, iTerm2, Windows Terminal (through WSL), and others.
- Your terminal set to Inglenook in the same variant, such as [GNOME Terminal](../gnome-terminal/README.md). tmux draws its bars and borders itself, but the panes keep the terminal's background and text colors.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folder `~/.config/tmux/`, if it is not there yet:

   ```sh
   mkdir -p ~/.config/tmux
   ```

3. Copy both variants into it:

   ```sh
   cp Ports/tmux/dist/day/inglenook-day.conf Ports/tmux/dist/night/inglenook-night.conf ~/.config/tmux/
   ```

4. Open your tmux config. This opens `~/.tmux.conf` if you have one, and `~/.config/tmux/tmux.conf` if not, which it creates when you save:

   ```sh
   conf=~/.config/tmux/tmux.conf
   [ ! -e ~/.tmux.conf ] || conf=~/.tmux.conf
   nano "$conf"
   ```

5. Tell tmux your terminal shows 24-bit color. Paste this line near the top:

   ```
   set -as terminal-features ",xterm-256color:RGB"
   ```

   Most terminals call themselves `xterm-256color`. To check yours, run this outside tmux, and use what it prints in the line above:

   ```sh
   echo $TERM
   ```

6. Paste one of these lines at the end, after any color settings of your own, and save. For Day:

   ```
   source-file ~/.config/tmux/inglenook-day.conf
   ```

   For Night:

   ```
   source-file ~/.config/tmux/inglenook-night.conf
   ```

7. Quit every tmux session, then start tmux again. A running tmux keeps its old colors until then. This closes everything running inside tmux, so save your work first.

   ```sh
   tmux kill-server
   ```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.conf`
- Inglenook Night: `dist/night/inglenook-night.conf`

## Set the font

tmux uses the terminal's font. Set FiraCode Nerd Font Mono in your terminal, as its Inglenook guide shows.

## Check that it worked

1. The status line at the bottom is a dark recessed bar in Night (a soft gray one in Day), and the current window's name is amber on the background's tone.
2. Split the window with `Ctrl+b %`. The border beside the active pane is amber, the other borders are quiet lines.
3. Press `Ctrl+b [` for copy mode, then `Ctrl+r` (or `?` with vi keys) and search for a word. Every match gets a soft blue-gray tint, and the one at the cursor is solid amber.

## Switch between Day and Night

1. Change the theme line in your tmux config. This saves a copy of the config first, with `.inglenook.bak` at the end of its name. From Day to Night:

   ```sh
   conf=~/.config/tmux/tmux.conf
   [ ! -e ~/.tmux.conf ] || conf=~/.tmux.conf
   cp "$conf" "$conf.inglenook.bak" &&
   sed 's/inglenook-day\.conf/inglenook-night.conf/' "$conf.inglenook.bak" > "$conf"
   ```

   From Night to Day:

   ```sh
   conf=~/.config/tmux/tmux.conf
   [ ! -e ~/.tmux.conf ] || conf=~/.tmux.conf
   cp "$conf" "$conf.inglenook.bak" &&
   sed 's/inglenook-night\.conf/inglenook-day.conf/' "$conf.inglenook.bak" > "$conf"
   ```

2. Switch your terminal to the same variant.

3. Quit every tmux session, then start tmux again. This closes everything running inside tmux.

   ```sh
   tmux kill-server
   ```

## Switch automatically

### macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the theme line from your tmux config. This saves a copy of the config first, with `.inglenook.bak` at the end of its name.

   ```sh
   conf=~/.config/tmux/tmux.conf
   [ ! -e ~/.tmux.conf ] || conf=~/.tmux.conf
   cp "$conf" "$conf.inglenook.bak" &&
   sed '/^source-file .*inglenook-.*\.conf/d' "$conf.inglenook.bak" > "$conf"
   ```

2. Delete the theme files:

   ```sh
   rm -f ~/.config/tmux/inglenook-day.conf ~/.config/tmux/inglenook-night.conf
   ```

3. Quit every tmux session, then start tmux again. This closes everything running inside tmux.

   ```sh
   tmux kill-server
   ```

## Troubleshooting

- **Colors are close but a little off, or banded**: tmux does not know your terminal shows 24-bit color, so it rounds every color to the nearest of 256. Check step 5: the `TERM` value in the line must match what `echo $TERM` prints outside tmux. Then run `tmux kill-server` and start again.
- **Nothing changed**: a tmux server was still running. Run `tmux kill-server` and start again.
- **"invalid option: menu-style" when tmux starts**: tmux is older than 3.4. Update it.
- **The theme is overridden**: a line after the `source-file` line, or a plugin, sets the same colors. Move the `source-file` line to the end.

## Known limits

- The panes keep the terminal's background and text colors. In a terminal not set to Inglenook, the bars and borders match the theme but the panes do not.
- Programs inside tmux keep their own colors.
- The theme sets only colors. Your status line's content and layout stay as they are, and a status line plugin with its own colors replaces the theme's status line colors.

## Sources

- [tmux manual: options, the STYLES section, and terminal-features](https://man.openbsd.org/tmux)
- [tmux FAQ: how to use RGB color](https://github.com/tmux/tmux/wiki/FAQ#how-do-i-use-rgb-colour)
- [tmux CHANGES: which version added each option](https://github.com/tmux/tmux/blob/master/CHANGES)
