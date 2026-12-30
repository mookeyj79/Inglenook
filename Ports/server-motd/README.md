# Inglenook for server-motd

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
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

Each variant is one file, `server-motd.toml`, holding only a `[colors]` table. Use it one of three ways below.

## Install

### Paste it into config.toml (the login banner)

This is the way that reaches the banner shown at login.

1. Open your server-motd config: `/etc/server-motd/config.toml` on Linux, `%APPDATA%\server-motd\config.toml` on Windows.
2. Open [`dist/day/server-motd.toml`](dist/day/server-motd.toml) or [`dist/night/server-motd.toml`](dist/night/server-motd.toml) and copy the `[colors]` table.
3. Paste it at the end of `config.toml`. If the file already has a `[colors]` table, replace that one.
4. Run `server-motd check --no-probe`. It prints no warning about colors.

### Pass the file with --colors

1. Create the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`).
2. Save [`dist/day/server-motd.toml`](dist/day/server-motd.toml) or [`dist/night/server-motd.toml`](dist/night/server-motd.toml) there as `server-motd.toml`.
3. Run:

   ```sh
   server-motd --colors ~/.config/inglenook/server-motd.toml
   ```

The file's colors are laid over any `[colors]` in `config.toml`.

### With the Ansible role

Add the table as a `colors` dict under `server_motd_config`, with the values from the variant's file:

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

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

server-motd draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

Log in again, or run `server-motd`. The host name at the top is a warm amber, labels are a quieter gray than values, and pending updates show in a yellow-brown.

## Switch between Day and Night

1. Replace the `[colors]` table in `config.toml`, or the file in `~/.config/inglenook/`, with the other variant's.

## Switch automatically

### Windows and Linux

**Coming soon...**

## Uninstall

1. Delete the `[colors]` table from `config.toml`, or stop passing `--colors`.
2. server-motd is back to your terminal's own colors.

## Troubleshooting

- **No colors at all**: the output is not a terminal, or `--color never` is set. The login hook passes `--color always`.
- **A warning about a color key or value**: your server-motd is older than the first release with `[colors]`, or the table was pasted twice. Keep one `[colors]` table.
- **`--colors` is ignored**: the login banner runs from its own hook, which reads `config.toml` only. Paste the table there instead.

## Known limits

- server-motd sets text colors only. The background is your terminal's, so use it with an Inglenook terminal theme.
- The banner and module titles are always bold.

## Sources

- [server-motd configuration: Colors](https://github.com/mookeyj79/Server-MOTD/blob/master/docs/configuration.md#colors)
