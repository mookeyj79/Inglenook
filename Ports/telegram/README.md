# Inglenook for Telegram Desktop

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

Each variant is one theme file that Telegram Desktop opens as a whole: the colors and a patterned chat wallpaper. There is nothing to unzip or build.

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

- Telegram Desktop for Windows, Linux or macOS, from [desktop.telegram.org](https://desktop.telegram.org). The separate Telegram app from the Mac App Store ("Telegram for macOS") uses a different theme format and is not covered.
- You are signed in.

## Install

Telegram keeps one theme for day mode and one for night mode. Install Day first, then Night, so the Night Mode switch moves between them.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. In Telegram, open the main menu (the three lines at the top left). If **Night Mode** is on, turn it off.

3. Open **Settings** > **Chat Settings**.

4. Under **Chat wallpaper**, click **Choose from file**.

5. In the `Inglenook` folder you cloned, pick the Day theme. Telegram previews the theme and its chat wallpaper.

   ```text
   Ports/telegram/dist/day/inglenook-day.tdesktop-theme
   ```

6. Click **Keep changes**.

7. Open the main menu and turn on **Night Mode**.

8. Do steps 3 to 6 again, and pick the Night theme this time:

   ```text
   Ports/telegram/dist/night/inglenook-night.tdesktop-theme
   ```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.tdesktop-theme`
- Inglenook Night: `dist/night/inglenook-night.tdesktop-theme`

You can also send a theme file to Saved Messages and click it in the chat to apply it.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open **Settings** > **Chat Settings**.
2. Click **Font family** and pick **Ubuntu Sans**.

## Check that it worked

The chat list turns a soft neutral, the chat background shows a faint deep-red damask pattern, the open chat is marked in a warm amber, and links and the send button are the same amber.

## Switch between Day and Night

1. Open the main menu and click **Night Mode**.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Open **Settings** > **Chat Settings**.
2. Set **Auto-night mode** to **System**.

The **Night Mode** switch in the main menu is turned off while this is on.

## Uninstall

1. Open **Settings** > **Chat Settings**.
2. Under the themes at the top, pick one of Telegram's own themes, such as **Classic** or **Night**.
3. Turn **Night Mode** on or off and pick a built-in theme for that mode too.

## Troubleshooting

- **Choose from file does not list the file**: set the file dialog to **Theme files**, or pick **All files**.
- **Only one variant changes**: Telegram keeps a theme per mode. Turn on **Night Mode** and apply the Night file while it is on.
- **The chat background is not the damask pattern**: another wallpaper was picked after the theme. Apply the theme file again with **Choose from file**.

## Known limits

- If you pick a different chat wallpaper, Telegram tints date pills, service messages and the chat scroll bar slightly toward it.
- The fade behind dialogs and menus is solid, so the window behind them is hidden while they are open.
- Buttons and icons that Telegram draws as gradients, such as Premium, are one solid color.
- On macOS, the unread counter in the menu bar keeps Telegram's own colors.

## Sources

- [Telegram Desktop source: theme file reading and applying](https://github.com/telegramdesktop/tdesktop/blob/dev/Telegram/SourceFiles/window/themes/window_theme.cpp)
- [Telegram Desktop source: Choose from file in Chat Settings](https://github.com/telegramdesktop/tdesktop/blob/dev/Telegram/SourceFiles/settings/sections/settings_chat.cpp)
- [Telegram's list of theme colors (`colors.palette`)](https://github.com/desktop-app/lib_ui/blob/master/ui/colors.palette)
- [Telegram Desktop Theme Reference](https://github.com/telegramdesktop/tdesktop/wiki/Theme-Reference)
