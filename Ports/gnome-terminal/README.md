# Inglenook for GNOME Terminal

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** GNOME Terminal 3.52.0 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

GNOME Terminal is the default terminal in Linux Mint Cinnamon, Ubuntu, Fedora Workstation, and other GNOME-based systems. It keeps its colors in **profiles**, which live in your settings database (dconf), not in a file. Each variant here is a small script that adds one profile: `Inglenook Day` or `Inglenook Night`. Your existing profiles are not touched.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- GNOME Terminal 3.8 or later. Any version from the last decade works. Check it in **Help** > **About**.
- `dconf` and `gsettings` on the command line. Every GNOME and Cinnamon desktop has them. If `dconf` is missing, install `dconf-cli` (Debian, Ubuntu, Mint) or `dconf` (Fedora).

## Install

Run these in GNOME Terminal.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Add both profiles, and make one the default for new windows. To start with Day:

   ```sh
   bash Ports/gnome-terminal/dist/night/install.sh
   bash Ports/gnome-terminal/dist/day/install.sh --default
   ```

   To start with Night:

   ```sh
   bash Ports/gnome-terminal/dist/day/install.sh
   bash Ports/gnome-terminal/dist/night/install.sh --default
   ```

   Each script prints a line such as `Inglenook Night is installed and is now the default profile.`
3. Close the window and open a new one. It opens with the default profile.

The scripts take these options:

| Script | Option | What it does |
|---|---|---|
| `install.sh` | none | Adds or updates the variant's own profile, `Inglenook Day` or `Inglenook Night` |
| `install.sh` | `--default` | Also makes that profile the default for new windows |
| `install.sh` | `--shared` | Puts the variant's colors in one shared profile named `Inglenook` instead. It holds one variant at a time: Day's script turns it to Day, Night's to Night, in every open tab that uses it. Its name, font and size are set only the first time, so your changes stay |
| `install.sh` | `--shared --default` | Does that, and makes the shared profile the default |
| `uninstall.sh` | none | Removes the variant's own profile |
| `uninstall.sh` | `--shared` | Removes the shared profile. Either variant's script does it |

