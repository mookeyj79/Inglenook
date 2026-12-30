# Inglenook for bottom

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** bottom 0.15.0 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- bottom (`btm`) 0.15 or newer. Older versions from 0.10 take the colors but not the background, which then stays your terminal's.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

## Install

bottom keeps its colors in the `[styles]` section of its config file, `bottom.toml`.

1. Pick the theme file: [`dist/day/inglenook-day.toml`](dist/day/inglenook-day.toml) for Inglenook Day, [`dist/night/inglenook-night.toml`](dist/night/inglenook-night.toml) for Inglenook Night.
2. Run `btm` once and quit with `q`. bottom writes a default `bottom.toml` the first time it runs.
3. Open `bottom.toml` in a text editor:
   - Windows: `%APPDATA%\bottom\bottom.toml`
   - Linux: `~/.config/bottom/bottom.toml`
   - macOS: `~/Library/Application Support/bottom/bottom.toml`
4. If the file has a `[styles]` section, or lines starting with `[styles.`, delete them, with the settings under them.
5. Paste the whole theme file at the end of `bottom.toml` and save it.
6. Start `btm`.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.toml`
- Inglenook Night: `dist/night/inglenook-night.toml`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

bottom draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

The background turns the theme's soft neutral, the borders are quiet lines, and the widget you are in has an amber border.

## Switch between Day and Night

1. Open `bottom.toml` and delete the theme's lines, from the first `[styles.` line to the end of the theme.
2. Paste the other theme file in their place and save.
3. Restart `btm`.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Delete the theme's `[styles.` sections from `bottom.toml`.
2. Restart `btm`. It goes back to its default colors.

## Troubleshooting

- **bottom stops with an error about the config file**: the file has two sections with the same name. Make sure there is only one of each `[styles.` section.
- **The background stays your terminal's color**: your bottom is older than 0.15. Update it, or keep your terminal's background.
- **Graphs show boxes or gaps**: your font lacks the braille characters bottom draws graphs with. Use FiraCode Nerd Font Mono or another font that has them.

## Known limits

- The message for a search that is not valid keeps bottom's own red, which your terminal's theme sets.
- The GPU and ZFS colors only show in builds of bottom that collect them.

## Sources

- [bottom docs: Styling](https://clementtsang.github.io/bottom/stable/configuration/config-file/styling/)
- [bottom docs: Config file locations](https://clementtsang.github.io/bottom/stable/configuration/config-file/)
