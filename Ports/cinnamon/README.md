# Inglenook for Cinnamon

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Cinnamon 6.8.7 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Cinnamon is the desktop of Linux Mint. Its **desktop theme** draws the panel, the menu, applets and their popups, the calendar, notifications, on-screen displays (volume, workspace switch), Alt-Tab, the run dialog, and tooltips. Its **applications theme** draws the inside of your apps and the borders of every window. Each variant is one theme folder with both: `Inglenook Day` or `Inglenook Night`.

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

- Cinnamon 6.4 or later (Linux Mint 22.1 or later). Check it in **System Settings** > **System Info**.
- Nothing else to install.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the themes folder in your home folder, if it is not there yet:

   ```sh
   mkdir -p ~/.themes
   ```

3. Copy both variants into it:

   ```sh
   cp -r "Ports/cinnamon/dist/day/Inglenook Day" "Ports/cinnamon/dist/night/Inglenook Night" ~/.themes/
   ```

4. Set the applications theme, which also sets the window borders, and the desktop theme. For Day:

   ```sh
   gsettings set org.cinnamon.desktop.interface gtk-theme "Inglenook Day"
   gsettings set org.cinnamon.theme name "Inglenook Day"
   ```

   For Night:

   ```sh
   gsettings set org.cinnamon.desktop.interface gtk-theme "Inglenook Night"
   gsettings set org.cinnamon.theme name "Inglenook Night"
   ```

   Or pick them by hand: open **System Settings** > **Themes**. If you see a short page with an **Advanced settings...** button, click it. Click **Applications** and pick **Inglenook Day** or **Inglenook Night**, then click **Desktop** and pick the same one.

5. Close and reopen any app that still shows its old colors.

Files to use:

- Inglenook Day: [`dist/day/Inglenook Day/`](<dist/day/Inglenook Day/>)
- Inglenook Night: [`dist/night/Inglenook Night/`](<dist/night/Inglenook Night/>)

You don't need the separate [Inglenook for GTK and MATE](../gtk/README.md): its theme for apps is already in these folders. Its guide does have one optional extra, for [apps built with libadwaita](../gtk/README.md#gtk-4-apps-built-with-libadwaita-optional).

### Folders and mouse cursors (optional)

Two more ports fill the other rows of **Themes**, with the same names:

