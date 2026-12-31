# Inglenook for Insomnia

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Insomnia 13.4.0 on Linux Mint 22.3\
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

- Insomnia 13 or later. No account is needed: the theme works in the local Scratch Pad too.
- Nothing else to install.

## Install

Each variant is an Insomnia theme plugin: a folder with two files, `package.json` and `theme.js`.

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make a folder for the Day plugin in Insomnia's plugins folder, and copy its two files into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-day"
   Copy-Item Ports/insomnia/dist/day/package.json, Ports/insomnia/dist/day/theme.js "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-day"
   ```

3. Do the same for the Night plugin:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-night"
   Copy-Item Ports/insomnia/dist/night/package.json, Ports/insomnia/dist/night/theme.js "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-night"
   ```

4. Open Insomnia and go to **Preferences** (bottom left, or **Application** > **Preferences**), then the **Plugins** tab.

5. Click **Reload** beside the plugin list. Both appear in the list as Inglenook Day and Inglenook Night.

6. Open the **Themes** tab and click **Inglenook Day** or **Inglenook Night**.

### macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make a folder for the Day plugin in Insomnia's plugins folder, and copy its two files into it:

   ```sh
   mkdir -p "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-day"
   cp Ports/insomnia/dist/day/package.json Ports/insomnia/dist/day/theme.js "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-day"
   ```

3. Do the same for the Night plugin:

   ```sh
   mkdir -p "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-night"
   cp Ports/insomnia/dist/night/package.json Ports/insomnia/dist/night/theme.js "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-night"
   ```

4. Open Insomnia and go to **Preferences** (bottom left, or **Application** > **Preferences**), then the **Plugins** tab.

5. Click **Reload** beside the plugin list. Both appear in the list as Inglenook Day and Inglenook Night.

6. Open the **Themes** tab and click **Inglenook Day** or **Inglenook Night**.

### Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make a folder for the Day plugin in Insomnia's plugins folder, and copy its two files into it:

   ```sh
   mkdir -p "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-day"
   cp Ports/insomnia/dist/day/package.json Ports/insomnia/dist/day/theme.js "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-day"
   ```

3. Do the same for the Night plugin:

   ```sh
   mkdir -p "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-night"
   cp Ports/insomnia/dist/night/package.json Ports/insomnia/dist/night/theme.js "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-night"
   ```

4. Open Insomnia and go to **Preferences** (bottom left, or **Application** > **Preferences**), then the **Plugins** tab.

5. Click **Reload** beside the plugin list. Both appear in the list as Inglenook Day and Inglenook Night.

6. Open the **Themes** tab and click **Inglenook Day** or **Inglenook Night**.

### Good to know

To open the plugins folder from Insomnia, click **Reveal Plugins Folder** in **Preferences** > **Plugins**.

Files to use:

- Inglenook Day: `dist/day/package.json` and `dist/day/theme.js`
- Inglenook Night: `dist/night/package.json` and `dist/night/theme.js`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Go to **Preferences** > **General**, and scroll to **Font**.
2. Set **Text editor font** to **FiraCode Nerd Font Mono**.

## Check that it worked

The sidebar sits a shade deeper than the request and response panes, the **Send** button is a warm amber, and JSON in a request body shows keys, strings and numbers in different calm colors.

## Switch between Day and Night

1. Go to **Preferences** > **Themes** and click the other variant.

## Switch automatically

### Windows, macOS and Linux

**Follows the system by itself.**

1. Go to **Preferences** > **Themes** and check **Use OS color scheme**.
2. Hover over **Inglenook Day** and click the sun.
3. Hover over **Inglenook Night** and click the moon.

## Uninstall

### Windows

1. Go to **Preferences** > **Themes** and pick any other theme.

2. Remove the two plugin folders:

   ```powershell
   Remove-Item "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-day", "$env:APPDATA\Insomnia\plugins\insomnia-plugin-inglenook-night" -Recurse -Force -ErrorAction SilentlyContinue
   ```

3. Go to **Preferences** > **Plugins** and click **Reload** beside the plugin list.

### macOS

1. Go to **Preferences** > **Themes** and pick any other theme.

2. Remove the two plugin folders:

   ```sh
   rm -rf "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-day" "$HOME/Library/Application Support/Insomnia/plugins/insomnia-plugin-inglenook-night"
   ```

3. Go to **Preferences** > **Plugins** and click **Reload** beside the plugin list.

### Linux

1. Go to **Preferences** > **Themes** and pick any other theme.

2. Remove the two plugin folders:

   ```sh
   rm -rf "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-day" "$HOME/.config/Insomnia/plugins/insomnia-plugin-inglenook-night"
   ```

3. Go to **Preferences** > **Plugins** and click **Reload** beside the plugin list.

## Troubleshooting

- **Inglenook is not in the Themes tab**: check that each folder holds `package.json` and `theme.js` directly, not inside another folder, then click **Reload** in **Preferences** > **Plugins**.
- **Some colors stay the old ones after switching**: restart Insomnia.

## Known limits

- The Insomnia logo, the first-run Welcome page's animated lines, and a few icons keep Insomnia's own colors.
- Braces, commas and colons in JSON show in the main text color, not a softer one.
- The dark layer behind dialogs is Insomnia's own and is see-through.
- The method tags in the sidebar (GET, POST and the rest) are soft tints, so they read more quietly than in Insomnia's own themes.

## Sources

- [Insomnia plugin reference: themes](https://developer.konghq.com/insomnia/plugins/plugin-reference/)
- [Create and publish an Insomnia plugin: the plugins folder](https://developer.konghq.com/how-to/create-an-insomnia-plugin/)
- [Insomnia plugins: installing and managing plugins](https://developer.konghq.com/insomnia/plugins/)
- [Insomnia storage options: the local Scratch Pad](https://developer.konghq.com/insomnia/storage/)
