# Inglenook for Dopamine

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Dopamine 3.0.12 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Dopamine is a music player for Windows, macOS, and Linux. It reads its themes from `.theme` files in a folder of its own. Each variant here is one theme file: **Inglenook Day** and **Inglenook Night**.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- Dopamine 3. Check it in the menu (three lines, top left) > **Information**.
- Nothing else.

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the themes folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\Dopamine\Themes"
   ```

3. Copy the Day and Night themes into it:

   ```powershell
   Copy-Item Ports/dopamine/dist/day/inglenook-day.theme "$env:APPDATA\Dopamine\Themes"
   Copy-Item Ports/dopamine/dist/night/inglenook-night.theme "$env:APPDATA\Dopamine\Themes"
   ```

4. Open Dopamine. Click the menu button (three lines) at the top left and choose **Settings**.
5. Open the **Appearance** tab and click **Refresh themes**. Two new swatches appear under **Theme**. Hover one to see its name.
6. Click the **Inglenook Night** swatch and turn **Use light theme** off. For Day, click **Inglenook Day** and turn **Use light theme** on.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the themes folder, if it is not there yet:

   ```sh
   mkdir -p ~/"Library/Application Support/Dopamine/Themes"
   ```

3. Copy the Day and Night themes into it:

   ```sh
   cp Ports/dopamine/dist/day/inglenook-day.theme ~/"Library/Application Support/Dopamine/Themes"/
   cp Ports/dopamine/dist/night/inglenook-night.theme ~/"Library/Application Support/Dopamine/Themes"/
   ```

4. Open Dopamine. Click the menu button (three lines) at the top left and choose **Settings**.
5. Open the **Appearance** tab and click **Refresh themes**. Two new swatches appear under **Theme**. Hover one to see its name.
6. Click the **Inglenook Night** swatch and turn **Use light theme** off. For Day, click **Inglenook Day** and turn **Use light theme** on.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the themes folder, if it is not there yet:

   ```sh
   mkdir -p ~/.config/Dopamine/Themes
   ```

3. Copy the Day and Night themes into it:

   ```sh
   cp Ports/dopamine/dist/day/inglenook-day.theme ~/.config/Dopamine/Themes/
   cp Ports/dopamine/dist/night/inglenook-night.theme ~/.config/Dopamine/Themes/
   ```

4. Open Dopamine. Click the menu button (three lines) at the top left and choose **Settings**.
5. Open the **Appearance** tab and click **Refresh themes**. Two new swatches appear under **Theme**. Hover one to see its name.
6. Click the **Inglenook Night** swatch and turn **Use light theme** off. For Day, click **Inglenook Day** and turn **Use light theme** on.

**Add more themes** on the **Appearance** tab opens the themes folder, if you want to check where it is.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme`
- Inglenook Night: `dist/night/inglenook-night.theme`

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. The top bar and the playback bar are a shade deeper than the track list. The playing song, the progress bar, and the buttons you can press are amber.

## Switch between Day and Night

1. Open **Settings** > **Appearance**.
2. Click the other Inglenook swatch.
3. Turn **Use light theme** on for Day, off for Night.

Each variant is its own theme, so **Use light theme** alone does not switch between them. Leave **Follow the system theme** off.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Settings** > **Appearance** and click another theme's swatch, such as **Dopamine**.
2. Delete the two theme files. On Windows, in PowerShell:

   ```powershell
   Remove-Item "$env:APPDATA\Dopamine\Themes\inglenook-day.theme", "$env:APPDATA\Dopamine\Themes\inglenook-night.theme" -ErrorAction Ignore
   ```

   On macOS:

   ```sh
   rm -f ~/"Library/Application Support/Dopamine/Themes"/inglenook-day.theme ~/"Library/Application Support/Dopamine/Themes"/inglenook-night.theme
   ```

   On Linux:

   ```sh
   rm -f ~/.config/Dopamine/Themes/inglenook-day.theme ~/.config/Dopamine/Themes/inglenook-night.theme
   ```

3. Click **Refresh themes**.

## Troubleshooting

- **The swatches do not appear**: check that the files end in `.theme` and sit directly in the `Themes` folder, then click **Refresh themes** or restart Dopamine.
- **The accent is not amber**: turn off **Follow the system color** and **Follow the album cover color** in **Settings** > **Appearance**. Both replace the theme's accent.
- **Menus or text boxes look too light or too dark**: **Use light theme** is set the wrong way for the variant. Turn it on for Day, off for Night.

## Known limits

- **Buttons glow when you hover them.** Dopamine adds a soft amber shadow around buttons and covers on hover.
- **Some list rows, menus, and the scroll area use see-through shades** of the text color that Dopamine draws itself.
- **Checkboxes and other small controls** use lighter and darker shades of the amber that Dopamine works out on its own.
- **Album covers you have no art for** show Dopamine's placeholder in amber.
- **Rich lyrics**, if you turn them on, show the words still to come in a color that is hard to read.
- **There are no colors for errors or warnings.** Dopamine has no setting for them.
- **The font** stays Dopamine's own.

## Sources

- [Dopamine's theme model](https://github.com/digimezzo/dopamine/blob/v3.0.12/src/app/services/appearance/theme/theme-neutral-colors.ts): every key a theme file sets
- [How Dopamine loads theme files](https://github.com/digimezzo/dopamine/blob/v3.0.12/src/app/services/appearance/appearance.service.ts): the themes folder, `.theme` files as JSON, and the light and dark sets
- [The themes folder](https://github.com/digimezzo/dopamine/blob/v3.0.12/src/app/common/application/application-paths.ts): `Themes` inside Dopamine's data folder
- [Dopamine's built-in themes](https://github.com/digimezzo/dopamine/tree/v3.0.12/src/app/services/appearance/themes): the format of a full theme