- [Inglenook for Linux Folders](../linux-folders/README.md): folder icons, under **Icons**.
- [Inglenook for Linux Cursors](../linux-cursors/README.md): the mouse cursor, under **Mouse Pointer**.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for the desktop and its apps, and its fixed-width version, [Ubuntu Sans Mono](https://github.com/canonical/Ubuntu-Sans-Mono-fonts), as the desktop's fixed-width font. Linux Mint 22 and later has both. On another system, follow [Font](../../README.md#font) in the main README.

The theme does not change your fonts. To set them:

1. Open **System Settings** > **Font Selection**.
2. Set **Default font**, **Desktop font**, **Document font** and **Window title font** to **Ubuntu Sans**.
3. Set **Monospace font** to **Ubuntu Sans Mono**.

Or set the same five fonts from a terminal. The number at the end of each line is the size, so change it if you use another:

```sh
gsettings set org.cinnamon.desktop.interface font-name "Ubuntu Sans 10"
gsettings set org.nemo.desktop font "Ubuntu Sans 10"
gsettings set org.gnome.desktop.interface document-font-name "Ubuntu Sans 10"
gsettings set org.cinnamon.desktop.wm.preferences titlebar-font "Ubuntu Sans 10"
gsettings set org.gnome.desktop.interface monospace-font-name "Ubuntu Sans Mono 10"
```

Terminals have their own font: see the guide of yours, such as [GNOME Terminal](../gnome-terminal/README.md#set-the-font).

## Check that it worked

The panel turns a soft green-gray in Day, or a dark walnut brown in Night. Open the menu: the item under the pointer has a warm amber tint. Open the file manager: its window and title bar match the panel, and the selected file has the same amber tint.

## Switch between Day and Night

1. Open **System Settings** > **Themes**.
2. Click **Applications** and pick the other variant.
3. Click **Desktop** and pick the same one.

Or from a terminal. For Day:

```sh
gsettings set org.cinnamon.desktop.interface gtk-theme "Inglenook Day"
gsettings set org.cinnamon.theme name "Inglenook Day"
```

For Night:

```sh
gsettings set org.cinnamon.desktop.interface gtk-theme "Inglenook Night"
gsettings set org.cinnamon.theme name "Inglenook Night"
```

The change shows at once in the desktop and in most open apps. Reopen an app that keeps its old colors. Each variant is its own theme, so switching means picking the other one.

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** Cinnamon has no schedule for light and dark. **Automatic dark/light themes** is an applet by another author that switches at sunrise and sunset, or when you click it.

1. Copy both variants into `~/.themes`, as in steps 1 to 3 of [Install](#install).
2. The applet needs `make` and `g++`. On Linux Mint, install them from a terminal:

   ```sh
   sudo apt install make g++
   ```

3. Open **System Settings** > **Applets** > **Download**, search for `Automatic dark/light themes`, and install it.
4. On the **Manage** tab, select it and click **+** to add it to the panel.
5. In **System Settings** > **Themes**, pick **Inglenook Day** under **Applications** and **Desktop**. If you use the Inglenook folders and mouse cursors, pick their Day versions too.
6. Right-click the applet and choose **Configure**. On the **Light mode** tab, click **Detect from the system**.
7. Pick **Inglenook Night** in **Themes** the same way, then click **Detect from the system** on the applet's **Dark mode** tab.
8. On the **Settings** tab, check the location and turn on **Automatically switch modes**.

The **Light mode** tab when you are done, here with the Inglenook folders and mouse cursors:

![The applet's Light mode tab, with Inglenook Day in all four theme boxes](screenshots/applet-light-mode.png)

At each switch, the applet replaces the applications, desktop, icon and mouse pointer themes with the ones it saved. To keep a change you make in **Themes**, click **Detect from the system** again for that mode.

#### Switch your apps too

The applet can also run a command at each switch. One command changes every app you have set up, so you only do this once:

1. Set up at least one app from the first list below. Its guide has you copy two small scripts into `~/.local/share/inglenook/`.
2. Right-click the applet, choose **Configure**, and open the **Light mode** tab.
3. Turn on **Launch custom commands**.
4. Under **Custom commands**, click **+**. Type `Inglenook` as the name, set **Expiry** to 60, and paste this into **Command**:

   ```sh
   e=0; for f in ~/.local/share/inglenook/*/day.sh; do [ -e "$f" ] || continue; timeout 10 bash "$f" >/dev/null || { echo "Failed: $f" >&2; e=1; }; done; exit $e
   ```

5. Click **OK**, then **Test commands launch**. The apps you set up turn to Day.
6. Do the same on the **Dark mode** tab, with this command:

   ```sh
   e=0; for f in ~/.local/share/inglenook/*/night.sh; do [ -e "$f" ] || continue; timeout 10 bash "$f" >/dev/null || { echo "Failed: $f" >&2; e=1; }; done; exit $e
   ```

To add another app later, only copy its scripts. To stop switching one, delete its folder from `~/.local/share/inglenook/`. If a script fails, the others still run, and a notification says which one failed and why.

<!-- ports: written by build/guides.ps1 -->

These have scripts to copy:

- [GNOME Terminal](../gnome-terminal/README.md#switch-automatically)
- [Xfce Terminal](../xfce-terminal/README.md#switch-automatically)

These follow the desktop by themselves, once you have done the steps in their guides:

- [BetterDiscord](../betterdiscord/README.md#switch-automatically)
- [GIMP](../gimp/README.md#switch-automatically)
- [Halloy](../halloy/README.md#switch-automatically)
- [Insomnia](../insomnia/README.md#switch-automatically)
- [Ptyxis](../ptyxis/README.md#switch-automatically)
- [Telegram Desktop](../telegram/README.md#switch-automatically)
- [Typora](../typora/README.md#switch-automatically)
- [Velocitty](../velocitty/README.md#switch-automatically)

<!-- /ports -->

The command runs when the applet switches modes, not when you change the theme in **System Settings**.

#### Switch your wallpaper too

There are two ways. Use the same one for both modes:

- [A wallpaper pack](#a-wallpaper-pack-in-each-mode): a slideshow of Day pictures by day and Night pictures by night.
- [One picture](#one-picture-in-each-mode): the same Day picture every day and the same Night picture every night.

##### A wallpaper pack in each mode

The packs are Photos, Paintings, Illustrated Rooms and Lo-fi Rooms, and each has a Day and a Night pack. [See the pictures](../../wallpapers/README.md).

On Cinnamon 6.8 and later, the applet's own **Slideshow** switch does nothing. So each pack comes with a small script that starts its slideshow, and the applet runs that script.

1. Close **System Settings** if it is open.
2. Paste this into a terminal. It downloads and installs the Day and Night packs of Illustrated Rooms, and puts their scripts where the applet's command looks for them. For another pack, change the first line to `pack=photos`, `pack=paintings` or `pack=lo-fi-rooms`.

   ```sh
   pack=illustrated-rooms
   cd "$(mktemp -d)"
   mkdir -p ~/.local/share/inglenook/wallpaper
   for v in day night; do
     wget "https://github.com/mookeyj79/Inglenook/releases/download/wallpaper-packs/inglenook-$pack-$v-linux.tar.gz"
     tar -xzf "inglenook-$pack-$v-linux.tar.gz"
     sh "inglenook-$pack-$v/install.sh"
     cp "inglenook-$pack-$v/slideshow.sh" ~/.local/share/inglenook/wallpaper/$v.sh
   done
   ```

3. Check that it works. This changes your background to a Night picture:

   ```sh
   sh ~/.local/share/inglenook/wallpaper/night.sh
   ```

4. Right-click the applet on the panel, choose **Configure**, and open the **Light mode** tab.
5. Under **Others**, turn **Set desktop background** off and **Launch custom commands** on.
6. If you already added the `Inglenook` command in [Switch your apps too](#switch-your-apps-too), go to step 9. It runs the wallpaper scripts too.
7. Under **Custom commands**, click **+** and fill in the box, then click **OK**:
   - **Name**: `Inglenook`
   - **Active**: on
   - **Expiry (s)**: `60`
   - **Command**:

     ```sh
     e=0; for f in ~/.local/share/inglenook/*/day.sh; do [ -e "$f" ] || continue; timeout 10 bash "$f" >/dev/null || { echo "Failed: $f" >&2; e=1; }; done; exit $e
     ```

8. Open the **Dark mode** tab, turn on **Launch custom commands**, and add a command the same way, with this as the **Command**:

   ```sh
   e=0; for f in ~/.local/share/inglenook/*/night.sh; do [ -e "$f" ] || continue; timeout 10 bash "$f" >/dev/null || { echo "Failed: $f" >&2; e=1; }; done; exit $e
   ```

9. Click **Test commands launch** at the bottom of the **Light mode** tab. The background changes to a Day picture. Click it on the **Dark mode** tab, and it changes to a Night picture.

From now on the wallpaper changes whenever the applet switches modes.

- **To change how often the picture changes**: open **System Settings** > **Backgrounds** > **Settings**, and set **Delay**. **Play images in random order** is there too.
- **To use another pack**: do step 2 again with its name.
- **To stop**: delete the folder `~/.local/share/inglenook/wallpaper`, then pick a background in **System Settings** > **Backgrounds**. Do this before you uninstall a pack.

##### One picture in each mode

This uses only the applet's own settings, and works with any picture.

1. Save a Day picture and a Night picture in a folder you will keep, such as **Pictures**. To use Inglenook's, open one in the [list of wallpapers](../../wallpapers/README.md), click its file name, then click **Download raw file**.
2. If you set up a pack before, delete the folder `~/.local/share/inglenook/wallpaper`, or its slideshow replaces your picture.
3. Right-click the applet on the panel, choose **Configure**, and open the **Light mode** tab.
4. Under **Others**, turn on **Set desktop background**. A **Desktop background** section appears below.
5. In that section, turn **Slideshow** off.
6. Click the box beside **Image file** and choose your Day picture.
7. Click **Test applying to the system** at the bottom of the **Desktop background** section, not the one under **Themes**. The background changes to your Day picture.
8. Open the **Dark mode** tab and do steps 5 to 7 there with your Night picture.

From now on the wallpaper changes whenever the applet switches modes.

## Uninstall

If you set up automatic switching, remove the applet from the panel first, or it puts the theme back. Its command goes with it.

1. Open **System Settings** > **Themes**, and pick **Mint-Y** (or your previous theme) under both **Applications** and **Desktop**. Or put both back to your system's default from a terminal:

   ```sh
   gsettings reset org.cinnamon.desktop.interface gtk-theme
   gsettings reset org.cinnamon.theme name
   ```

2. Delete both theme folders:

   ```sh
   rm -rf ~/.themes/"Inglenook Day" ~/.themes/"Inglenook Night"
   ```

## Troubleshooting

- **The theme is not in the list**: the folder must sit directly in `~/.themes`, as `~/.themes/Inglenook Night/cinnamon/cinnamon.css`. Check that you copied the folder, not its contents.
- **Apps and window borders did not change**: check that **Applications** is set too, not only **Desktop**. If **Applications** does not list Inglenook, your folder is from an older copy of this repo: copy it again.
- **Some parts still look like Mint-Y after switching**: press **Ctrl+Alt+Escape** to restart Cinnamon, or log out and back in.
- **The background does not change when the applet switches**: on Cinnamon 6.8 and later, the applet cannot switch a slideshow. Follow [Switch your wallpaper too](#switch-your-wallpaper-too).

## Known limits

- **Some apps keep their own colors.** GTK 2 apps, apps built with libadwaita, and apps that draw their own interface, such as many browsers and chat apps, do not follow the **Applications** theme.
- **Icons and the mouse cursor** come from their own themes, not from this one. See [Folders and mouse cursors](#folders-and-mouse-cursors-optional). A panel icon that an app supplies as a fixed-color picture keeps that color in both variants.
- **The panel is solid.** Mint-Y's slightly see-through panel and the drop shadows under menus are left out; menus get a thin border instead.
- **The hot corner shows no ripple** when the pointer reaches it, and the trash area in the workspace overview has no icon.

## Sources

- [Automatic dark/light themes](https://cinnamon-spices.linuxmint.com/applets/view/397), the applet's page, and [its source](https://github.com/linuxmint/cinnamon-spices-applets/tree/master/auto-dark-light%40gihaume)
- [Cinnamon wiki: Theming](https://github.com/linuxmint/cinnamon/wiki/Theming)
- [Cinnamon wiki: Theming, CSS reference](https://github.com/linuxmint/cinnamon/wiki/Theming,-CSS-reference)
- [Cinnamon source: where desktop themes are looked up](https://github.com/linuxmint/cinnamon/blob/6.6.9/js/ui/themeManager.js)
- Based on the Cinnamon theme of [Mint-Y](https://github.com/linuxmint/mint-themes) (linuxmint/mint-themes 2.3.8), by Clement Lefebvre and the Linux Mint team, under the GPL 3.0 or later. The theme file here keeps that license.
