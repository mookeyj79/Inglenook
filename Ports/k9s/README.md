# Inglenook for K9s

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Use a skin per cluster (optional)](#use-a-skin-per-cluster-optional)
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- K9s 0.50 or newer, on Windows, macOS, or Linux.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

## Install

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Show where K9s keeps its files:

   ```sh
   k9s info
   ```

   The **Skins dir** line normally says `~/.config/k9s/skins/`, and the **Config** line `~/.config/k9s/config.yaml`. If yours differ, use your folders in the next steps.

3. Create the skins folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p ~/.config/k9s/skins
   cp Ports/k9s/dist/day/inglenook-day.yaml Ports/k9s/dist/night/inglenook-night.yaml ~/.config/k9s/skins/
   ```

4. Open `config.yaml`:

   ```sh
   nano ~/.config/k9s/config.yaml
   ```

5. Set the skin under `k9s`, `ui`, and save. The name is the file name without `.yaml`. For Day:

   ```yaml
   k9s:
     ui:
       skin: inglenook-day
   ```

   For Night:

   ```yaml
   k9s:
     ui:
       skin: inglenook-night
   ```

   If the file already has a `k9s:` and a `ui:` section, add only the `skin:` line inside `ui:`.

6. Restart K9s.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Show where K9s keeps its files:

   ```sh
   k9s info
   ```

   The **Skins dir** line normally says `~/Library/Application Support/k9s/skins/`, and the **Config** line `~/Library/Application Support/k9s/config.yaml`. If yours differ, use your folders in the next steps.

3. Create the skins folder, if it is not there yet, and copy both variants into it:

   ```sh
   mkdir -p "$HOME/Library/Application Support/k9s/skins"
   cp Ports/k9s/dist/day/inglenook-day.yaml Ports/k9s/dist/night/inglenook-night.yaml "$HOME/Library/Application Support/k9s/skins/"
   ```

4. Open `config.yaml`:

   ```sh
   nano "$HOME/Library/Application Support/k9s/config.yaml"
   ```

5. Set the skin under `k9s`, `ui`, and save. The name is the file name without `.yaml`. For Day:

   ```yaml
   k9s:
     ui:
       skin: inglenook-day
   ```

   For Night:

   ```yaml
   k9s:
     ui:
       skin: inglenook-night
   ```

   If the file already has a `k9s:` and a `ui:` section, add only the `skin:` line inside `ui:`.

6. Restart K9s.

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Show where K9s keeps its files:

   ```powershell
   k9s info
   ```

   The **Skins dir** line normally says `%LOCALAPPDATA%\k9s\skins\`, and the **Config** line `%LOCALAPPDATA%\k9s\config.yaml`. If yours differ, use your folders in the next steps.

3. Create the skins folder, if it is not there yet, and copy both variants into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\k9s\skins"
   Copy-Item Ports\k9s\dist\day\inglenook-day.yaml, Ports\k9s\dist\night\inglenook-night.yaml "$env:LOCALAPPDATA\k9s\skins"
   ```

4. Open `config.yaml`:

   ```powershell
   notepad "$env:LOCALAPPDATA\k9s\config.yaml"
   ```

5. Set the skin under `k9s`, `ui`, and save. The name is the file name without `.yaml`. For Day:

   ```yaml
   k9s:
     ui:
       skin: inglenook-day
   ```

   For Night:

   ```yaml
   k9s:
     ui:
       skin: inglenook-night
   ```

   If the file already has a `k9s:` and a `ui:` section, add only the `skin:` line inside `ui:`.

6. Restart K9s.

### Try a skin first

To try a skin without editing `config.yaml`, copy the files as above, then start K9s with the `K9S_SKIN` environment variable. Use `inglenook-night` for Night. On Linux and macOS:

```sh
K9S_SKIN=inglenook-day k9s
```

On Windows, where it lasts until you close the PowerShell window:

```powershell
$env:K9S_SKIN = 'inglenook-day'
k9s
```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.yaml`
- Inglenook Night: `dist/night/inglenook-night.yaml`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

K9s draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

The background turns the theme's soft neutral, the selected row has a warm amber tint, and the border of the focused view is amber. Pods that fail show in a muted red, and finished jobs fade to gray.

## Switch between Day and Night

1. Open `config.yaml`, change `skin:` to `inglenook-day` or `inglenook-night`, and save. Both skins are in place, because the install steps copy both.

   On Linux:

   ```sh
   nano ~/.config/k9s/config.yaml
   ```

   On macOS:

   ```sh
   nano "$HOME/Library/Application Support/k9s/config.yaml"
   ```

   On Windows:

   ```powershell
   notepad "$env:LOCALAPPDATA\k9s\config.yaml"
   ```

2. Restart K9s.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Use a skin per cluster (optional)

Each context can have its own skin, so production and test clusters look different. Set `skin:` under `k9s` in that context's own `config.yaml`, at `<cluster>/<context>/config.yaml` in the folder `k9s info` lists as **Contexts dir**:

```yaml
k9s:
  skin: inglenook-day
```

## Make it see-through (optional)

The theme draws its own background. To let your terminal's background show through, edit your copy of the skin file and set each `bgColor` you want see-through to `default`.

## Uninstall

1. Open `config.yaml`, remove the `skin:` line, and save.

   On Linux:

   ```sh
   nano ~/.config/k9s/config.yaml
   ```

   On macOS:

   ```sh
   nano "$HOME/Library/Application Support/k9s/config.yaml"
   ```

   On Windows:

   ```powershell
   notepad "$env:LOCALAPPDATA\k9s\config.yaml"
   ```

2. Delete the skin files. On Linux:

   ```sh
   rm -f ~/.config/k9s/skins/inglenook-day.yaml ~/.config/k9s/skins/inglenook-night.yaml
   ```

   On macOS:

   ```sh
   rm -f "$HOME/Library/Application Support/k9s/skins/inglenook-day.yaml" "$HOME/Library/Application Support/k9s/skins/inglenook-night.yaml"
   ```

   On Windows:

   ```powershell
   Get-ChildItem "$env:LOCALAPPDATA\k9s\skins" -Filter 'inglenook-*.yaml' | Remove-Item
   ```

3. Restart K9s.

## Troubleshooting

- **Nothing changed**: the skin name must match the file name without `.yaml`, and the file must be in the folder `k9s info` lists as **Skins dir**. A `K9S_SKIN` variable set in your shell wins over `config.yaml`.
- **Colors look wrong or blocky**: your terminal may not show 24-bit color. Try another terminal, or check that `COLORTERM` is set to `truecolor`.

## Known limits

- Healthy rows of every resource, including running pods, are plain text. K9s uses one color for every ordinary row, so running pods are not green.
- Values in the YAML view are one color: K9s does not tell strings from numbers there.
- Pods that are deleting and pods that fail share a color.

## Sources

- [K9s Skins](https://k9scli.io/topics/skins/)
- [K9s README: Configuration and Skins](https://github.com/derailed/k9s#k9s-configuration)
- [K9s skin keys (internal/config/styles.go)](https://github.com/derailed/k9s/blob/v0.51.0/internal/config/styles.go)
- The file layout follows [Catppuccin for k9s](https://github.com/catppuccin/k9s) ([MIT License](https://github.com/catppuccin/k9s/blob/main/LICENSE), Copyright (c) 2021 Catppuccin). Its license notice is at the top of each skin file.
