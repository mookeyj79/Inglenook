# Inglenook for OpenCode

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** OpenCode 2.4.6 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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

- OpenCode 2 or newer. Its themes use a format that OpenCode 1 cannot read.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

## Install

### Linux and macOS

If you set `XDG_CONFIG_HOME`, use `$XDG_CONFIG_HOME/opencode` in place of `~/.config/opencode` below.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create OpenCode's themes folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/opencode/themes
   ```

3. Copy both variants into it. Keep their names: the name is how OpenCode lists them.

   ```sh
   cp Ports/opencode/dist/day/inglenook-day.json Ports/opencode/dist/night/inglenook-night.json ~/.config/opencode/themes/
   ```

4. Start OpenCode, press `Ctrl+P`, and choose **Open settings**:

   ```sh
   opencode
   ```

5. Open **Theme** and pick `inglenook-day` or `inglenook-night`.

### Windows

The themes folder is `%USERPROFILE%\.config\opencode\themes\`, or `$XDG_CONFIG_HOME/opencode/themes/` if you set `XDG_CONFIG_HOME`. Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create OpenCode's themes folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/opencode/themes
   ```

3. Copy both variants into it. Keep their names: the name is how OpenCode lists them.

   ```powershell
   Copy-Item Ports\opencode\dist\day\inglenook-day.json, Ports\opencode\dist\night\inglenook-night.json ~/.config/opencode/themes
   ```

4. Start OpenCode, press `Ctrl+P`, and choose **Open settings**:

   ```powershell
   opencode
   ```

5. Open **Theme** and pick `inglenook-day` or `inglenook-night`.

### Set it in the config file instead

In place of the last two steps, you can set the theme in `~/.config/opencode/cli.json`. If the file already has settings, add only the `"theme"` line to them. For Day:

```json
{
  "theme": { "name": "inglenook-day" }
}
```

For Night:

```json
{
  "theme": { "name": "inglenook-night" }
}
```

### Use it in one project only

Copy the files into a `.opencode/themes/` folder in that project instead of the themes folder above. Change `/path/to/project` to your project's folder. On Linux and macOS:

```sh
project=/path/to/project
mkdir -p "$project/.opencode/themes"
cp Ports/opencode/dist/day/inglenook-day.json Ports/opencode/dist/night/inglenook-night.json "$project/.opencode/themes/"
```

On Windows:

```powershell
$project = 'C:\path\to\project'
New-Item -ItemType Directory -Force "$project\.opencode\themes"
Copy-Item Ports\opencode\dist\day\inglenook-day.json, Ports\opencode\dist\night\inglenook-night.json "$project\.opencode\themes"
```

Files to use:

- Inglenook Day: [`dist/day/inglenook-day.json`](dist/day/inglenook-day.json)
- Inglenook Night: [`dist/night/inglenook-night.json`](dist/night/inglenook-night.json)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

OpenCode draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

The background turns the theme's soft neutral, the prompt sits on a slightly lifted panel, and the item you are on in a menu is marked in amber.

## Switch between Day and Night

1. Press `Ctrl+P` and choose **Open settings**.

2. Open **Theme** and pick the other variant. Both are in the list, because the install steps copy both.

Or change `theme.name` in `cli.json`.

Each file holds one variant, so OpenCode's **system** mode does not switch between them by itself.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. In **Theme**, pick another theme, such as `opencode`.

2. Delete the theme files. On Linux and macOS:

   ```sh
   rm -f ~/.config/opencode/themes/inglenook-day.json ~/.config/opencode/themes/inglenook-night.json
   ```

   On Windows:

   ```powershell
   Get-ChildItem ~/.config/opencode/themes -Filter 'inglenook-*.json' | Remove-Item
   ```

## Troubleshooting

- **The theme is not in the list**: check that the file ends in `.json` and sits in the themes folder.
- **OpenCode shows a theme error**: your OpenCode is older than 2. Update it.
- **Colors look wrong or blocky**: your terminal may not show 24-bit color.

## Known limits

- A few marks that OpenCode works out from the theme by itself, such as the hover shade of a message, may look the same as the surface under them.

## Sources

- [OpenCode docs: Themes](https://opencode.ai/docs/themes/)
- [OpenCode docs: CLI settings](https://opencode.ai/docs/cli/config/)
