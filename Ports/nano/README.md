# Inglenook for nano

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** nano 8.7.1 on Linux Mint 27, in GNOME Terminal 3.58.0\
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

- nano 5.8 or later. Run `nano --version` to check.
- Your terminal set to Inglenook in the same variant, such as [GNOME Terminal](../gnome-terminal/README.md). nano picks from the terminal's 16 colors, so the terminal decides how they look.

## Install

nano reads its interface colors only from your own nanorc file, so the theme is a few lines for that file. nano uses `~/.nanorc` if it exists, otherwise `~/.config/nano/nanorc`. The commands below pick the right one, and keep the settings you have.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create nano's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/nano
   ```

3. Add the theme to the end of your nanorc, or start one if you have none. It does nothing if an Inglenook theme is already in there. For Day:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   grep -qs '^# Inglenook .* for nano' "$nanorc" || { echo; cat Ports/nano/dist/day/nanorc; } >> "$nanorc"
   ```

   For Night:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   grep -qs '^# Inglenook .* for nano' "$nanorc" || { echo; cat Ports/nano/dist/night/nanorc; } >> "$nanorc"
   ```

4. Look for older color lines of your own:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   grep -nE '^# Inglenook|^set .*color' "$nanorc"
   ```

   If it lists any `set ...color` lines above the `# Inglenook` line, such as `set titlecolor`, open the file, delete them so they do not fight with the theme, and save:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   nano "$nanorc"
   ```

5. Start nano.

Files to use:

- Inglenook Day: `dist/day/nanorc`
- Inglenook Night: `dist/night/nanorc`

## Set the font

nano uses the terminal's font. Set FiraCode Nerd Font Mono in your terminal, as its Inglenook guide shows.

## Check that it worked

1. Open a file with `nano --linenumbers somefile`.
2. The title bar at the top is a lifted strip in the background's tone, the line numbers are soft gray, and the shortcut keys in the two help lines at the bottom are bold blue.
3. Press `Ctrl+6` and move down a line. The selected text shows as a solid block, and the status bar says `[ Mark Set ]`.

## Switch between Day and Night

1. Take the Inglenook lines out of your nanorc. This saves a copy next to it first, with `.inglenook.bak` at the end of its name.

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   cp "$nanorc" "$nanorc.inglenook.bak" &&
   sed '/^# Inglenook .* for nano/,/^set scrollercolor/d' "$nanorc.inglenook.bak" > "$nanorc"
   ```

2. Add the other variant, from the `Inglenook` folder you cloned. For Night:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   grep -qs '^# Inglenook .* for nano' "$nanorc" || { echo; cat Ports/nano/dist/night/nanorc; } >> "$nanorc"
   ```

   For Day:

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   grep -qs '^# Inglenook .* for nano' "$nanorc" || { echo; cat Ports/nano/dist/day/nanorc; } >> "$nanorc"
   ```

3. Switch your terminal to the same variant.

4. Start nano again.

## Switch automatically

### macOS and Linux

**Coming soon...**

## Uninstall

1. Take the Inglenook lines out of your nanorc. This saves a copy next to it first, with `.inglenook.bak` at the end of its name.

   ```sh
   nanorc=~/.config/nano/nanorc
   [ ! -e ~/.nanorc ] || nanorc=~/.nanorc
   cp "$nanorc" "$nanorc.inglenook.bak" &&
   sed '/^# Inglenook .* for nano/,/^set scrollercolor/d' "$nanorc.inglenook.bak" > "$nanorc"
   ```

2. Start nano again.

## Troubleshooting

- **nano starts with "Mistakes in ...nanorc" and "Unknown option"**: nano is older than 5.8. Update it, or delete the lines it names.
- **Colors look wrong**: the terminal is not set to Inglenook, or not to the same variant.
- **Nothing changed**: a `~/.nanorc` exists, so nano does not read `~/.config/nano/nanorc`. Put the lines in `~/.nanorc`.

## Known limits

- nano shows only the terminal's 16 colors, so its colors are approximate: they match Inglenook only in a terminal set to Inglenook.
- nano cannot set the background. It is the terminal's.
- Syntax highlighting keeps nano's own color choices for each language, drawn in your terminal's colors.
- Selected text and search matches are solid blocks, not soft tints.
- The Windows build of nano that winget installs is too old for these settings.

## Sources

- [nanorc manual: interface color options, color names, and where nano looks for the file](https://www.nano-editor.org/dist/latest/nanorc.5.html)
- [nano home page](https://www.nano-editor.org/)
