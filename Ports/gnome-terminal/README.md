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

1. Download or clone this repo.
2. Open GNOME Terminal and `cd` into the repo folder.
3. Add both profiles and make Inglenook Night the default:

   ```sh
   bash Ports/gnome-terminal/dist/day/install.sh
   bash Ports/gnome-terminal/dist/night/install.sh --default
   ```

   Each script prints a line such as `Inglenook Night is installed and is now the default profile.` Use `--default` on the variant you want new windows to open with.
4. Close the window and open a new one. It opens with the default profile.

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

Or from the command line, run the variant's script again with `--default`.

The window frame and tab bar follow your desktop theme. To match them to the variant, open **Edit** > **Preferences** > **General** and set **Theme variant** to **Light** for Day or **Dark** for Night.

## Switch automatically

### Linux

**Switches with a command.** A desktop tool that runs a command when it switches between light and dark can switch GNOME Terminal too. The command changes the colors of one shared profile, named `Inglenook`, so every open tab that uses it changes at once.

1. In the repo folder, copy both scripts to a place that stays put:

   ```sh
   mkdir -p ~/.local/share/inglenook/gnome-terminal
   cp Ports/gnome-terminal/dist/day/install.sh ~/.local/share/inglenook/gnome-terminal/day.sh
   cp Ports/gnome-terminal/dist/night/install.sh ~/.local/share/inglenook/gnome-terminal/night.sh
   ```

2. Add the shared profile and make it the default. Use `day.sh` instead to start with Day:

   ```sh
   bash ~/.local/share/inglenook/gnome-terminal/night.sh --shared --default
   ```

3. Close the window and open a new one, so it uses the shared profile. Tabs on another profile, `Inglenook Day` and `Inglenook Night` included, do not switch.
4. Give your desktop's switcher one command for each mode:

   | Mode | Command |
   |---|---|
   | Light | `bash ~/.local/share/inglenook/gnome-terminal/day.sh --shared` |
   | Dark | `bash ~/.local/share/inglenook/gnome-terminal/night.sh --shared` |

   On Cinnamon, the **Automatic dark/light themes** applet can run them. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up and shows a finished tab. Then:

   1. Right-click the applet, choose **Configure**, and open the **Light mode** tab.
   2. Turn on **Launch custom commands**.
   3. Under **Custom commands**, click **+**. Type a name, such as `GNOME Terminal`, paste the Light command into **Command**, and click **OK**. Leave **Active** on and **Expiry** at 10.

      ![The applet's Add new entry window, with a name and the command filled in](screenshots/applet-add-command.png)

   4. Click **Test commands launch**. Open tabs on the shared profile turn to Day.
   5. Do the same on the **Dark mode** tab with the Dark command.

   Other desktops are not tested.
5. If you changed **Theme variant** in **Preferences** > **General**, set it back to **Default**, so the window frame follows your desktop theme.

Switching changes only the colors. A font or size you set in the shared profile stays.

After you download a newer version of this repo, copy the scripts again.

## Make it see-through (optional)

The theme is solid. On Ubuntu and Linux Mint, GNOME Terminal has its own transparency setting:

1. Open **Edit** > **Preferences** and select the Inglenook profile.
2. On the **Colors** tab, tick **Use transparent background** and move the slider.

Upstream GNOME and Debian builds do not have this setting.

## Uninstall

1. Open GNOME Terminal and `cd` into the repo folder.
2. Run the uninstall script for each variant you installed:

   ```sh
   bash Ports/gnome-terminal/dist/night/uninstall.sh
   bash Ports/gnome-terminal/dist/day/uninstall.sh
   ```

   If the profile was the default, the script makes your first other profile the default before removing it. Each script prints a line such as `Inglenook Night is removed.`
3. Close the window and open a new one.

If you set up automatic switching, remove the two commands from your desktop's switcher first, or the next switch adds the profile again. Then remove the shared profile and the copied scripts:

```sh
bash Ports/gnome-terminal/dist/night/uninstall.sh --shared
rm -r ~/.local/share/inglenook/gnome-terminal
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
