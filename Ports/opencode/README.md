# Inglenook for OpenCode

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** OpenCode 2.4.6 on Linux Mint 22.3, in GNOME Terminal 3.52.0

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

## Before you start

- OpenCode 2 or newer. Its themes use a format that OpenCode 1 cannot read.
- A terminal that shows 24-bit color. Most do: Windows Terminal, GNOME Terminal, iTerm2, and others.

## Install

1. Pick the theme file: [`dist/day/inglenook-day.json`](dist/day/inglenook-day.json) for Inglenook Day, [`dist/night/inglenook-night.json`](dist/night/inglenook-night.json) for Inglenook Night.
2. Make OpenCode's themes folder if it does not exist: `~/.config/opencode/themes/` (on Windows, `%USERPROFILE%\.config\opencode\themes\`). If you set `XDG_CONFIG_HOME`, it is `$XDG_CONFIG_HOME/opencode/themes/`.
3. Save the theme file into that folder. Keep its name: the name is how OpenCode lists it.
4. Start `opencode`, press `Ctrl+P`, and choose **Open settings**.
5. Open **Theme** and pick `inglenook-day` or `inglenook-night`.

Instead of steps 4 and 5, you can set it in `~/.config/opencode/cli.json`:

```json
{
  "theme": { "name": "inglenook-day" }
}
```

To use the theme in one project only, save it in a `.opencode/themes/` folder in that project instead.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.json`
- Inglenook Night: `dist/night/inglenook-night.json`

## Set the font

Inglenook uses [IBM Plex Mono](https://github.com/IBM/plex). Where the app shows icons, use [BlexMono Nerd Font](https://www.nerdfonts.com/font-downloads) instead, the same font with icons added. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

OpenCode draws in your terminal's font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **IBM Plex Mono**.

## Check that it worked

The background turns the theme's soft neutral, the prompt sits on a slightly lifted panel, and the item you are on in a menu is marked in amber.

## Switch between Day and Night

1. Save both theme files in the themes folder.
2. Press `Ctrl+P`, choose **Open settings**, open **Theme**, and pick the other one. Or change `theme.name` in `cli.json`.

Each file holds one variant, so OpenCode's **system** mode does not switch between them by itself.

## Uninstall

1. In **Theme**, pick another theme, such as `opencode`.
2. Delete the theme file from the themes folder.

## Troubleshooting

- **The theme is not in the list**: check that the file ends in `.json` and sits in the themes folder.
- **OpenCode shows a theme error**: your OpenCode is older than 2. Update it.
- **Colors look wrong or blocky**: your terminal may not show 24-bit color.

## Known limits

- A few marks that OpenCode works out from the theme by itself, such as the hover shade of a message, may look the same as the surface under them.

## Sources

- [OpenCode docs: Themes](https://opencode.ai/docs/themes/)
- [OpenCode docs: CLI settings](https://opencode.ai/docs/cli/config/)
