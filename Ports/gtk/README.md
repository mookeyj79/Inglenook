# Inglenook for GTK and MATE

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** GTK 3.24.41 and Marco 1.26.2 on Linux Mint 22.3\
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

- A Linux desktop that uses GTK themes: MATE, Cinnamon, Xfce, or GNOME Flashback.
- GTK 3 apps get the full theme. GTK 4 apps get it too, unless they are built with libadwaita (see [Known limits](#known-limits)).
- Window borders work in Marco (MATE), Metacity, and Cinnamon.

## Install

1. Make the themes folder in your home folder: `mkdir -p ~/.themes`
2. Copy both theme folders into it, keeping their names: `Inglenook Day` and `Inglenook Night`.
3. Pick the theme for your desktop:
   - **MATE**: open **Control Center** > **Appearance** > **Theme** > **Customize...**. On the **Controls** tab pick **Inglenook Day** or **Inglenook Night**. On the **Window Border** tab pick the same name. Click **Close**.
   - **Cinnamon**: use [Inglenook for Cinnamon](../cinnamon/README.md) instead. It includes this theme and adds the panel and menus. To use this one alone, open **System Settings** > **Themes** and set **Applications** to **Inglenook Day** or **Inglenook Night**, which sets the window borders too.
   - **Any other desktop**: open `~/.config/gtk-3.0/settings.ini` (make it if it is missing) and put `gtk-theme-name=Inglenook Day` under a `[Settings]` line. Do the same in `~/.config/gtk-4.0/settings.ini`.
4. Close and reopen your apps.

Files to use:

- Inglenook Day: `dist/day/Inglenook Day/`
- Inglenook Night: `dist/night/Inglenook Night/`

### GTK 4 apps built with libadwaita (optional)

Apps built with libadwaita, such as most new GNOME apps, ignore the theme you pick. You can still give them the theme's colors:

1. Make the folder: `mkdir -p ~/.config/gtk-4.0`
2. Copy `gtk-4.0/gtk.css` from the variant you want into `~/.config/gtk-4.0/`. If a `gtk.css` is already there, rename the old one first.
3. Close and reopen the app.

libadwaita does not officially support this file, so a libadwaita update can stop it working. Some parts of libadwaita apps stay see-through or keep their own shading.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for the desktop and its apps, and its fixed-width version, [Ubuntu Sans Mono](https://github.com/canonical/Ubuntu-Sans-Mono-fonts), as the desktop's fixed-width font. If they are not installed yet, follow [Font](../../README.md#font) in the main README. The theme does not set them; your desktop does:

1. Open **Control Center** > **Appearance** > **Fonts** on **MATE**, or **System Settings** > **Font Selection** on **Cinnamon**.
2. Pick **Ubuntu Sans** for every font but the fixed-width one.
3. Pick **Ubuntu Sans Mono** for **Fixed width font** (MATE) or **Monospace font** (Cinnamon).

## Check that it worked

Open any app with a settings window. Buttons and boxes are soft and solid, a checked box or a switched-on switch is amber, and the window border has a plain title bar with simple line buttons.

## Switch between Day and Night

1. Pick the other variant in the same place as in step 3 of the install, for both the controls and the window border.
2. If you use the libadwaita file, copy the other variant's `gtk.css` over it.

## Switch automatically

### Linux

**Switches with the Cinnamon applet.** The applet is for the Cinnamon desktop. It switches the **Applications** theme, which is this theme, between Day and Night. [Switch automatically](../cinnamon/README.md#switch-automatically) in the Cinnamon guide sets it up.

It does not change the libadwaita file. Other desktops are not tested.

## Uninstall

1. Pick your old theme again in step 3 of the install.
2. Delete `~/.themes/Inglenook Day` and `~/.themes/Inglenook Night`.
3. If you copied the libadwaita file, delete `~/.config/gtk-4.0/gtk.css`.

## Troubleshooting

- **The theme is not in the list**: check that the folders are directly in `~/.themes`, such as `~/.themes/Inglenook Day/gtk-3.0/gtk.css`, not one folder deeper.
- **An app still looks the same**: close every window of it and open it again. An app started with a `GTK_THEME` setting in its environment ignores the theme you pick.
- **The window border did not change**: on MATE, pick the theme on the **Window Border** tab too.

## Known limits

- GTK 2 apps are not themed. They keep your old theme.
- Apps built with libadwaita ignore the theme unless you add the optional file above, and even then only their colors change.
- Apps that draw their own title bar, such as many GNOME apps, show the theme's header bar instead of the window border.
- Widgets are drawn flat and solid: no shadows and no see-through menus or popovers.
- Icons and the mouse pointer come from your icon theme, not from this theme.

## Sources

- [GTK 3 CSS overview](https://docs.gtk.org/gtk3/css-overview.html) and [GTK 3 CSS properties](https://docs.gtk.org/gtk3/css-properties.html)
- [GTK 4 CSS overview](https://docs.gtk.org/gtk4/css-overview.html) and [GTK 4 CSS properties](https://docs.gtk.org/gtk4/css-properties.html)
- [Metacity theme format](https://gitlab.gnome.org/GNOME/metacity/-/blob/master/doc/theme-format.txt), which Marco also reads
- [GtkSettings: gtk-theme-name and settings.ini](https://docs.gtk.org/gtk3/class.Settings.html)
- [Libadwaita colors](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/1-latest/css-variables.html)
- [GTK 4 user stylesheet: `~/.config/gtk-4.0/gtk.css`](https://docs.gtk.org/gtk4/const.STYLE_PROVIDER_PRIORITY_USER.html)
