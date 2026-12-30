# Inglenook for BetterDiscord

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

Each variant is a BetterDiscord theme: one `.theme.css` file you drop into BetterDiscord's themes folder.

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

- The Discord desktop app, on Windows, macOS, or Linux, with [BetterDiscord](https://betterdiscord.app) installed. BetterDiscord does not run in the browser or on mobile.
- BetterDiscord is a client modification, which Discord's Terms of Service do not allow. Install it only if you accept that.

## Install

1. Download the file for the variant you want:
   - Inglenook Day: `dist/day/inglenook-day.theme.css`
   - Inglenook Night: `dist/night/inglenook-night.theme.css`
2. In Discord, open **User Settings** (the gear next to your name at the bottom left).
3. Under **BetterDiscord**, click **Themes**.
4. Click **Open Themes Folder** at the top. The folder is:
   - Windows: `%appdata%\BetterDiscord\themes`
   - macOS: `~/Library/Application Support/BetterDiscord/themes`
   - Linux: `~/.config/BetterDiscord/themes`
5. Move the file you downloaded into that folder.
6. Back in **Themes**, turn on the switch next to **Inglenook Day** or **Inglenook Night**.
7. Under **App Settings**, click **Appearance** and pick **Light** for Inglenook Day, or **Dark** for Inglenook Night.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme.css`
- Inglenook Night: `dist/night/inglenook-night.theme.css`

## Set the font

Discord's own font settings cannot pick another typeface, and this theme leaves the font as it is.

## Check that it worked

The server list, channel list and chat take the theme's warm, quiet colors, links and the channel you are in are marked in amber, and code blocks use the theme's colors.

## Switch between Day and Night

Install both files once. Each one only colors its own appearance: Inglenook Day colors **Light**, and Inglenook Night colors **Dark**.

1. Turn both themes on under **BetterDiscord** > **Themes**.
2. Switch between **Light** and **Dark** under **App Settings** > **Appearance**.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Turn both themes on under **BetterDiscord** > **Themes**.
2. Under **App Settings** > **Appearance**, pick **Sync with computer**.

## Uninstall

1. Under **BetterDiscord** > **Themes**, turn off the Inglenook theme.
2. To remove the file too, click **Open Themes Folder** and delete `inglenook-day.theme.css` or `inglenook-night.theme.css`.

## Troubleshooting

- **The theme is on but nothing changed**: check the appearance. Inglenook Day only colors **Light**, and Inglenook Night only colors **Dark**. The **Ash** and **Onyx** dark themes and the Nitro color themes are not covered.
- **The theme is not listed**: the file name must end in `.theme.css`. Some browsers add `.txt` when saving; rename the file.
- **Some parts still look like Discord after an update**: Discord renames its colors from time to time. Download the file again for the latest version.

## Known limits

- Only Discord's **Light** and **Dark** appearances are themed, not **Ash**, **Onyx**, or the Nitro color themes.
- Images, emoji, role colors, avatars, and server banners keep their own colors.
- Some screens, such as Nitro and Shop pages, keep Discord's own colors.
- A Discord update can rename the colors the theme sets, leaving parts of the window in Discord's own colors until the theme is updated.

## Sources

- [Theme Structure](https://docs.betterdiscord.app/themes/introduction/structure) (BetterDiscord Docs)
- [Quick Start: Theme Folder](https://docs.betterdiscord.app/themes/introduction/quick-start) (BetterDiscord Docs)
- [Installing Addons](https://docs.betterdiscord.app/users/guides/installing-addons) (BetterDiscord Docs)
- [Discord Terms of Service](https://discord.com/terms)
