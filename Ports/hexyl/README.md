# Inglenook for hexyl

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** hexyl 0.17.0 on Linux Mint 22.3\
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

- hexyl 0.17 or newer. Check with `hexyl --version`. Debian and Ubuntu ship an older hexyl that ignores these colors: get 0.17 from the [release page](https://github.com/sharkdp/hexyl/releases), or with `cargo install hexyl`, Homebrew, or Scoop.
- A terminal that shows 24-bit color, such as Windows Terminal or GNOME Terminal. For the full look, theme the terminal with Inglenook too.

## Install

hexyl reads its colors from environment variables. The theme is a file that sets them, which your shell loads when it starts.

### Zsh or Bash (Linux, macOS, WSL)

1. Create the folder `~/.config/inglenook/`.
2. Save [`dist/day/hexyl.sh`](dist/day/hexyl.sh) or [`dist/night/hexyl.sh`](dist/night/hexyl.sh) there as `hexyl.sh`.
3. Add this line to the end of `~/.zshrc` (Zsh) or `~/.bashrc` (Bash):

   ```sh
   source ~/.config/inglenook/hexyl.sh
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Create the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`).
2. Save [`dist/day/hexyl.ps1`](dist/day/hexyl.ps1) or [`dist/night/hexyl.ps1`](dist/night/hexyl.ps1) there as `hexyl.ps1`.
3. Run `notepad $PROFILE` (or open `$PROFILE` in any editor) and add this line to the end:

   ```powershell
   . ~/.config/inglenook/hexyl.ps1
   ```

4. Open a new PowerShell window.

### Setting the variables another way

Copy the `HEXYL_COLOR_*` lines from [`dist/day/hexyl.sh`](dist/day/hexyl.sh) for Inglenook Day or [`dist/night/hexyl.sh`](dist/night/hexyl.sh) for Inglenook Night.

Files to use:

- Inglenook Day: `dist/day/hexyl.sh`, `dist/day/hexyl.ps1`
- Inglenook Night: `dist/night/hexyl.sh`, `dist/night/hexyl.ps1`

## Set the font

hexyl uses your terminal's font. Set it there, for example in Windows Terminal under **Settings**, your profile, **Appearance**, **Font face**, or in GNOME Terminal under **Preferences**, your profile, **Text**, **Custom font**.

1. Pick **FiraCode Nerd Font Mono**. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `hexyl --print-color-table`. Each kind of byte shows in its own color: null bytes and the offset column quiet, text green, other ASCII bytes a terracotta brown, and bytes above 0x7F a soft purple.

## Switch between Day and Night

1. Save the other variant's file over `~/.config/inglenook/hexyl.sh` (or `hexyl.ps1`).
2. Open a new terminal.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Remove the `source ~/.config/inglenook/hexyl.sh` line (or the `. ~/.config/inglenook/hexyl.ps1` line) from your profile.
2. Delete the file from `~/.config/inglenook/`.
3. Open a new terminal. hexyl is back to its own colors.

## Troubleshooting

- **The colors did not change**: run `hexyl --version`. Versions before 0.17 ignore the variables.
- **The colors look wrong or too bright**: your terminal may not show 24-bit color. Use a terminal that does.
- **No colors at all**: the `NO_COLOR` variable is set, or the output is not going to a terminal. Use `hexyl --color=always` to force them.

## Known limits

- The background, the border lines, and the help text come from your terminal, not from this theme.
- `--color-scheme gradient` uses hexyl's own fixed colors and ignores the theme.
- Whitespace shows its color only in the hex columns; in the text column it is a dot or a blank.

## Sources

- [hexyl README: Configuration](https://github.com/sharkdp/hexyl#configuration)
- [hexyl releases](https://github.com/sharkdp/hexyl/releases)
