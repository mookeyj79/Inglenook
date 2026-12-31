# Inglenook for server-motd

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Server-MOTD at commit 8e0830f on Linux Mint 27, in GNOME Terminal 3.58.0\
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

- The first server-motd release with `[colors]` (`server-motd --help` lists `--colors`).
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

Each variant is one file, `server-motd.toml`, holding only a `[colors]` table. Use it in one of the three ways below.

## Install

### Put it in config.toml (the login banner)

This is the way that reaches the banner shown at login.

#### Linux

The config file is `/etc/server-motd/config.toml`.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. See whether your server-motd config already has a `[colors]` table:

   ```sh
   sudo grep -n '^\[colors\]' /etc/server-motd/config.toml
   ```

   If this prints nothing, go on to step 3. If it finds one, open the file, delete that table, and save:

   ```sh
   sudo nano /etc/server-motd/config.toml
   ```

3. Add the theme to the end of the file. It does nothing if there is still a `[colors]` table. For Day:

   ```sh
   sudo grep -q '^\[colors\]' /etc/server-motd/config.toml || { echo; cat Ports/server-motd/dist/day/server-motd.toml; } | sudo tee -a /etc/server-motd/config.toml
   ```

   For Night:

   ```sh
   sudo grep -q '^\[colors\]' /etc/server-motd/config.toml || { echo; cat Ports/server-motd/dist/night/server-motd.toml; } | sudo tee -a /etc/server-motd/config.toml
   ```

4. Check the file. It prints no warning about colors.

   ```sh
   server-motd check --no-probe
   ```

#### Windows

The config file is `%APPDATA%\server-motd\config.toml`. Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. See whether your server-motd config already has a `[colors]` table:

   ```powershell
   Select-String -Path "$env:APPDATA\server-motd\config.toml" -Pattern '^\[colors\]'
   ```

   If this prints nothing, go on to step 3. If it finds one, open the file, delete that table, and save:

   ```powershell
   notepad "$env:APPDATA\server-motd\config.toml"
   ```

3. Add the theme to the end of the file. It does nothing if there is still a `[colors]` table. For Day:

   ```powershell
   if (-not (Select-String -Path "$env:APPDATA\server-motd\config.toml" -Pattern '^\[colors\]' -Quiet)) { Add-Content "$env:APPDATA\server-motd\config.toml" '', (Get-Content Ports\server-motd\dist\day\server-motd.toml) }
   ```

   For Night:

   ```powershell
   if (-not (Select-String -Path "$env:APPDATA\server-motd\config.toml" -Pattern '^\[colors\]' -Quiet)) { Add-Content "$env:APPDATA\server-motd\config.toml" '', (Get-Content Ports\server-motd\dist\night\server-motd.toml) }
   ```

4. Check the file. It prints no warning about colors.

   ```powershell
   server-motd check --no-probe
   ```

### Pass the file with --colors

The file's colors are laid over any `[colors]` in `config.toml`.

1. Get the theme files, in any shell:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the file for your variant into `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`). On Linux, for Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/server-motd/dist/day/server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/server-motd/dist/night/server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   In PowerShell on Windows, for Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports\server-motd\dist\day\server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports\server-motd\dist\night\server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

3. Run server-motd with it. On Linux:

   ```sh
   server-motd --colors ~/.config/inglenook/server-motd.toml
   ```

   On Windows:

   ```powershell
   server-motd --colors "$HOME\.config\inglenook\server-motd.toml"
   ```

### With the Ansible role

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Print the colors of your variant. For Day:

   ```sh
   cat Ports/server-motd/dist/day/server-motd.toml
   ```

   For Night:

   ```sh
   cat Ports/server-motd/dist/night/server-motd.toml
   ```

3. Add them as a `colors` dict under `server_motd_config`, with each value from the file:

   ```yaml
   server_motd_config:
     colors:
       border: "..."
       title: "..."
       heading: "..."
       label: "..."
       info: "..."
       ok: "..."
       warn: "..."
       crit: "..."
       unavailable: "..."
     modules: [...]
   ```

Files to use:

- Inglenook Day: [`dist/day/server-motd.toml`](dist/day/server-motd.toml)
- Inglenook Night: [`dist/night/server-motd.toml`](dist/night/server-motd.toml)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

server-motd draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

Log in again, or run `server-motd`. The host name at the top is a warm amber, labels are a quieter gray than values, and pending updates show in a yellow-brown.

## Switch between Day and Night

If the theme is in `config.toml`:

1. Open the file, delete the `[colors]` table, and save. On Linux:

   ```sh
   sudo nano /etc/server-motd/config.toml
   ```

   On Windows:

   ```powershell
   notepad "$env:APPDATA\server-motd\config.toml"
   ```

2. Add the other variant: run its command from step 3 of [Put it in config.toml](#put-it-in-configtoml-the-login-banner), from the `Inglenook` folder you cloned.

If you pass the file with `--colors`:

1. Copy the other variant's file over the one you have, from the `Inglenook` folder you cloned. On Linux, for Night:

   ```sh
   cp Ports/server-motd/dist/night/server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   For Day:

   ```sh
   cp Ports/server-motd/dist/day/server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   On Windows, for Night:

   ```powershell
   Copy-Item Ports\server-motd\dist\night\server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

   For Day:

   ```powershell
   Copy-Item Ports\server-motd\dist\day\server-motd.toml ~/.config/inglenook/server-motd.toml
   ```

With the Ansible role, put the other variant's values in the `colors` dict and run your playbook again.

## Switch automatically

### Windows and Linux

**Coming soon...**

## Uninstall

1. If the theme is in `config.toml`, open the file, delete the `[colors]` table, and save. On Linux:

   ```sh
   sudo nano /etc/server-motd/config.toml
   ```

   On Windows:

   ```powershell
   notepad "$env:APPDATA\server-motd\config.toml"
   ```

   With the Ansible role, delete the `colors` dict and run your playbook again.

2. If you pass the file with `--colors`, stop passing it, and delete the file. On Linux:

   ```sh
   rm -f ~/.config/inglenook/server-motd.toml
   ```

   On Windows:

   ```powershell
   if (Test-Path ~/.config/inglenook/server-motd.toml) { Remove-Item ~/.config/inglenook/server-motd.toml }
   ```

server-motd is back to your terminal's own colors.

## Troubleshooting

- **No colors at all**: the output is not a terminal, or `--color never` is set. The login hook passes `--color always`.
- **A warning about a color key or value**: your server-motd is older than the first release with `[colors]`, or the table is in the file twice. Keep one `[colors]` table.
- **`--colors` is ignored**: the login banner runs from its own hook, which reads `config.toml` only. Add the table there instead.

## Known limits

- server-motd sets text colors only. The background is your terminal's, so use it with an Inglenook terminal theme.
- The banner and module titles are always bold.

## Sources

- [server-motd configuration: Colors](https://github.com/mookeyj79/Server-MOTD/blob/master/docs/configuration.md#colors)
