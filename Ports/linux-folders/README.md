# Inglenook for Linux Folders

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Nemo 6.6.3 and Mint-Y icons on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Recolored folder icons for Linux desktops: plain folders, the ones with a mark (Documents, Downloads, Music, Pictures and so on), the desktop, network places, and the trash. Every other icon, such as your app icons, stays as it is in Mint-Y, the icon theme of Linux Mint.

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

- **Linux Mint**: nothing to install.
- **Another distribution**: install the Mint-Y icons first ([linuxmint/mint-y-icons](https://github.com/linuxmint/mint-y-icons)). Without them, everything but the folders falls back to your desktop's stock icons.

## Install

1. Download [`inglenook-day-folders.tar.gz`](dist/day/inglenook-day-folders.tar.gz) for Day, [`inglenook-night-folders.tar.gz`](dist/night/inglenook-night-folders.tar.gz) for Night, or both.
2. Open your home folder in the file manager and press **Ctrl+H** to show hidden folders.
3. Create a folder named `.icons` if there is none.
4. Move the archive into `.icons`, right-click it, and pick **Extract Here**. You now have `.icons/Inglenook Day` or `.icons/Inglenook Night`.
5. Pick the icons:
   - **Cinnamon**: open **System Settings** > **Themes**. If you see an **Advanced settings...** button, click it. Click **Icons** and pick **Inglenook Day** or **Inglenook Night**.
   - **MATE**: open **Control Center** > **Appearance** > **Theme** > **Customize...** > **Icons**, and pick it there.
   - **Xfce**: open **Settings** > **Appearance** > **Icons**, and pick it there.

Or from a terminal in the repo folder, for Night on Cinnamon:

```sh
mkdir -p ~/.icons
tar -xzf Ports/linux-folders/dist/night/inglenook-night-folders.tar.gz -C ~/.icons
gsettings set org.cinnamon.desktop.interface icon-theme "Inglenook Night"
```

[Inglenook for Linux Cursors](../linux-cursors/README.md) uses the same folder names, so both can share one folder.

## Set the font

Icons have no font. To set one for your desktop, see [Inglenook for Cinnamon](../cinnamon/README.md#set-the-font) or [Font](../../README.md#font) in the main README.

## Check that it worked

Open your home folder in the file manager. The folders are ivy green, with a small mark on Documents, Downloads and the others.

## Switch between Day and Night

1. Pick the other variant in the same place as in step 5 of the install.

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** The applet is for the Cinnamon desktop. It switches the folder icons along with the desktop's themes. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up. Other desktops are not tested.

## Uninstall

1. Pick **Mint-Y** (or your previous icons) in the same place as in step 5 of the install.
2. Delete `~/.icons/Inglenook Day` and `~/.icons/Inglenook Night`. If you also use the Inglenook cursors, delete only `places` and `index.theme` inside each.

## Troubleshooting

- **The icons are not in the list**: the folder must sit directly in `~/.icons`, as `~/.icons/Inglenook Day/index.theme`, not one folder deeper.
- **Some folders keep their old color**: close every file manager window and open it again, or log out and back in.
- **A folder you colored yourself did not change**: a color set on one folder from its right-click menu stays. Reset it from the same menu.

## Known limits

- **Only folders and places are recolored.** App icons keep their own colors, so you can still tell them apart.
- **The small icons in the file manager's sidebar** are single-color marks that follow your applications theme, not this one.

## Sources

- [Icon theme specification](https://specifications.freedesktop.org/icon-theme-spec/latest/)
- The icons are recolored from [Mint-Y icons](https://github.com/linuxmint/mint-y-icons), by Clement Lefebvre and the Linux Mint team, whose folders come from [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme), by the Papirus Development Team. Both are under the GPL 3.0 or later, and so are these icons: see [LICENSE](LICENSE).
