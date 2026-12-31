# Inglenook for BetterDiscord

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

Each variant is a BetterDiscord theme: one `.theme.css` file you drop into BetterDiscord's themes folder.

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

- The Discord desktop app, on Windows, macOS, or Linux, with [BetterDiscord](https://betterdiscord.app) installed. BetterDiscord does not run in the browser or on mobile.
- BetterDiscord is a client modification, which Discord's Terms of Service do not allow. Install it only if you accept that.

## Install

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create BetterDiscord's themes folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\BetterDiscord\themes"
   ```

3. Copy the Day theme into it:

   ```powershell
   Copy-Item Ports/betterdiscord/dist/day/inglenook-day.theme.css "$env:APPDATA\BetterDiscord\themes"
   ```

4. Copy the Night theme into it:

   ```powershell
   Copy-Item Ports/betterdiscord/dist/night/inglenook-night.theme.css "$env:APPDATA\BetterDiscord\themes"
   ```

5. In Discord, open **User Settings** (the gear next to your name at the bottom left).

6. Under **BetterDiscord**, click **Themes**.

7. Turn on the switches next to **Inglenook Day** and **Inglenook Night**. Each one colors only its own appearance, so both can stay on.

8. Under **App Settings**, click **Appearance** and pick **Light** for Inglenook Day, or **Dark** for Inglenook Night.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create BetterDiscord's themes folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/Library/Application Support/BetterDiscord/themes"
   ```

3. Copy the Day theme into it:

   ```sh
   cp Ports/betterdiscord/dist/day/inglenook-day.theme.css "$HOME/Library/Application Support/BetterDiscord/themes"
   ```

4. Copy the Night theme into it:

   ```sh
   cp Ports/betterdiscord/dist/night/inglenook-night.theme.css "$HOME/Library/Application Support/BetterDiscord/themes"
   ```

5. In Discord, open **User Settings** (the gear next to your name at the bottom left).

6. Under **BetterDiscord**, click **Themes**.

7. Turn on the switches next to **Inglenook Day** and **Inglenook Night**. Each one colors only its own appearance, so both can stay on.

8. Under **App Settings**, click **Appearance** and pick **Light** for Inglenook Day, or **Dark** for Inglenook Night.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create BetterDiscord's themes folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/.config/BetterDiscord/themes"
   ```

3. Copy the Day theme into it:

   ```sh
   cp Ports/betterdiscord/dist/day/inglenook-day.theme.css "$HOME/.config/BetterDiscord/themes"
   ```

4. Copy the Night theme into it:

   ```sh
   cp Ports/betterdiscord/dist/night/inglenook-night.theme.css "$HOME/.config/BetterDiscord/themes"
   ```

5. In Discord, open **User Settings** (the gear next to your name at the bottom left).

6. Under **BetterDiscord**, click **Themes**.

7. Turn on the switches next to **Inglenook Day** and **Inglenook Night**. Each one colors only its own appearance, so both can stay on.

8. Under **App Settings**, click **Appearance** and pick **Light** for Inglenook Day, or **Dark** for Inglenook Night.

### Good to know

To open the themes folder from Discord, click **Open Themes Folder** at the top of **BetterDiscord** > **Themes**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme.css`
- Inglenook Night: `dist/night/inglenook-night.theme.css`

## Check that it worked

The server list, channel list and chat take the theme's warm, quiet colors, links and the channel you are in are marked in amber, and code blocks use the theme's colors.

## Switch between Day and Night

Each theme only colors its own appearance: Inglenook Day colors **Light**, and Inglenook Night colors **Dark**.

1. Turn both themes on under **BetterDiscord** > **Themes**.
2. Switch between **Light** and **Dark** under **App Settings** > **Appearance**.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Turn both themes on under **BetterDiscord** > **Themes**.
2. Under **App Settings** > **Appearance**, pick **Sync with computer**.

## Uninstall

### Windows

1. Under **BetterDiscord** > **Themes**, turn off both Inglenook themes.

2. Remove the theme files:

   ```powershell
   Remove-Item "$env:APPDATA\BetterDiscord\themes\inglenook-day.theme.css", "$env:APPDATA\BetterDiscord\themes\inglenook-night.theme.css" -ErrorAction SilentlyContinue
   ```

### macOS

1. Under **BetterDiscord** > **Themes**, turn off both Inglenook themes.

2. Remove the theme files:

   ```sh
   rm -f "$HOME/Library/Application Support/BetterDiscord/themes/inglenook-day.theme.css" "$HOME/Library/Application Support/BetterDiscord/themes/inglenook-night.theme.css"
   ```

### Linux

1. Under **BetterDiscord** > **Themes**, turn off both Inglenook themes.

2. Remove the theme files:

   ```sh
   rm -f "$HOME/.config/BetterDiscord/themes/inglenook-day.theme.css" "$HOME/.config/BetterDiscord/themes/inglenook-night.theme.css"
   ```

## Troubleshooting

- **The theme is on but nothing changed**: check the appearance. Inglenook Day only colors **Light**, and Inglenook Night only colors **Dark**. The **Ash** and **Onyx** dark themes and the Nitro color themes are not covered.
- **The theme is not listed**: the file name must end in `.theme.css`. If you saved it from a browser, the browser may have added `.txt`; rename the file.
- **Some parts still look like Discord after an update**: Discord renames its colors from time to time. Get the latest version: run `git pull` in the `Inglenook` folder, then the two copy commands from [Install](#install) again.

## Known limits

- Only Discord's **Light** and **Dark** appearances are themed, not **Ash**, **Onyx**, or the Nitro color themes.
- Images, emoji, role colors, avatars, and server banners keep their own colors.
- Some screens, such as Nitro and Shop pages, keep Discord's own colors.
- A Discord update can rename the colors the theme sets, leaving parts of the window in Discord's own colors until the theme is updated.
- The font stays Discord's own.

## Sources

- [Theme Structure](https://docs.betterdiscord.app/themes/introduction/structure) (BetterDiscord Docs)
- [Quick Start: Theme Folder](https://docs.betterdiscord.app/themes/introduction/quick-start) (BetterDiscord Docs)
- [Installing Addons](https://docs.betterdiscord.app/users/guides/installing-addons) (BetterDiscord Docs)
- [Discord Terms of Service](https://discord.com/terms)
