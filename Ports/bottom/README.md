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

bottom keeps its colors in the `[styles]` section of its config file, `bottom.toml`. The theme is a set of those sections, added to the end of the file.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Start bottom once, and quit with `q`. It writes a default `bottom.toml` the first time it runs.

   ```sh
   btm
   ```

3. Look for colors you already have in `~/.config/bottom/bottom.toml`:

   ```sh
   grep -n '^\[styles' ~/.config/bottom/bottom.toml
   ```

   If this prints nothing, go on to step 4. If it lists lines, open the file, delete each of those sections with the settings under it, and save:

   ```sh
   nano ~/.config/bottom/bottom.toml
   ```

4. Add the theme to the end of the file. It does nothing if there is still a `[styles` section. For Day:

   ```sh
   grep -q '^\[styles' ~/.config/bottom/bottom.toml || { echo; cat Ports/bottom/dist/day/inglenook-day.toml; } >> ~/.config/bottom/bottom.toml
   ```

   For Night:

   ```sh
   grep -q '^\[styles' ~/.config/bottom/bottom.toml || { echo; cat Ports/bottom/dist/night/inglenook-night.toml; } >> ~/.config/bottom/bottom.toml
   ```

5. Start bottom again:

   ```sh
   btm
   ```

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Start bottom once, and quit with `q`. It writes a default `bottom.toml` the first time it runs.

   ```sh
   btm
   ```

3. Look for colors you already have in `~/Library/Application Support/bottom/bottom.toml`:

   ```sh
   grep -n '^\[styles' "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

   If this prints nothing, go on to step 4. If it lists lines, open the file, delete each of those sections with the settings under it, and save:

   ```sh
   nano "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

4. Add the theme to the end of the file. It does nothing if there is still a `[styles` section. For Day:

   ```sh
   grep -q '^\[styles' "$HOME/Library/Application Support/bottom/bottom.toml" || { echo; cat Ports/bottom/dist/day/inglenook-day.toml; } >> "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

   For Night:

   ```sh
   grep -q '^\[styles' "$HOME/Library/Application Support/bottom/bottom.toml" || { echo; cat Ports/bottom/dist/night/inglenook-night.toml; } >> "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

5. Start bottom again:

   ```sh
   btm
   ```

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Start bottom once, and quit with `q`. It writes a default `bottom.toml` the first time it runs.

   ```powershell
   btm
   ```

3. Look for colors you already have in `%APPDATA%\bottom\bottom.toml`:

   ```powershell
   Select-String -Path "$env:APPDATA\bottom\bottom.toml" -Pattern '^\[styles'
   ```

   If this prints nothing, go on to step 4. If it lists lines, open the file, delete each of those sections with the settings under it, and save:

   ```powershell
   notepad "$env:APPDATA\bottom\bottom.toml"
   ```

4. Add the theme to the end of the file. It does nothing if there is still a `[styles` section. For Day:

   ```powershell
   if (-not (Select-String -Path "$env:APPDATA\bottom\bottom.toml" -Pattern '^\[styles' -Quiet)) { Add-Content "$env:APPDATA\bottom\bottom.toml" '', (Get-Content Ports\bottom\dist\day\inglenook-day.toml) }
   ```

   For Night:

   ```powershell
   if (-not (Select-String -Path "$env:APPDATA\bottom\bottom.toml" -Pattern '^\[styles' -Quiet)) { Add-Content "$env:APPDATA\bottom\bottom.toml" '', (Get-Content Ports\bottom\dist\night\inglenook-night.toml) }
   ```

5. Start bottom again:

   ```powershell
   btm
   ```

Files to use:

- Inglenook Day: [`dist/day/inglenook-day.toml`](dist/day/inglenook-day.toml)
- Inglenook Night: [`dist/night/inglenook-night.toml`](dist/night/inglenook-night.toml)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

bottom draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

The background turns the theme's soft neutral, the borders are quiet lines, and the widget you are in has an amber border.

## Switch between Day and Night

1. Take the theme out of `bottom.toml`. On Linux and macOS, this saves a copy next to it first, as `bottom.toml.inglenook.bak`. On Linux:

   ```sh
   cp ~/.config/bottom/bottom.toml ~/.config/bottom/bottom.toml.inglenook.bak &&
   sed '/^# Inglenook .* for bottom/,/^low_battery_color/d' ~/.config/bottom/bottom.toml.inglenook.bak > ~/.config/bottom/bottom.toml
   ```

   On macOS:

   ```sh
   cp "$HOME/Library/Application Support/bottom/bottom.toml" "$HOME/Library/Application Support/bottom/bottom.toml.inglenook.bak" &&
   sed '/^# Inglenook .* for bottom/,/^low_battery_color/d' "$HOME/Library/Application Support/bottom/bottom.toml.inglenook.bak" > "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

   On Windows, open the file, delete everything from the `# Inglenook` line to the `low_battery_color` line, and save:

   ```powershell
   notepad "$env:APPDATA\bottom\bottom.toml"
   ```

2. Add the other variant: run its command from step 4 of [Install](#install), from the `Inglenook` folder you cloned.

3. Restart `btm`.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Take the theme out of `bottom.toml`. On Linux and macOS, this saves a copy next to it first, as `bottom.toml.inglenook.bak`. On Linux:

   ```sh
   cp ~/.config/bottom/bottom.toml ~/.config/bottom/bottom.toml.inglenook.bak &&
   sed '/^# Inglenook .* for bottom/,/^low_battery_color/d' ~/.config/bottom/bottom.toml.inglenook.bak > ~/.config/bottom/bottom.toml
   ```

   On macOS:

   ```sh
   cp "$HOME/Library/Application Support/bottom/bottom.toml" "$HOME/Library/Application Support/bottom/bottom.toml.inglenook.bak" &&
   sed '/^# Inglenook .* for bottom/,/^low_battery_color/d' "$HOME/Library/Application Support/bottom/bottom.toml.inglenook.bak" > "$HOME/Library/Application Support/bottom/bottom.toml"
   ```

   On Windows, open the file, delete everything from the `# Inglenook` line to the `low_battery_color` line, and save:

   ```powershell
   notepad "$env:APPDATA\bottom\bottom.toml"
   ```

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
