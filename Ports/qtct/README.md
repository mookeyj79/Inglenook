# Inglenook for Qt (qt5ct and qt6ct)

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** qt6ct 0.11 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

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

- Linux, with a desktop that is not KDE Plasma (Plasma sets Qt colors itself). This guide is for Cinnamon, MATE, Xfce and other GTK desktops.
- qt5ct for Qt 5 apps and qt6ct for Qt 6 apps. Install both, so every Qt app is covered. On Linux Mint, Ubuntu and Debian:

  ```sh
  sudo apt install qt5ct qt6ct
  ```

- To match the rest of the desktop, also install the [Cinnamon](../cinnamon/README.md) theme on Cinnamon, or the [GTK and MATE](../gtk/README.md) theme on other desktops.

## Install

### Make Qt apps use qt5ct and qt6ct

Qt apps only read qt5ct and qt6ct when the `QT_QPA_PLATFORMTHEME` variable says so. One value serves both: qt6ct also answers to `qt5ct`, and qt5ct to `qt6ct`.

1. Check what is set now. If this prints `qt5ct` or `qt6ct`, skip to **Add the color scheme** below:

   ```sh
   echo $QT_QPA_PLATFORMTHEME
   ```

2. Set the variable in `~/.profile`. This adds the line to the end of the file, once:

   ```sh
   grep -qxF 'export QT_QPA_PLATFORMTHEME=qt5ct' ~/.profile || printf '\n%s\n' 'export QT_QPA_PLATFORMTHEME=qt5ct' >> ~/.profile
   ```

3. Log out and log back in.

To set it for every user instead, put the same line in a new file, `/etc/X11/Xsession.d/100-qt5ct`. This leaves the file alone if you already have one:

```sh
[ -e /etc/X11/Xsession.d/100-qt5ct ] || echo 'export QT_QPA_PLATFORMTHEME=qt5ct' | sudo tee /etc/X11/Xsession.d/100-qt5ct
```

### Add the color scheme

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the color scheme folders, if they are not there yet:

   ```sh
   mkdir -p ~/.config/qt5ct/colors ~/.config/qt6ct/colors
   ```

3. Copy both variants into both folders:

   ```sh
   cp "Ports/qtct/dist/day/Inglenook Day.conf" "Ports/qtct/dist/night/Inglenook Night.conf" ~/.config/qt5ct/colors/
   cp "Ports/qtct/dist/day/Inglenook Day.conf" "Ports/qtct/dist/night/Inglenook Night.conf" ~/.config/qt6ct/colors/
   ```

4. Open **Qt5 Settings** from the menu, or from a terminal:

   ```sh
   qt5ct
   ```

5. On the **Appearance** tab, set **Style** to **Fusion**.
6. Under **Palette**, pick **Custom**, then pick **Inglenook Day** or **Inglenook Night** under **Color scheme**.
7. Click **Apply**, then **OK**.
8. Open **Qt6 Settings** and do steps 5 to 7 again:

   ```sh
   qt6ct
   ```

9. Close and reopen your Qt apps.

Files to use:

- Inglenook Day: `dist/day/Inglenook Day.conf`
- Inglenook Night: `dist/night/Inglenook Night.conf`

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for the desktop and its apps, and its fixed-width version, [Ubuntu Sans Mono](https://github.com/canonical/Ubuntu-Sans-Mono-fonts), as the desktop's fixed-width font. If they are not installed yet, follow [Font](../../README.md#font) in the main README.

1. In **Qt5 Settings**, open the **Fonts** tab.
2. Click the **...** button next to **General**, pick **Ubuntu Sans**, and click **OK**.
3. Do the same next to **Fixed width** with **Ubuntu Sans Mono**. Then click **Apply**.
4. Do the same in **Qt6 Settings**.

## Check that it worked

The preview on the **Appearance** tab of either settings window turns soft and solid, in the same colors as your GTK apps. A selected item in a list has a soft amber background.

## Switch between Day and Night

1. In **Qt5 Settings** > **Appearance**, pick the other variant under **Color scheme**, and click **Apply**.
2. Do the same in **Qt6 Settings**.
3. Close and reopen your Qt apps.

## Switch automatically

### Linux

**Coming soon...**

## Uninstall

1. In **Qt5 Settings** > **Appearance**, set **Palette** back to **Default**, and click **Apply**. Do the same in **Qt6 Settings**.
2. Delete the color schemes:

   ```sh
   rm -f ~/.config/qt5ct/colors/"Inglenook Day.conf" ~/.config/qt5ct/colors/"Inglenook Night.conf"
   rm -f ~/.config/qt6ct/colors/"Inglenook Day.conf" ~/.config/qt6ct/colors/"Inglenook Night.conf"
   ```

3. To stop Qt apps reading qt5ct and qt6ct, remove the line from `~/.profile`, then log out and back in:

   ```sh
   sed -i '/^export QT_QPA_PLATFORMTHEME=qt5ct$/d' ~/.profile
   ```

   If you set it for every user, delete that file instead:

   ```sh
   sudo rm -f /etc/X11/Xsession.d/100-qt5ct
   ```

## Troubleshooting

- **Qt apps look the same**: run `echo $QT_QPA_PLATFORMTHEME` in a new terminal. If it is empty or prints something else, such as `gtk2` or `gtk3`, the line in `~/.profile` was not read, or another file sets the variable later. Log out and in again after fixing it.
- **One app changed and another did not**: one is a Qt 5 app and the other a Qt 6 app. Set the color scheme in both **Qt5 Settings** and **Qt6 Settings**.
- **The color scheme is not in the list**: check the file is directly in the `colors` folder, such as `~/.config/qt6ct/colors/Inglenook Day.conf`.
- **Colors are wrong or half-applied**: set **Style** to **Fusion**. Some styles draw with their own colors and ignore the color scheme.

## Known limits

- Only colors change. The shape of buttons, check boxes and scroll bars comes from the Fusion style.
- Fusion draws the outlines of buttons and boxes in a shade of its own, worked out from the window background, so borders are slightly different from the GTK theme's.
- Progress bars and sliders fill with the same soft amber as a selection, not the stronger amber the GTK theme uses.
- Apps that set their own colors, or ship their own theme, keep them.
- Icons come from your icon theme, which you can pick on the **Icon Theme** tab.

## Sources

- [qt5ct README](https://sourceforge.net/p/qt5ct/code/HEAD/tree/trunk/qt5ct/README): `QT_QPA_PLATFORMTHEME`, and where color schemes go
- [qt6ct README](https://www.opencode.net/trialuser/qt6ct/-/blob/master/README.md): the same for qt6ct
- [QPalette color roles](https://doc.qt.io/qt-6/qpalette.html#ColorRole-enum): the order of the colors in a color scheme file
