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

The commands use Wireshark's usual folders. To check yours, open **Help** > **About Wireshark** > **Folders**: the profiles go in `profiles` inside **Personal configuration**, and the themes in **Personal Themes**. If a folder there differs, use it in the commands instead.

### Windows

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Wireshark's profiles folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\Wireshark\profiles"
   ```

3. Copy the Day and Night profiles into it. A profile that is already there is left alone, so your own changes to it stay:

   ```powershell
   if (-not (Test-Path "$env:APPDATA\Wireshark\profiles\Inglenook Day")) { Copy-Item -Recurse Ports/wireshark/dist/day "$env:APPDATA\Wireshark\profiles\Inglenook Day" }
   if (-not (Test-Path "$env:APPDATA\Wireshark\profiles\Inglenook Night")) { Copy-Item -Recurse Ports/wireshark/dist/night "$env:APPDATA\Wireshark\profiles\Inglenook Night" }
   ```

4. Create the folder for themes, and copy both themes into it:

   ```powershell
   New-Item -ItemType Directory -Force "$env:APPDATA\Wireshark\themes"
   Copy-Item Ports/wireshark/dist/day/inglenook-day.jsonc "$env:APPDATA\Wireshark\themes"
   Copy-Item Ports/wireshark/dist/night/inglenook-night.jsonc "$env:APPDATA\Wireshark\themes"
   ```

5. Start Wireshark, or restart it if it is running. Open **Edit** > **Preferences** and select **Appearance** > **Theme**.

6. Set **Theme** to **Inglenook Day** and **Appearance mode** to **Light**, or **Theme** to **Inglenook Night** and **Appearance mode** to **Dark**. Click **OK**.

7. Click **Profile** at the right end of the status bar at the bottom of the window, and pick the profile of the same name.

### macOS and Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create Wireshark's profiles folder, if it is not there yet:

   ```sh
   mkdir -p "$HOME/.config/wireshark/profiles"
   ```

3. Copy the Day and Night profiles into it. A profile that is already there is left alone, so your own changes to it stay:

   ```sh
   [ -d "$HOME/.config/wireshark/profiles/Inglenook Day" ] || cp -R Ports/wireshark/dist/day "$HOME/.config/wireshark/profiles/Inglenook Day"
   [ -d "$HOME/.config/wireshark/profiles/Inglenook Night" ] || cp -R Ports/wireshark/dist/night "$HOME/.config/wireshark/profiles/Inglenook Night"
   ```

4. Create the folder for themes, and copy both themes into it:

   ```sh
   mkdir -p "$HOME/.local/lib/wireshark/themes"
   cp Ports/wireshark/dist/day/inglenook-day.jsonc "$HOME/.local/lib/wireshark/themes"
   cp Ports/wireshark/dist/night/inglenook-night.jsonc "$HOME/.local/lib/wireshark/themes"
   ```

5. Start Wireshark, or restart it if it is running. Open **Edit** > **Preferences** (on macOS, **Wireshark** > **Preferences**) and select **Appearance** > **Theme**.

6. Set **Theme** to **Inglenook Day** and **Appearance mode** to **Light**, or **Theme** to **Inglenook Night** and **Appearance mode** to **Dark**. Click **OK**.

7. Click **Profile** at the right end of the status bar at the bottom of the window, and pick the profile of the same name.

### Good to know

- The theme belongs to Wireshark as a whole; the profile holds the coloring rules. Pick both, in the same variant.
- To replace an Inglenook profile with a newer version, remove it first with the command in step 4 of [Uninstall](#uninstall). That also removes your own changes to it, such as the font.

Files to use:

- Inglenook Day: `dist/day/` (`inglenook-day.jsonc`, `colorfilters`, `preferences`)
- Inglenook Night: `dist/night/` (`inglenook-night.jsonc`, `colorfilters`, `preferences`)

The theme belongs to Wireshark as a whole; the profile holds the coloring rules. Pick both, in the same variant.

### Wireshark 4

Wireshark 4 has no themes. The profile carries the colors there: its `preferences` file sets the selected, marked, and ignored packets, Follow Stream, the filter entry, and **View** > **Colorize Conversation**. The rest of the window follows your system theme.

1. Do steps 1 to 3 of **Install** for your system. Skip step 4: Wireshark 4 has no **Personal Themes** folder.
2. Click **Profile** at the right end of the status bar and pick **Inglenook Day** or **Inglenook Night**.
3. Use Inglenook Night with your system in dark mode, and Inglenook Day in light mode, so the rest of the window matches.

To set the font on Wireshark 4, open **Edit** > **Preferences** > **Appearance** > **Font and Colors**, click **Main window font**, pick **FiraCode Nerd Font Mono**, and click **OK** twice. To switch variants, pick the other profile. To uninstall, pick **Default** and remove the two profile folders with the command in step 4 of [Uninstall](#uninstall).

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
2. Set **Theme** and **Appearance mode** to the other variant, as in step 6 of **Install**, and click **OK**.
3. Click **Profile** in the status bar and pick the other Inglenook profile.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Windows

1. Open **Edit** > **Preferences** > **Appearance** > **Theme**, set **Theme** to **Wireshark Default** and **Appearance mode** to **System**, and click **OK**.

2. Click **Profile** in the status bar and pick **Default**.

3. Remove the themes:

   ```powershell
   Remove-Item "$env:APPDATA\Wireshark\themes\inglenook-day.jsonc", "$env:APPDATA\Wireshark\themes\inglenook-night.jsonc" -ErrorAction SilentlyContinue
   ```

4. Remove the profiles, with any changes you made to them:

   ```powershell
   Remove-Item "$env:APPDATA\Wireshark\profiles\Inglenook Day", "$env:APPDATA\Wireshark\profiles\Inglenook Night" -Recurse -Force -ErrorAction SilentlyContinue
   ```

### macOS and Linux

1. Open **Edit** > **Preferences** (on macOS, **Wireshark** > **Preferences**) > **Appearance** > **Theme**, set **Theme** to **Wireshark Default** and **Appearance mode** to **System**, and click **OK**.

2. Click **Profile** in the status bar and pick **Default**.

3. Remove the themes:

   ```sh
   rm -f "$HOME/.local/lib/wireshark/themes/inglenook-day.jsonc" "$HOME/.local/lib/wireshark/themes/inglenook-night.jsonc"
   ```

4. Remove the profiles, with any changes you made to them:

   ```sh
   rm -rf "$HOME/.config/wireshark/profiles/Inglenook Day" "$HOME/.config/wireshark/profiles/Inglenook Night"
   ```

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
