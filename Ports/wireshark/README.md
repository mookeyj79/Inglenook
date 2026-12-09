# Inglenook for Wireshark

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Wireshark 4.2.2 on Linux Mint 22.3

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a Wireshark configuration profile: `dist/day/` is **Inglenook Day** and `dist/night/` is **Inglenook Night**. A profile holds two files:

- `colorfilters`: the coloring rules for the packet list. They are Wireshark's own rules, in the same order and with the same filters, in Inglenook colors.
- `preferences`: the selected, marked, and ignored packet colors, the Follow Stream colors, the filter entry colors, and the colors of **View** > **Colorize Conversation**.

The rest of the window (menus, panes, the packet details tree) follows your system theme.

## Before you start

- Wireshark 4.0 or later. Check it in **Help** > **About Wireshark**.
- Wireshark 5.0 and later read only the coloring rules from this profile. See **Known limits**.
- Nothing to install.

## Install

1. Download or clone this repo.
2. Open Wireshark's personal configuration folder. **Help** > **About Wireshark** > **Folders** shows it as **Personal configuration**. It is usually:
   - Windows: `%APPDATA%\Wireshark` (press **Win+R**, type it, and press **Enter**).
   - Linux and macOS: `~/.config/wireshark`.
3. Make a folder named `profiles` in it, if there is none.
4. Copy the folder `Ports/wireshark/dist/day` into `profiles` and rename the copy to `Inglenook Day`.
5. Copy `Ports/wireshark/dist/night` into `profiles` the same way and rename it to `Inglenook Night`.
6. In Wireshark, click **Profile** at the right end of the status bar at the bottom of the window.
7. Pick **Inglenook Day** or **Inglenook Night**.

Files to use:

- Inglenook Day: `dist/day/` (`colorfilters`, `preferences`)
- Inglenook Night: `dist/night/` (`colorfilters`, `preferences`)

Use Inglenook Night with your system in dark mode, and Inglenook Day in light mode, so the rest of the window matches.

## Set the font

Inglenook uses [IBM Plex Mono](https://github.com/IBM/plex). If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. With an Inglenook profile active, open **Edit** > **Preferences** (on macOS, **Wireshark** > **Preferences**).
2. Select **Appearance** > **Font and Colors** and click **Main window font**.
3. Pick **IBM Plex Mono** and click **OK** twice.

Wireshark keeps the font in the profile, so set it once in each Inglenook profile.

## Check that it worked

The status bar says **Profile: Inglenook Day** or **Profile: Inglenook Night**. Packet rows have soft tints by protocol, and the selected packet is a warm amber bar. Open **View** > **Coloring Rules**: every rule has an Inglenook color.

## Switch between Day and Night

1. Click **Profile** in the status bar.
2. Pick the other Inglenook profile.

Wireshark can switch profiles on its own by a display filter (**Edit** > **Configuration Profiles**, **Auto switch**), but not by your system's light or dark mode.

## Uninstall

1. Click **Profile** in the status bar and pick **Default**.
2. Delete the `Inglenook Day` and `Inglenook Night` folders from the `profiles` folder.

## Troubleshooting

- **The profiles are not in the list**: the folders must be directly inside `profiles`, each holding `colorfilters` and `preferences`, not a `day` or `night` folder of its own. Check the path in **Help** > **About Wireshark** > **Folders**.
- **The rows are not colored**: turn on **View** > **Colorize Packet List**.
- **Wireshark has no rule for a protocol I use**: add it in **View** > **Coloring Rules**. Wireshark saves your change into the active profile only.

## Known limits

- **The window follows your system theme.** Wireshark has no theme for its menus, panes, packet details, or bytes view, so they take your system's colors, including the blue (or other) selection in the packet details and bytes view.
- **Uncolored rows** have your system's list background.
- **Filter entries** pick black or white text on their tinted background on their own.
- **The mouse-over tint** on packet rows is Wireshark's own.
- **Wireshark 5.0 and later** replaced the color preferences with themes. They still read this profile's coloring rules, and copy the rest of these colors into a theme of their own only from the **Default** profile.

## Sources

- [Wireshark User's Guide: Packet colorization](https://www.wireshark.org/docs/wsug_html_chunked/ChCustColorizationSection.html): coloring rules and the `colorfilters` file
- [Wireshark User's Guide: Configuration Profiles](https://www.wireshark.org/docs/wsug_html_chunked/ChCustConfigProfilesSection.html): profiles, switching from the status bar
- [Wireshark User's Guide: Configuration files and folders](https://www.wireshark.org/docs/wsug_html_chunked/ChAppFilesConfigurationSection.html): `colorfilters`, `preferences`, and where they live
- [Wireshark User's Guide: Preferences](https://www.wireshark.org/docs/wsug_html_chunked/ChCustPreferencesSection.html): **Appearance** > **Font and Colors**
- [Wireshark 4.2 default `colorfilters`](https://gitlab.com/wireshark/wireshark/-/blob/release-4.2/resources/share/wireshark/colorfilters): the rules and filters this port keeps
