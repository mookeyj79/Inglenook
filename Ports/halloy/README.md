# Inglenook for Halloy

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Halloy 2026.9 on Linux Mint 22.3\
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

- Halloy 2026.9 or later. The version is in the user menu at the bottom of the sidebar.
- Run Halloy once, so it creates its configuration folder and `config.toml`.

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Halloy's themes folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\halloy\themes"
   ```

3. Copy both themes into it. Keep their names: Halloy names a theme after its file.

   ```powershell
   Copy-Item Ports/halloy/dist/day/inglenook-day.toml "$env:APPDATA\halloy\themes"
   Copy-Item Ports/halloy/dist/night/inglenook-night.toml "$env:APPDATA\halloy\themes"
   ```

4. Open Halloy's `config.toml` in Notepad:

   ```powershell
   notepad "$env:APPDATA\halloy\config.toml"
   ```

5. Paste this line at the very top, above every line that starts with `[`. If the file already has a `theme =` line, replace it.

   ```toml
   theme = { light = "inglenook-day", dark = "inglenook-night" }
   ```

6. Find the `[buffer.nickname]` section and set its `color` so nicknames use the theme. If there is no such section, paste this at the end of the file:

   ```toml
   [buffer.nickname]
   color = "solid"
   ```

7. Save the file and close the editor.

8. In Halloy, open the user menu at the bottom of the sidebar and choose **Reload config**, or restart Halloy.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Halloy's themes folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/Library/Application Support/halloy/themes"
   ```

3. Copy both themes into it. Keep their names: Halloy names a theme after its file.

   ```sh
   cp Ports/halloy/dist/day/inglenook-day.toml "$HOME/Library/Application Support/halloy/themes"
   cp Ports/halloy/dist/night/inglenook-night.toml "$HOME/Library/Application Support/halloy/themes"
   ```

4. Open Halloy's `config.toml` in a text editor, such as nano:

   ```sh
   nano "$HOME/Library/Application Support/halloy/config.toml"
   ```

5. Paste this line at the very top, above every line that starts with `[`. If the file already has a `theme =` line, replace it.

   ```toml
   theme = { light = "inglenook-day", dark = "inglenook-night" }
   ```

6. Find the `[buffer.nickname]` section and set its `color` so nicknames use the theme. If there is no such section, paste this at the end of the file:

   ```toml
   [buffer.nickname]
   color = "solid"
   ```

7. Save the file and close the editor. In nano, press **Ctrl+O**, **Enter**, then **Ctrl+X**.

8. In Halloy, open the user menu at the bottom of the sidebar and choose **Reload config**, or restart Halloy.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Halloy's themes folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/.config/halloy/themes"
   ```

3. Copy both themes into it. Keep their names: Halloy names a theme after its file.

   ```sh
   cp Ports/halloy/dist/day/inglenook-day.toml "$HOME/.config/halloy/themes"
   cp Ports/halloy/dist/night/inglenook-night.toml "$HOME/.config/halloy/themes"
   ```

4. Open Halloy's `config.toml` in a text editor, such as nano:

   ```sh
   nano "$HOME/.config/halloy/config.toml"
   ```

5. Paste this line at the very top, above every line that starts with `[`. If the file already has a `theme =` line, replace it.

   ```toml
   theme = { light = "inglenook-day", dark = "inglenook-night" }
   ```

6. Find the `[buffer.nickname]` section and set its `color` so nicknames use the theme. If there is no such section, paste this at the end of the file:

   ```toml
   [buffer.nickname]
   color = "solid"
   ```

7. Save the file and close the editor. In nano, press **Ctrl+O**, **Enter**, then **Ctrl+X**.

8. In Halloy, open the user menu at the bottom of the sidebar and choose **Reload config**, or restart Halloy.

### Linux (Flatpak)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Halloy's themes folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/.var/app/org.squidowl.halloy/config/halloy/themes"
   ```

3. Copy both themes into it. Keep their names: Halloy names a theme after its file.

   ```sh
   cp Ports/halloy/dist/day/inglenook-day.toml "$HOME/.var/app/org.squidowl.halloy/config/halloy/themes"
   cp Ports/halloy/dist/night/inglenook-night.toml "$HOME/.var/app/org.squidowl.halloy/config/halloy/themes"
   ```

4. Open Halloy's `config.toml` in a text editor, such as nano:

   ```sh
   nano "$HOME/.var/app/org.squidowl.halloy/config/halloy/config.toml"
   ```

5. Paste this line at the very top, above every line that starts with `[`. If the file already has a `theme =` line, replace it.

   ```toml
   theme = { light = "inglenook-day", dark = "inglenook-night" }
   ```

6. Find the `[buffer.nickname]` section and set its `color` so nicknames use the theme. If there is no such section, paste this at the end of the file:

   ```toml
   [buffer.nickname]
   color = "solid"
   ```

7. Save the file and close the editor. In nano, press **Ctrl+O**, **Enter**, then **Ctrl+X**.

8. In Halloy, open the user menu at the bottom of the sidebar and choose **Reload config**, or restart Halloy.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.toml`
- Inglenook Night: `dist/night/inglenook-night.toml`

### Colored nicknames (optional, one variant)

With `color = "solid"` every nickname has the same color, and it follows Day and Night. To give each person their own color instead, use one variant only (see [Switch between Day and Night](#switch-between-day-and-night)), then:

1. In the `Inglenook` folder, print the nickname colors for your variant. For Day:

   ```sh
   cat Ports/halloy/dist/day/nicknames.toml
   ```

   For Night:

   ```sh
   cat Ports/halloy/dist/night/nicknames.toml
   ```

2. Copy the `color = { palette = [...] }` line it prints.

3. Open `config.toml` with the command in step 4 of [Install](#install), and paste the line in place of `color = "solid"` under `[buffer.nickname]`.

4. Save the file and choose **Reload config** in Halloy.

Each person keeps the same color every time. The colors are made for one variant, so change this line back to `color = "solid"` if you go back to following your system.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open `config.toml` with the command in step 4 of [Install](#install).
2. Find the `[font]` section and set its `family`. If there is no such section, paste this at the end of the file:

   ```toml
   [font]
   family = "FiraCode Nerd Font Mono"
   ```

3. Restart Halloy. Font changes need a restart; **Reload config** is not enough.

## Check that it worked

The sidebar and pane title bars are a soft, slightly deeper shade than the chat. The selected channel in the sidebar has a warm amber tint, and links are amber.

## Switch between Day and Night

Halloy follows your system once it is set up as in [Install](#install). To always use one variant instead:

1. Open `config.toml` with the command in step 4 of [Install](#install).

2. Replace the `theme =` line at the top. For Day:

   ```toml
   theme = "inglenook-day"
   ```

   For Night:

   ```toml
   theme = "inglenook-night"
   ```

3. Save the file and choose **Reload config** in Halloy.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.** The `theme = { light = ..., dark = ... }` line from [Install](#install) does this. There is nothing more to set up.

## Uninstall

### Windows

1. Open `config.toml`:

   ```powershell
   notepad "$env:APPDATA\halloy\config.toml"
   ```

2. Delete the `theme =` line, or set it back to Halloy's own theme:

   ```toml
   theme = "ferra"
   ```

3. Delete the `color =` line under `[buffer.nickname]`, or set it back to Halloy's own colors:

   ```toml
   color = "unique"
   ```

4. Save the file and choose **Reload config** in Halloy.

5. Remove the theme files:

   ```powershell
   Remove-Item "$env:APPDATA\halloy\themes\inglenook-day.toml", "$env:APPDATA\halloy\themes\inglenook-night.toml" -ErrorAction SilentlyContinue
   ```

### macOS

1. Open `config.toml`:

   ```sh
   nano "$HOME/Library/Application Support/halloy/config.toml"
   ```

2. Delete the `theme =` line, or set it back to Halloy's own theme:

   ```toml
   theme = "ferra"
   ```

3. Delete the `color =` line under `[buffer.nickname]`, or set it back to Halloy's own colors:

   ```toml
   color = "unique"
   ```

4. Save the file and choose **Reload config** in Halloy.

5. Remove the theme files:

   ```sh
   rm -f "$HOME/Library/Application Support/halloy/themes/inglenook-day.toml" "$HOME/Library/Application Support/halloy/themes/inglenook-night.toml"
   ```

### Linux

1. Open `config.toml`:

   ```sh
   nano "$HOME/.config/halloy/config.toml"
   ```

2. Delete the `theme =` line, or set it back to Halloy's own theme:

   ```toml
   theme = "ferra"
   ```

3. Delete the `color =` line under `[buffer.nickname]`, or set it back to Halloy's own colors:

   ```toml
   color = "unique"
   ```

4. Save the file and choose **Reload config** in Halloy.

5. Remove the theme files:

   ```sh
   rm -f "$HOME/.config/halloy/themes/inglenook-day.toml" "$HOME/.config/halloy/themes/inglenook-night.toml"
   ```

### Linux (Flatpak)

1. Open `config.toml`:

   ```sh
   nano "$HOME/.var/app/org.squidowl.halloy/config/halloy/config.toml"
   ```

2. Delete the `theme =` line, or set it back to Halloy's own theme:

   ```toml
   theme = "ferra"
   ```

3. Delete the `color =` line under `[buffer.nickname]`, or set it back to Halloy's own colors:

   ```toml
   color = "unique"
   ```

4. Save the file and choose **Reload config** in Halloy.

5. Remove the theme files:

   ```sh
   rm -f "$HOME/.var/app/org.squidowl.halloy/config/halloy/themes/inglenook-day.toml" "$HOME/.var/app/org.squidowl.halloy/config/halloy/themes/inglenook-night.toml"
   ```

## Troubleshooting

- **Halloy still shows its default colors**: the `theme =` line must be above every `[section]` line in `config.toml`. Below a section, Halloy reads it as part of that section.
- **Halloy says the config is invalid after adding the nickname colors**: `config.toml` has `[buffer.nickname]` twice. Keep one, with the `color =` line in it.
- **Nicknames are bright and every one is a different hue**: the `color` line under `[buffer.nickname]` is missing or says `"unique"`. Set it to `"solid"` or to the palette line.
- **The font did not change**: restart Halloy, and check that the name is exactly `FiraCode Nerd Font Mono`.

## Known limits

- Halloy fades some things itself: the row under the mouse in a chat, the message you jumped to, and the names of people who are away. These are lighter versions of the theme's colors.
- Halloy's default `"unique"` nickname colors are picked by Halloy, not by the theme. Keep `"solid"` or the theme's own list to stay on the theme's colors.
- The theme's nickname list is for one variant at a time. While following your system, nicknames share one color.
- Colors that people send in messages (mIRC colors) follow the theme. White text sent on Day, or black text sent on Night, is hard to read, as it is in a terminal.

## Sources

- [Halloy: Themes](https://halloy.chat/configuration/themes)
- [Halloy: Custom themes](https://halloy.chat/guides/custom-themes)
- [Halloy: Buffer, nickname color](https://halloy.chat/configuration/buffer)
- [Halloy: Font](https://halloy.chat/configuration/font)
- [Halloy: Configuration directory](https://halloy.chat/configuration)
