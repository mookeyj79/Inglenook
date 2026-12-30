# Inglenook for Wireshark

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Wireshark 5.0.0 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant has two parts: `dist/day/` is **Inglenook Day** and `dist/night/` is **Inglenook Night**.

- A theme, `inglenook-day.jsonc` or `inglenook-night.jsonc`: the colors of the window, the lists, the packet details, the selected, marked, and ignored packets, Follow Stream, the filter entry, expert information, and graphs.
- A configuration profile, the folder itself: `colorfilters` holds the coloring rules for the packet list, Wireshark's own rules, in the same order and with the same filters, in Inglenook colors. `preferences` holds the colors of **View** > **Colorize Conversation**.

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

- Wireshark 5.0 or later. Check it in **Help** > **About Wireshark**. For Wireshark 4, see [Wireshark 4](#wireshark-4).
- Nothing to install.

## Install

1. Download or clone this repo.
2. In Wireshark, open **Help** > **About Wireshark** > **Folders**. Keep it open: steps 3 and 7 use two of its folders.
3. Open the folder shown as **Personal configuration**. It is usually:
   - Windows: `%APPDATA%\Wireshark` (press **Win+R**, type it, and press **Enter**).
   - Linux and macOS: `~/.config/wireshark`.
4. Make a folder named `profiles` in it, if there is none.
5. Copy the folder `Ports/wireshark/dist/day` into `profiles` and rename the copy to `Inglenook Day`.
6. Copy `Ports/wireshark/dist/night` into `profiles` the same way and rename it to `Inglenook Night`.
7. Open the folder shown as **Personal Themes**, making it if it does not exist yet. It is usually:
   - Windows: `%APPDATA%\Wireshark\themes`.
   - Linux and macOS: `~/.local/lib/wireshark/themes`.
8. Copy `Ports/wireshark/dist/day/inglenook-day.jsonc` and `Ports/wireshark/dist/night/inglenook-night.jsonc` into it.
9. Close the About window. Open **Edit** > **Preferences** (on macOS, **Wireshark** > **Preferences**) and select **Appearance** > **Theme**.
10. Set **Theme** to **Inglenook Day** and **Appearance mode** to **Light**, or **Theme** to **Inglenook Night** and **Appearance mode** to **Dark**. Click **OK**.
11. Click **Profile** at the right end of the status bar at the bottom of the window, and pick the profile of the same name.

Files to use:

- Inglenook Day: `dist/day/` (`inglenook-day.jsonc`, `colorfilters`, `preferences`)
- Inglenook Night: `dist/night/` (`inglenook-night.jsonc`, `colorfilters`, `preferences`)

The theme belongs to Wireshark as a whole; the profile holds the coloring rules. Pick both, in the same variant.

### Wireshark 4

Wireshark 4 has no themes. The profile carries the colors there: its `preferences` file sets the selected, marked, and ignored packets, Follow Stream, the filter entry, and **View** > **Colorize Conversation**. The rest of the window follows your system theme.

1. Do steps 1 to 6 of **Install**. On Wireshark 4, **Help** > **About Wireshark** > **Folders** has no **Personal Themes** folder; skip the theme files.
2. Click **Profile** at the right end of the status bar and pick **Inglenook Day** or **Inglenook Night**.
3. Use Inglenook Night with your system in dark mode, and Inglenook Day in light mode, so the rest of the window matches.

To set the font on Wireshark 4, open **Edit** > **Preferences** > **Appearance** > **Font and Colors**, click **Main window font**, pick **FiraCode Nerd Font Mono**, and click **OK** twice. To switch variants, pick the other profile. To uninstall, pick **Default** and delete the two profile folders.

On Wireshark 4 the menus, panes, packet details, and bytes view follow your system theme, including the blue (or other) selection in the packet details and bytes view.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. With an Inglenook profile active, open **Edit** > **Preferences** (on macOS, **Wireshark** > **Preferences**).
2. Select **Appearance** > **Fonts**.
3. Pick **FiraCode Nerd Font Mono** in the list of families and click **OK**.

Wireshark keeps the font in the profile, so set it once in each Inglenook profile.

## Check that it worked

The status bar says **Profile: Inglenook Day** or **Profile: Inglenook Night**. The window, the packet details, and the bytes have Inglenook's background. Packet rows have soft tints by protocol, and the selected packet is a warm amber bar. Open **View** > **Coloring Rules**: every rule has an Inglenook color.

## Switch between Day and Night

1. Open **Edit** > **Preferences** > **Appearance** > **Theme**.
2. Set **Theme** and **Appearance mode** to the other variant, as in step 10 of **Install**, and click **OK**.
3. Click **Profile** in the status bar and pick the other Inglenook profile.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Edit** > **Preferences** > **Appearance** > **Theme**, set **Theme** to **Wireshark Default** and **Appearance mode** to **System**, and click **OK**.
2. Click **Profile** in the status bar and pick **Default**.
3. Delete `inglenook-day.jsonc` and `inglenook-night.jsonc` from the **Personal Themes** folder.
4. Delete the `Inglenook Day` and `Inglenook Night` folders from the `profiles` folder.

## Troubleshooting

- **The theme is not in the list**: the `.jsonc` files must be directly in the **Personal Themes** folder shown in **Help** > **About Wireshark** > **Folders**, not in a folder of their own. You can also add them with **View** > **Internals** > **Theme Designer**, **Import**.
- **The profiles are not in the list**: the folders must be directly inside `profiles`, each holding `colorfilters` and `preferences`, not a `day` or `night` folder of its own.
- **The rows are not colored**: turn on **View** > **Colorize Packet List**.
- **Wireshark has no rule for a protocol I use**: add it in **View** > **Coloring Rules**. Wireshark saves your change into the active profile only.

## Known limits

- **Some colors are Wireshark's own.** It works out the mouse-over tints, the Welcome Page header, link colors, and the text on the filter entry from the theme's colors, and picks black or white for some text on its own.
- **The title bar** keeps your system's colors on Linux and Windows 10.
- **Theme and profile are separate.** Switching the profile does not switch the theme, so switch both.
- **Uncolored rows** have the theme's list background. Every Wireshark rule is colored, so few rows are.

## Sources

- [Wireshark User's Guide: Themes](https://www.wireshark.org/docs/wsug_html_chunked/ChCustThemesSection.html): the theme file, the **Personal Themes** folder, and the **Theme** preferences
- [Wireshark theme file reference](https://gitlab.com/wireshark/wireshark/-/blob/v5.0.0/resources/themes/README.md): every color a theme can set
- [Wireshark User's Guide: Packet colorization](https://www.wireshark.org/docs/wsug_html_chunked/ChCustColorizationSection.html): coloring rules and the `colorfilters` file
- [Wireshark User's Guide: Configuration Profiles](https://www.wireshark.org/docs/wsug_html_chunked/ChCustConfigProfilesSection.html): profiles, switching from the status bar
- [Wireshark User's Guide: Configuration files and folders](https://www.wireshark.org/docs/wsug_html_chunked/ChAppFilesConfigurationSection.html): `colorfilters`, `preferences`, and where they live
- [Wireshark 4.2 default `colorfilters`](https://gitlab.com/wireshark/wireshark/-/blob/release-4.2/resources/share/wireshark/colorfilters): the rules and filters this port keeps
