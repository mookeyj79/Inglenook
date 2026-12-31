# Inglenook for Linux Cursors

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** GTK 3.24.41 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Mouse cursors for Linux desktops, recolored from Bibata Modern: rounded, dark in Day and light in Night, each with an outline that keeps it clear on any window. Marks on a cursor use the theme's usual colors, such as green for copy and red for not allowed.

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

- A Linux desktop: Cinnamon, MATE, Xfce, GNOME or KDE Plasma.
- Nothing else to install.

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
   tar -xzf Ports/linux-cursors/dist/day/inglenook-day-cursors.tar.gz -C ~/.icons
   tar -xzf Ports/linux-cursors/dist/night/inglenook-night-cursors.tar.gz -C ~/.icons
   ```

4. Pick the cursors, as shown below for your desktop.
5. Log out and back in, so that every app uses the new cursors.

[Inglenook for Linux Folders](../linux-folders/README.md) uses the same folder names, so both can share one folder.

Files to use:

- Inglenook Day: [`dist/day/inglenook-day-cursors.tar.gz`](dist/day/inglenook-day-cursors.tar.gz)
- Inglenook Night: [`dist/night/inglenook-night-cursors.tar.gz`](dist/night/inglenook-night-cursors.tar.gz)

### Cinnamon

Open **System Settings** > **Themes**. If you see an **Advanced settings...** button, click it. Click **Mouse Pointer** and pick **Inglenook Day** or **Inglenook Night**.

Or from a terminal. For Day:

```sh
gsettings set org.cinnamon.desktop.interface cursor-theme "Inglenook Day"
```

For Night:

```sh
gsettings set org.cinnamon.desktop.interface cursor-theme "Inglenook Night"
```

### MATE

Open **Control Center** > **Appearance** > **Theme** > **Customize...** > **Pointer**, and pick it there.

Or from a terminal. For Day:

```sh
gsettings set org.mate.peripherals-mouse cursor-theme "Inglenook Day"
```

For Night:

```sh
gsettings set org.mate.peripherals-mouse cursor-theme "Inglenook Night"
```

### Xfce

Open **Settings** > **Mouse and Touchpad** > **Theme**, and pick it there.

Or from a terminal. For Day:

```sh
xfconf-query -c xsettings -p /Gtk/CursorThemeName -n -t string -s "Inglenook Day"
```

For Night:

```sh
xfconf-query -c xsettings -p /Gtk/CursorThemeName -n -t string -s "Inglenook Night"
```

### GNOME

Open **Tweaks** > **Appearance**, and pick it under **Cursor**.

Or from a terminal. For Day:

```sh
gsettings set org.gnome.desktop.interface cursor-theme "Inglenook Day"
```

For Night:

```sh
gsettings set org.gnome.desktop.interface cursor-theme "Inglenook Night"
```

### KDE Plasma

Plasma lists a cursor theme only if its folder has an `index.theme` file. This adds one to each folder, and keeps the one from Inglenook for Linux Folders if it is there:

```sh
[ -e ~/.icons/"Inglenook Day"/index.theme ] || printf '[Icon Theme]\nName=Inglenook Day\n' > ~/.icons/"Inglenook Day"/index.theme
[ -e ~/.icons/"Inglenook Night"/index.theme ] || printf '[Icon Theme]\nName=Inglenook Night\n' > ~/.icons/"Inglenook Night"/index.theme
```

Then open **System Settings** > **Colors & Themes** > **Pointers** (**Cursors** in Plasma 6.6 and older), pick **Inglenook Day** or **Inglenook Night**, and click **Apply**.

Or from a terminal. For Day:

```sh
plasma-apply-cursortheme "Inglenook Day"
```

For Night:

```sh
plasma-apply-cursortheme "Inglenook Night"
```

## Check that it worked

Move the mouse. The arrow is rounded, dark with a pale outline in Day, or pale with a dark outline in Night. Over a link it becomes a hand in the same colors.

## Switch between Day and Night

1. Pick the other variant in the same place as when you installed it, or run its command: see [Cinnamon](#cinnamon), [MATE](#mate), [Xfce](#xfce), [GNOME](#gnome) or [KDE Plasma](#kde-plasma).

Apps that are already open may keep the old cursors until you reopen them.

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** The applet is for the Cinnamon desktop. It switches the mouse cursors along with the desktop's themes. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up. Other desktops are not tested.

## Uninstall

1. Pick your previous cursors in the same place as when you installed these.

   To go back to your system's default from a terminal, on Cinnamon:

   ```sh
   gsettings reset org.cinnamon.desktop.interface cursor-theme
   ```

   On MATE:

   ```sh
   gsettings reset org.mate.peripherals-mouse cursor-theme
   ```

   On GNOME:

   ```sh
   gsettings reset org.gnome.desktop.interface cursor-theme
   ```

   On KDE Plasma, this picks Breeze, KDE's own default:

   ```sh
   plasma-apply-cursortheme breeze_cursors
   ```

2. Delete the cursors. If you do not use the Inglenook folders:

   ```sh
   rm -rf ~/.icons/"Inglenook Day" ~/.icons/"Inglenook Night"
   ```

   If you also use the Inglenook folders, which share these folders, delete only the cursors:

   ```sh
   rm -rf ~/.icons/"Inglenook Day"/cursors ~/.icons/"Inglenook Night"/cursors
   ```

## Troubleshooting

- **The cursors are not in the list**: the folder must sit directly in `~/.icons`, as `~/.icons/Inglenook Day/cursors`, not one folder deeper. On KDE Plasma, it also needs the `index.theme` file from [KDE Plasma](#kde-plasma).
- **The cursor changes back over some windows**: log out and back in. A Flatpak app may also need permission to read the folder:

  ```sh
  flatpak override --user --filesystem=~/.icons:ro
  ```

- **The cursor is too small or too large**: set its size in your desktop's mouse settings. The theme has sizes from 16 to 96 pixels.

## Known limits

- **Right-handed only.** Bibata's mirrored set for left-handed use is not included.
- **Linux only.** There are no Windows or macOS cursors.
- **The login screen** keeps its own cursor.

## Sources

- [`plasma-apply-cursortheme` source](https://invent.kde.org/plasma/plasma-workspace/-/blob/master/kcms/cursortheme/plasma-apply-cursortheme.cpp): the command that sets the cursors in Plasma
- [Xcursor](https://www.x.org/releases/current/doc/man/man3/Xcursor.3.xhtml), the cursor format and where themes are looked up
- The cursors are recolored from [Bibata Cursor](https://github.com/ful1e5/Bibata_Cursor), by Abdulkaiz Khatri, under the GPL 3.0. These cursors are under the same license: see [LICENSE](LICENSE).
