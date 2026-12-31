# Inglenook for Heroic Games Launcher

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Heroic Games Launcher 2.22.4 on Linux Mint 22.3\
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

- Heroic Games Launcher 2.22 or later, on Windows, macOS, or Linux.
- You do not need to log in to a store to use the theme.

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create a folder for Heroic themes:

   ```powershell
   New-Item -ItemType Directory -Force "$env:USERPROFILE\Documents\Heroic Themes"
   ```

3. Copy both themes into it. Keep the file names as they are: Heroic reads the theme's name from the file name.

   ```powershell
   Copy-Item Ports/heroic/dist/day/inglenook-day.css "$env:USERPROFILE\Documents\Heroic Themes"
   Copy-Item Ports/heroic/dist/night/inglenook-night.css "$env:USERPROFILE\Documents\Heroic Themes"
   ```

4. Print the full path of that folder, and copy it:

   ```powershell
   echo "$env:USERPROFILE\Documents\Heroic Themes"
   ```

5. Open Heroic and click **Settings** in the sidebar, then **General**.

6. Paste the path into **Custom Themes Path** and press **Tab**. You can also click the folder icon and pick the folder.

7. Open **Select Theme** and pick **inglenook-day.css** or **inglenook-night.css**.

### macOS and Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create a folder for Heroic themes:

   ```sh
   mkdir -p "$HOME/.config/inglenook/heroic"
   ```

3. Copy both themes into it. Keep the file names as they are: Heroic reads the theme's name from the file name.

   ```sh
   cp Ports/heroic/dist/day/inglenook-day.css "$HOME/.config/inglenook/heroic"
   cp Ports/heroic/dist/night/inglenook-night.css "$HOME/.config/inglenook/heroic"
   ```

4. Print the full path of that folder, and copy it:

   ```sh
   echo "$HOME/.config/inglenook/heroic"
   ```

5. Open Heroic and click **Settings** in the sidebar, then **General**.

6. Paste the path into **Custom Themes Path** and press **Tab**. You can also click the folder icon and pick the folder.

7. Open **Select Theme** and pick **inglenook-day.css** or **inglenook-night.css**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.css`
- Inglenook Night: `dist/night/inglenook-night.css`

The same two settings are also on the **Accessibility** page in the sidebar.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Click **Accessibility** in the sidebar.
2. Set **Content font family** to **Ubuntu Sans**.
3. Set **Actions font family** to **Ubuntu Sans**.

## Check that it worked

The background turns soft green-gray in Day or warm brown in Night, and the page you are on is marked in amber in the sidebar.

## Switch between Day and Night

1. Click **Settings**, then **General** (or **Accessibility**).
2. Open **Select Theme** and pick the other Inglenook file.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Windows

1. Open **Select Theme** and pick one of Heroic's own themes, such as **Midnight Mirage**.

2. Clear **Custom Themes Path**, unless you keep other themes in that folder.

3. Remove the theme files:

   ```powershell
   Remove-Item "$env:USERPROFILE\Documents\Heroic Themes\inglenook-day.css", "$env:USERPROFILE\Documents\Heroic Themes\inglenook-night.css" -ErrorAction SilentlyContinue
   ```

### macOS and Linux

1. Open **Select Theme** and pick one of Heroic's own themes, such as **Midnight Mirage**.

2. Clear **Custom Themes Path**, unless you keep other themes in that folder.

3. Remove the theme files:

   ```sh
   rm -f "$HOME/.config/inglenook/heroic/inglenook-day.css" "$HOME/.config/inglenook/heroic/inglenook-night.css"
   ```

## Troubleshooting

- **The theme is not in Select Theme**: check that **Custom Themes Path** points at the folder that holds the `.css` files, not at a folder above it.
- **A change to a file does not show**: pick another theme, then pick the Inglenook one again. Heroic reads the file only when you select it.

## Known limits

- Game cover art keeps its own colors. Game titles on library cards sit on a solid band instead of the usual fade.
- Store pages (Epic, GOG, Amazon) are websites shown inside Heroic and keep their own look.
- Dialog backdrops keep Heroic's own dimming.

## Sources

- [Custom Themes](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/wiki/Custom-Themes), Heroic wiki
- [Heroic's built-in themes](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/blob/v2.22.4/src/frontend/themes.scss), the CSS variables a theme sets
- The list of themed variables started from [Catppuccin for Heroic](https://github.com/catppuccin/heroic), [MIT License](https://github.com/catppuccin/heroic/blob/main/LICENSE), Copyright (c) 2021 Catppuccin. Its license notice is at the top of each CSS file.