`--shared` is for [switching automatically](#switch-automatically).

To install only one variant, run only its script. Running a script again updates the profile; it never adds a second copy.

Files to use:

- Inglenook Day: [`dist/day/install.sh`](dist/day/install.sh), [`dist/day/uninstall.sh`](dist/day/uninstall.sh)
- Inglenook Night: [`dist/night/install.sh`](dist/night/install.sh), [`dist/night/uninstall.sh`](dist/night/uninstall.sh)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

The install script already sets **FiraCode Nerd Font Mono** at size 12 in both profiles. To change the size, or if the font was not installed when you ran the script:

1. Open **Edit** > **Preferences**. On builds without a menu bar, click the menu button in the top-right corner and pick **Preferences**.
2. In the sidebar, under **Profiles**, select **Inglenook Day** or **Inglenook Night**.
3. Open the **Text** tab.
4. Tick **Custom font** and click the button next to it.
5. Search for `FiraCode Nerd Font Mono`, pick it, set the size, and click **Select**.

## Check that it worked

The background is a soft off-white with a faint green lean in Day, and a warm dark walnut brown in Night. Run `ls --color` in a folder with some files: folders show in a muted blue, and the cursor is a solid amber block.

## Switch between Day and Night

To change the profile of the window you are in:

1. Open **Terminal** > **Change Profile**.
2. Pick **Inglenook Day** or **Inglenook Night**.

To change the default for new windows:

1. Open **Edit** > **Preferences**.
2. In the sidebar, select **Inglenook Day** or **Inglenook Night**.
3. Click the arrow next to the profile name and pick **Set as default**.

Or change the default from a terminal, in the `Inglenook` folder. For Day:

```sh
bash Ports/gnome-terminal/dist/day/install.sh --default
```

For Night:

```sh
bash Ports/gnome-terminal/dist/night/install.sh --default
```

The window frame and tab bar follow your desktop theme. To match them to the variant, open **Edit** > **Preferences** > **General** and set **Theme variant** to **Light** for Day or **Dark** for Night.

## Switch automatically

### Linux

**Switches with a command.** The Cinnamon applet runs it for you. It changes the colors of one shared profile, named `Inglenook`, so every open tab that uses that profile changes at once.

1. In the `Inglenook` folder, copy the two scripts to a place that stays put:

   ```sh
   mkdir -p ~/.local/share/inglenook/gnome-terminal
   cp Ports/gnome-terminal/dist/day/day.sh Ports/gnome-terminal/dist/night/night.sh ~/.local/share/inglenook/gnome-terminal/
   ```

2. Add the shared profile and make it the default. To start with Day:

   ```sh
   bash ~/.local/share/inglenook/gnome-terminal/day.sh --default
   ```

   To start with Night:

   ```sh
   bash ~/.local/share/inglenook/gnome-terminal/night.sh --default
   ```

3. Close the window and open a new one, so it uses the shared profile. Tabs on another profile, `Inglenook Day` and `Inglenook Night` included, do not switch.
4. Set up the applet once, for all your apps: see [Switch your apps too](../cinnamon/README.md#switch-your-apps-too) in the Cinnamon guide. If you have done that for another app, there is nothing more to do.
5. If you changed **Theme variant** in **Preferences** > **General**, set it back to **Default**, so the window frame follows your desktop theme.

Switching changes only the colors. A font or size you set in the shared profile stays.

If you gave the applet a **GNOME Terminal** command of its own before, copy the scripts again as in step 1, and remove that command from both tabs.

On another desktop, a tool that can run a command at each switch can run `bash ~/.local/share/inglenook/gnome-terminal/day.sh` and `night.sh`. That is not tested.

After you download a newer version of this repo, copy the scripts again.

## Make it see-through (optional)

The theme is solid. On Ubuntu and Linux Mint, GNOME Terminal has its own transparency setting:

1. Open **Edit** > **Preferences** and select the Inglenook profile.
2. On the **Colors** tab, tick **Use transparent background** and move the slider.

Upstream GNOME and Debian builds do not have this setting.

## Uninstall

1. Open GNOME Terminal in the `Inglenook` folder you cloned.
2. Run the uninstall script for each variant you installed:

   ```sh
   bash Ports/gnome-terminal/dist/night/uninstall.sh
   bash Ports/gnome-terminal/dist/day/uninstall.sh
   ```

   If the profile was the default, the script makes your first other profile the default before removing it. Each script prints a line such as `Inglenook Night is removed.`
3. Close the window and open a new one.

If you set up automatic switching, remove the copied scripts first, or the next switch adds the profile again. Then remove the shared profile:

```sh
rm -rf ~/.local/share/inglenook/gnome-terminal
bash Ports/gnome-terminal/dist/night/uninstall.sh --shared
```

You can also remove a profile by hand: **Edit** > **Preferences**, select it, click the arrow next to its name, and pick **Delete...**.

## Troubleshooting

- **`dconf: command not found`**: install the `dconf-cli` package (Debian, Ubuntu, Mint) or `dconf` (Fedora), then run the script again.
- **`No such schema "org.gnome.Terminal.ProfilesList"`**: GNOME Terminal is not installed, or you are running the script over SSH or in a different user session. Run it inside GNOME Terminal on the desktop.
- **The colors look right but the text is still the old font**: FiraCode Nerd Font is not installed. Install it, then reopen the window. See [Set the font](#set-the-font).
- **The uninstall script says it is your only profile**: GNOME Terminal needs at least one profile. Create another one in **Edit** > **Preferences** (the **+** next to **Profiles**), then run the script again.

## Known limits

- **The window frame and tab bar** follow your desktop theme, not the profile. Use **Theme variant** in **Preferences** > **General** to pick its light or dark version.
- **No light and dark switching of its own.** A profile has one set of colors. A desktop tool can switch them for you: see [Switch automatically](#switch-automatically).
- **Bold text keeps its color.** **Show bold text in bright colors** is off, so bold text is bold, not brighter.

## Sources

- [GNOME Terminal help: Manage profiles](https://help.gnome.org/users/gnome-terminal/stable/pref-profiles.html)
- [GNOME Terminal help: Change font and style](https://help.gnome.org/users/gnome-terminal/stable/app-fonts.html)
- [GNOME Terminal help: Color schemes](https://help.gnome.org/users/gnome-terminal/stable/app-colors.html)
- [GNOME Terminal settings schema](https://gitlab.gnome.org/GNOME/gnome-terminal/-/blob/master/src/org.gnome.Terminal.gschema.xml)
