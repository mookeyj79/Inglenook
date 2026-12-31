# Inglenook for Windows Terminal

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Windows Terminal 1.25.3131.0 on Windows Server 2025\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

The port has two parts:

- **Color schemes** color the terminal text and background. They install as a [JSON fragment](https://learn.microsoft.com/windows/terminal/json-fragment-extensions), so you copy two files and paste nothing.
- **Themes** color the tab row and the window frame. Fragments cannot hold themes, so these are pasted into `settings.json`.

Installed this way, Windows Terminal follows your Windows light or dark setting: Day in light mode, Night in dark mode.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- Windows Terminal 1.16 or later. Check it in **Settings** > **About**.
- The window frame color needs Windows 11. Everything else also works on Windows 10.
- A text editor for `settings.json`. Windows Terminal opens it in your default editor.

## Install

### Color schemes

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create a folder for the color schemes:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\Microsoft\Windows Terminal\Fragments\Inglenook"
   ```

3. Copy the Day and Night color schemes into it:

   ```powershell
   Copy-Item Ports/windows-terminal/dist/day/schemes-day.json "$env:LOCALAPPDATA\Microsoft\Windows Terminal\Fragments\Inglenook"
   Copy-Item Ports/windows-terminal/dist/night/schemes-night.json "$env:LOCALAPPDATA\Microsoft\Windows Terminal\Fragments\Inglenook"
   ```

### Themes

4. Put both themes on the clipboard, with the comma that goes between them:

   ```powershell
   $themes = foreach ($file in 'day/themes-day.json', 'night/themes-night.json') {
       (Get-Content -Raw "Ports/windows-terminal/dist/$file" | ConvertFrom-Json).themes | ConvertTo-Json -Depth 5
   }
   $themes -join ",`n" | Set-Clipboard
   ```

5. Press **Ctrl+,** to open **Settings**.
6. Click **Open JSON file** in the bottom-left corner. `settings.json` opens in your editor.
7. Find the line `"themes": [`. If there is none, add this on a new line right after the first `{` in the file:

   ```json
   "themes": [],
   ```

8. Click right after the `[` of `"themes"` and paste. If the brackets already held other themes, type a comma after what you pasted.
9. Find the top-level `"theme"` line (add it after `"themes"` if missing) and set it to:

    ```json
    "theme": { "dark": "Inglenook Night", "light": "Inglenook Day" },
    ```

### Profile defaults

10. Find `"defaults"` inside `"profiles"`. Paste these lines inside its braces. If other lines follow them, add a comma after the last one:

    ```json
    "colorScheme": { "dark": "Inglenook Night", "light": "Inglenook Day" },
    "intenseTextStyle": "bold",
    "font": { "face": "FiraCode Nerd Font Mono" }
    ```

    `intenseTextStyle` keeps bold text in the normal text color instead of a lighter gray.
11. Save `settings.json`. If Windows Terminal shows an error banner, a comma is missing or extra (see [Troubleshooting](#troubleshooting)).
12. Close every Windows Terminal window, then open it again. It reads the color schemes only when it starts.

If a profile in `"list"` sets its own `colorScheme`, `intenseTextStyle`, or `font`, it overrides these defaults. Remove those lines from the profile to use Inglenook.

Files to use:

- Inglenook Day: `dist/day/schemes-day.json`, `dist/day/themes-day.json`
- Inglenook Night: `dist/night/schemes-night.json`, `dist/night/themes-night.json`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

Step 10 of [Install](#install) already sets it. To set it from the settings screen instead:

1. Press **Ctrl+,**, then click **Defaults** under **Profiles** in the left menu.
2. Click **Appearance**, then **Font face**.
3. Pick **FiraCode Nerd Font Mono**, then click **Save**.

## Check that it worked

Open a new tab. In light mode the background is a soft, faintly green off-white; in dark mode it is a warm dark brown. In PowerShell, run `Write-Host "error" -ForegroundColor Red`: the word shows in a calm brick red, softer than the default red.

## Switch between Day and Night

Windows Terminal follows Windows, as described in [Switch automatically](#switch-automatically).

To keep one variant whatever Windows uses:

1. Open `settings.json` (steps 5 and 6 of [Install](#install)).
2. Change the `"theme"` line. For Day:

   ```json
   "theme": "Inglenook Day",
   ```

   For Night:

   ```json
   "theme": "Inglenook Night",
   ```

3. In `"profiles"` > `"defaults"`, change the `"colorScheme"` line to the same variant. For Day:

   ```json
   "colorScheme": "Inglenook Day",
   ```

   For Night:

   ```json
   "colorScheme": "Inglenook Night",
   ```

4. Save.

## Switch automatically

### Windows

**Follows the system by itself.** With both variants set up as in [Install](#install), Windows Terminal changes when Windows does. Set the mode in Windows **Settings** > **Personalization** > **Colors** > **Choose your mode**.

## Make it see-through (optional)

The theme is solid. Windows Terminal has its own transparency settings, `opacity` and `useAcrylic`, which you can add to `"defaults"`. See [Appearance profile settings](https://learn.microsoft.com/windows/terminal/customize-settings/profile-appearance#transparency).

## Uninstall

1. In PowerShell, delete the color schemes:

   ```powershell
   Remove-Item -Recurse -Force "$env:LOCALAPPDATA\Microsoft\Windows Terminal\Fragments\Inglenook" -ErrorAction Ignore
   ```

2. Open `settings.json` (steps 5 and 6 of [Install](#install)).
3. Remove the two Inglenook objects from `"themes"`.
4. Set the `"theme"` line back to:

   ```json
   "theme": "system",
   ```

5. Remove the `colorScheme`, `intenseTextStyle`, and `font` lines you added to `"defaults"`.
6. Save, then restart Windows Terminal.

## Troubleshooting

- **The Inglenook schemes are missing from the Color scheme list**: check that both files are in `%LOCALAPPDATA%\Microsoft\Windows Terminal\Fragments\Inglenook`, and restart every Windows Terminal window. Copy the files from the repo again if you edited them; Windows Terminal ignores a fragment saved as UTF-16.
- **Error banner after saving `settings.json`**: usually a missing comma between pasted theme objects, or a trailing comma after the last one.
- **Day shows in dark mode, or Night in light mode**: `"theme"` and `"colorScheme"` must both be the `{ "dark": ..., "light": ... }` pair from steps 9 and 10 of [Install](#install).
- **Some colors look shifted**: set `"adjustIndistinguishableColors": "never"` in `"defaults"`. That setting changes text colors it thinks are too close to the background.

## Known limits

- **Tab and menu text color** cannot be set. It is light text in dark mode and dark text in light mode.
- **Selected text** keeps its own color on the selection. Windows Terminal has no setting for the color of selected text.
- **The window frame color** needs Windows 11.
- **The scrollbar, command palette, and settings screen** keep Windows Terminal's own light or dark look.

## Sources

- [Color schemes](https://learn.microsoft.com/windows/terminal/customize-settings/color-schemes)
- [Themes](https://learn.microsoft.com/windows/terminal/customize-settings/themes)
- [Appearance profile settings](https://learn.microsoft.com/windows/terminal/customize-settings/profile-appearance)
- [JSON fragment extensions](https://learn.microsoft.com/windows/terminal/json-fragment-extensions)
- [Windows Terminal Preview 1.16 release](https://devblogs.microsoft.com/commandline/windows-terminal-preview-1-16-release/): themes added in 1.16
