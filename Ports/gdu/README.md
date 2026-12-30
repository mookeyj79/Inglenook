# Inglenook for gdu

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** gdu 6.0.0 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

gdu is a fast disk usage analyzer for the terminal. It reads its colors from the `style:` section of its config file, `gdu.yaml`. Each variant here is a `gdu.yaml` with only that section in it.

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

- gdu 5.37 or newer. Check with `gdu --version`. Versions 5.30 to 5.36 take every color but the marked rows'.
- A terminal that shows 24-bit color, such as Windows Terminal, GNOME Terminal or Xfce Terminal. For the full look, theme the terminal with Inglenook too: gdu draws its file list on the terminal's own background.

## Install

### Linux and macOS

1. Create the folder `~/.config/gdu/`:

   ```sh
   mkdir -p ~/.config/gdu
   ```

2. If you have no gdu config file yet (neither `~/.config/gdu/gdu.yaml` nor `~/.gdu.yaml`), save [`dist/day/gdu.yaml`](dist/day/gdu.yaml) or [`dist/night/gdu.yaml`](dist/night/gdu.yaml) there as `gdu.yaml`.
3. If you already have one, open it and replace its `style:` section, or add one, with the `style:` section of the variant's file. Keep the rest of your file.
4. Run `gdu`.

### Windows

1. Save [`dist/day/gdu.yaml`](dist/day/gdu.yaml) or [`dist/night/gdu.yaml`](dist/night/gdu.yaml) as `%USERPROFILE%\.gdu.yaml`. If that file already exists, merge the `style:` section into it as in step 3 above.
2. Run `gdu`.

## Set the font

gdu draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in the terminal; see that terminal's Inglenook guide, such as [Windows Terminal](../windows-terminal/README.md) or [GNOME Terminal](../gnome-terminal/README.md).

## Check that it worked

The bars at the top and bottom are a quiet panel color instead of bright blue. Sizes show in terracotta, folder names in muted blue, and the selected row has a soft amber band.

## Switch between Day and Night

1. Replace the `style:` section of your `gdu.yaml` with the other variant's.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Delete the `style:` section from your `gdu.yaml`, or delete the file if it holds nothing else.

## Troubleshooting

- **The header, footer or marked rows keep gdu's own colors**: your gdu is too old. Update it to 5.37 or newer.
- **The colors look washed out or wrong**: the terminal does not show 24-bit color. Try another terminal, or set `COLORTERM=truecolor`.

## Known limits

- **The disk list (`gdu -d`)** draws device names and sizes in gdu's own blue and yellow, which no setting changes.
- **Dialogs** (confirm delete, help, scan progress) and the size bars use the terminal's own colors. In an Inglenook terminal they match.

## Sources

- [gdu configuration options](https://github.com/dundee/gdu/blob/master/configuration.md)
- [gdu README: Configuration file](https://github.com/dundee/gdu#configuration-file)
