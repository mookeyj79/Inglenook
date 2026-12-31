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

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create gdu's config folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/gdu
   ```

3. See whether you already have a gdu config file:

   ```sh
   ls ~/.config/gdu/gdu.yaml ~/.gdu.yaml
   ```

   If it finds neither, go on to step 4. If it lists one, go to step 5.

4. With no config file yet, copy the theme there as your config file. It does nothing if you have one. For Day:

   ```sh
   [ -e ~/.config/gdu/gdu.yaml ] || [ -e ~/.gdu.yaml ] || cp Ports/gdu/dist/day/gdu.yaml ~/.config/gdu/gdu.yaml
   ```

   For Night:

   ```sh
   [ -e ~/.config/gdu/gdu.yaml ] || [ -e ~/.gdu.yaml ] || cp Ports/gdu/dist/night/gdu.yaml ~/.config/gdu/gdu.yaml
   ```

   Go to step 6.

5. With a config file of your own, print the theme and copy the lines from `style:` down. For Day:

   ```sh
   cat Ports/gdu/dist/day/gdu.yaml
   ```

   For Night:

   ```sh
   cat Ports/gdu/dist/night/gdu.yaml
   ```

   Then open your config file, paste the lines over its `style:` section, or at the end if it has none, and save. Keep the rest of your file.

   If your file is `~/.config/gdu/gdu.yaml`:

   ```sh
   nano ~/.config/gdu/gdu.yaml
   ```

   If it is `~/.gdu.yaml`:

   ```sh
   nano ~/.gdu.yaml
   ```

6. Start gdu:

   ```sh
   gdu
   ```

### Windows

On Windows the config file is `%USERPROFILE%\.gdu.yaml`. Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. See whether you already have a gdu config file:

   ```powershell
   Test-Path ~/.gdu.yaml
   ```

   If it says `False`, go on to step 3. If it says `True`, go to step 4.

3. With no config file yet, copy the theme there as your config file. It does nothing if you have one. For Day:

   ```powershell
   if (-not (Test-Path ~/.gdu.yaml)) { Copy-Item Ports\gdu\dist\day\gdu.yaml ~/.gdu.yaml }
   ```

   For Night:

   ```powershell
   if (-not (Test-Path ~/.gdu.yaml)) { Copy-Item Ports\gdu\dist\night\gdu.yaml ~/.gdu.yaml }
   ```

   Go to step 5.

4. With a config file of your own, print the theme and copy the lines from `style:` down. For Day:

   ```powershell
   Get-Content Ports\gdu\dist\day\gdu.yaml
   ```

   For Night:

   ```powershell
   Get-Content Ports\gdu\dist\night\gdu.yaml
   ```

   Then open your config file, paste the lines over its `style:` section, or at the end if it has none, and save. Keep the rest of your file.

   ```powershell
   notepad "$HOME\.gdu.yaml"
   ```

5. Start gdu:

   ```powershell
   gdu
   ```

Files to use:

- Inglenook Day: [`dist/day/gdu.yaml`](dist/day/gdu.yaml)
- Inglenook Night: [`dist/night/gdu.yaml`](dist/night/gdu.yaml)

## Set the font

gdu draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in the terminal; see that terminal's Inglenook guide, such as [Windows Terminal](../windows-terminal/README.md) or [GNOME Terminal](../gnome-terminal/README.md).

## Check that it worked

The bars at the top and bottom are a quiet panel color instead of bright blue. Sizes show in terracotta, folder names in muted blue, and the selected row has a soft amber band.

## Switch between Day and Night

If your config file holds more than the theme, replace its `style:` section with the other variant's, as in the install step for a config file of your own.

If it holds nothing but the theme, copy the other variant over it, from the `Inglenook` folder you cloned. This replaces the whole file.

1. On Linux and macOS, for Night:

   ```sh
   cp Ports/gdu/dist/night/gdu.yaml ~/.config/gdu/gdu.yaml
   ```

   For Day:

   ```sh
   cp Ports/gdu/dist/day/gdu.yaml ~/.config/gdu/gdu.yaml
   ```

   On Windows, for Night:

   ```powershell
   Copy-Item Ports\gdu\dist\night\gdu.yaml ~/.gdu.yaml
   ```

   For Day:

   ```powershell
   Copy-Item Ports\gdu\dist\day\gdu.yaml ~/.gdu.yaml
   ```

2. Start gdu again.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. If your config file holds more than the theme, open it, delete the `style:` section, and save. On Linux and macOS (or `~/.gdu.yaml`, if that is the one you use):

   ```sh
   nano ~/.config/gdu/gdu.yaml
   ```

   On Windows:

   ```powershell
   notepad "$HOME\.gdu.yaml"
   ```

2. If it holds nothing but the theme, delete the file instead. On Linux and macOS:

   ```sh
   rm -f ~/.config/gdu/gdu.yaml
   ```

   On Windows:

   ```powershell
   if (Test-Path ~/.gdu.yaml) { Remove-Item -Force ~/.gdu.yaml }
   ```

## Troubleshooting

- **The header, footer or marked rows keep gdu's own colors**: your gdu is too old. Update it to 5.37 or newer.
- **The colors look washed out or wrong**: the terminal does not show 24-bit color. Try another terminal, or set `COLORTERM=truecolor`.

## Known limits

- **The disk list (`gdu -d`)** draws device names and sizes in gdu's own blue and yellow, which no setting changes.
- **Dialogs** (confirm delete, help, scan progress) and the size bars use the terminal's own colors. In an Inglenook terminal they match.

## Sources

- [gdu configuration options](https://github.com/dundee/gdu/blob/master/configuration.md)
- [gdu README: Configuration file](https://github.com/dundee/gdu#configuration-file)
