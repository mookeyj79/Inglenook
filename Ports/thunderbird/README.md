# Inglenook for Thunderbird

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Thunderbird 162.0 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a Thunderbird theme add-on, a single `.xpi` file you install from the Add-ons Manager.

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

- Thunderbird 128 or later, on Windows, macOS, or Linux.
- Nothing to install first.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. In Thunderbird, open the menu (**≡**) and select **Add-ons and Themes**.

3. Click the gear icon at the top of the page and select **Install Add-on From File...**.

4. In the `Inglenook` folder you cloned, pick the file for the variant you want and click **Open**. For Day:

   ```text
   Ports/thunderbird/dist/day/inglenook-day.xpi
   ```

   For Night:

   ```text
   Ports/thunderbird/dist/night/inglenook-night.xpi
   ```

5. Click **Add** when Thunderbird asks whether to add the theme.

6. To have both variants ready to switch between, do steps 3 to 5 again with the other file. The one you add last is the one in use.

7. Click **Themes** on the left. The Inglenook theme is listed as enabled, and the window frame, toolbar, and folder and message lists take its colors.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.xpi`
- Inglenook Night: `dist/night/inglenook-night.xpi`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open the menu (**≡**) and select **Settings**.
2. Under **General**, go to **Fonts & Colors** and click **Advanced...**.
3. Set **Monospace** to **FiraCode Nerd Font Mono** and click **OK**. Plain-text messages are shown in it.

Thunderbird's menus and lists use your system font, which a theme cannot change.

## Check that it worked

The tab bar, toolbar, folder list and message list take the theme's warm, quiet colors, and the folder and message you are on are marked in amber.

## Switch between Day and Night

1. Open **Add-ons and Themes** and click **Themes**.
2. Click **Enable** next to the other variant.

Thunderbird keeps one theme at a time. Install both variants once, then switch here.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Add-ons and Themes** and click **Themes**.
2. Click **Enable** next to **System theme: auto**.
3. To remove the file too, click the **...** button next to the Inglenook theme and select **Remove**.

## Troubleshooting

- **"This add-on could not be installed because it appears to be corrupt"**: pick the `.xpi` file from the cloned `Inglenook` folder. If you downloaded it from the website instead, download it again with your browser's save option, not by copying its contents. It must keep the `.xpi` ending.
- **The message being read stays light or dark**: a theme colors Thunderbird's frame and lists, not the message itself. The message follows the light or dark mode of the theme.

## Known limits

- The open message, the compose window, the calendar and Settings keep Thunderbird's own light or dark colors.
- Tag colors and the colors of unread and starred marks are Thunderbird's own.
- The theme does not follow your OS light or dark setting.

## Sources

- [A Guide to Themes](https://developer.thunderbird.net/add-ons/web-extension-themes) (Thunderbird Developer Docs)
- [theme API: ThemeType](https://webextension-api.thunderbird.net/en/mv2/theme.html) (Thunderbird WebExtension API)
- [Installing an Add-on in Thunderbird](https://support.mozilla.org/en-US/kb/installing-addon-thunderbird) (Mozilla Support)
