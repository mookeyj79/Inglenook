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
- [Set the font](#set-the-font)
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

1. Download [`inglenook-day-cursors.tar.gz`](dist/day/inglenook-day-cursors.tar.gz) for Day, [`inglenook-night-cursors.tar.gz`](dist/night/inglenook-night-cursors.tar.gz) for Night, or both.
2. Open your home folder in the file manager and press **Ctrl+H** to show hidden folders.
3. Create a folder named `.icons` if there is none.
4. Move the archive into `.icons`, right-click it, and pick **Extract Here**. You now have `.icons/Inglenook Day` or `.icons/Inglenook Night`.
5. Pick the cursors:
   - **Cinnamon**: open **System Settings** > **Themes**. If you see an **Advanced settings...** button, click it. Click **Mouse Pointer** and pick **Inglenook Day** or **Inglenook Night**.
   - **MATE**: open **Control Center** > **Appearance** > **Theme** > **Customize...** > **Pointer**, and pick it there.
   - **Xfce**: open **Settings** > **Mouse and Touchpad** > **Theme**, and pick it there.
   - **GNOME**: open **Tweaks** > **Appearance**, and pick it under **Cursor**.
6. Log out and back in, so that every app uses the new cursors.

Or from a terminal in the repo folder, for Night on Cinnamon:

```sh
mkdir -p ~/.icons
tar -xzf Ports/linux-cursors/dist/night/inglenook-night-cursors.tar.gz -C ~/.icons
gsettings set org.cinnamon.desktop.interface cursor-theme "Inglenook Night"
```

[Inglenook for Linux Folders](../linux-folders/README.md) uses the same folder names, so both can share one folder.

## Set the font

Cursors have no font. To set one for your desktop, see [Inglenook for Cinnamon](../cinnamon/README.md#set-the-font) or [Font](../../README.md#font) in the main README.

## Check that it worked

Move the mouse. The arrow is rounded, dark with a pale outline in Day, or pale with a dark outline in Night. Over a link it becomes a hand in the same colors.

## Switch between Day and Night

1. Pick the other variant in the same place as in step 5 of the install.

Apps that are already open may keep the old cursors until you reopen them.

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** The applet is for the Cinnamon desktop. It switches the mouse cursors along with the desktop's themes. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up. Other desktops are not tested.

## Uninstall

1. Pick your previous cursors in the same place as in step 5 of the install.
2. Delete `~/.icons/Inglenook Day` and `~/.icons/Inglenook Night`. If you also use the Inglenook folders, delete only `cursors` inside each.

## Troubleshooting

- **The cursors are not in the list**: the folder must sit directly in `~/.icons`, as `~/.icons/Inglenook Day/cursors`, not one folder deeper.
- **The cursor changes back over some windows**: log out and back in. A Flatpak app may also need permission to read the folder: `flatpak override --user --filesystem=~/.icons:ro`.
- **The cursor is too small or too large**: set its size in your desktop's mouse settings. The theme has sizes from 16 to 96 pixels.

## Known limits

- **Right-handed only.** Bibata's mirrored set for left-handed use is not included.
- **Linux only.** There are no Windows or macOS cursors.
- **The login screen** keeps its own cursor.

## Sources

- [Xcursor](https://www.x.org/releases/current/doc/man/man3/Xcursor.3.xhtml), the cursor format and where themes are looked up
- The cursors are recolored from [Bibata Cursor](https://github.com/ful1e5/Bibata_Cursor), by Abdulkaiz Khatri, under the GPL 3.0. These cursors are under the same license: see [LICENSE](LICENSE).
