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

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the `.icons` folder in your home folder, if it is not there yet:

   ```sh
   mkdir -p ~/.icons
   ```

3. Unpack both variants into it. You then have `~/.icons/Inglenook Day` and `~/.icons/Inglenook Night`:

   ```sh
   tar -xzf Ports/linux-folders/dist/day/inglenook-day-folders.tar.gz -C ~/.icons
   tar -xzf Ports/linux-folders/dist/night/inglenook-night-folders.tar.gz -C ~/.icons
   ```

4. Pick the icons, as shown below for your desktop.

[Inglenook for Linux Cursors](../linux-cursors/README.md) uses the same folder names, so both can share one folder.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day-folders.tar.gz`](dist/day/inglenook-day-folders.tar.gz)
- Inglenook Night: [`dist/night/inglenook-night-folders.tar.gz`](dist/night/inglenook-night-folders.tar.gz)

### Cinnamon

Open **System Settings** > **Themes**. If you see an **Advanced settings...** button, click it. Click **Icons** and pick **Inglenook Day** or **Inglenook Night**.

Or from a terminal. For Day:

```sh
gsettings set org.cinnamon.desktop.interface icon-theme "Inglenook Day"
```

For Night:

```sh
gsettings set org.cinnamon.desktop.interface icon-theme "Inglenook Night"
```

### MATE

Open **Control Center** > **Appearance** > **Theme** > **Customize...** > **Icons**, and pick it there.

Or from a terminal. For Day:

```sh
gsettings set org.mate.interface icon-theme "Inglenook Day"
```

For Night:

```sh
gsettings set org.mate.interface icon-theme "Inglenook Night"
```

### Xfce

Open **Settings** > **Appearance** > **Icons**, and pick it there.

Or from a terminal. For Day:

```sh
xfconf-query -c xsettings -p /Net/IconThemeName -n -t string -s "Inglenook Day"
```

For Night:

```sh
xfconf-query -c xsettings -p /Net/IconThemeName -n -t string -s "Inglenook Night"
```

## Check that it worked

Open your home folder in the file manager. The folders are ivy green, with a small mark on Documents, Downloads and the others.

## Switch between Day and Night

1. Pick the other variant in the same place as when you installed it, or run its command: see [Cinnamon](#cinnamon), [MATE](#mate) or [Xfce](#xfce).

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** The applet is for the Cinnamon desktop. It switches the folder icons along with the desktop's themes. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up. Other desktops are not tested.

## Uninstall

1. Pick **Mint-Y** (or your previous icons) in the same place as when you installed these.

   To go back to your system's default from a terminal, on Cinnamon:

   ```sh
   gsettings reset org.cinnamon.desktop.interface icon-theme
   ```

   On MATE:

   ```sh
   gsettings reset org.mate.interface icon-theme
   ```

2. Delete the folders. If you do not use the Inglenook cursors:

   ```sh
   rm -rf ~/.icons/"Inglenook Day" ~/.icons/"Inglenook Night"
   ```

   If you also use the Inglenook cursors, which share these folders, delete only the folders:

   ```sh
   rm -rf ~/.icons/"Inglenook Day"/places ~/.icons/"Inglenook Night"/places
   rm -f ~/.icons/"Inglenook Day"/index.theme ~/.icons/"Inglenook Night"/index.theme
   ```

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
