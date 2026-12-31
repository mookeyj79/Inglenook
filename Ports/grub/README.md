# Inglenook for GRUB

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

Themes the GRUB boot menu: the background, the menu entries, the selected entry, the scroll bar, the countdown, and the key help line.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- GRUB 2 with its graphical menu (`gfxterm`). Most Linux installs use it. Check the version with `grub-install --version`.
- `grub-mkfont`, to make the font. On Debian, Ubuntu, and Linux Mint it comes with GRUB (`grub-common`). On Fedora it is `grub2-mkfont`, in the `grub2-tools-extra` package.
- Root access (`sudo`). A mistake in the GRUB settings can stop your computer from starting, so keep a live USB stick at hand.

These steps use the Debian, Ubuntu, and Linux Mint paths. On Fedora and openSUSE, use `/boot/grub2/` instead of `/boot/grub/`, `grub2-mkfont` instead of `grub-mkfont`, and this instead of `sudo update-grub`:

```sh
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

Use that path on UEFI computers too. On Fedora, never write to `/boot/efi/EFI/fedora/grub.cfg`: it is a small file that only points to the real one.

New openSUSE Tumbleweed installs use GRUB2-BLS or systemd-boot instead of the usual GRUB. They have no `grub2-mkconfig`, and this guide does not work there.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the theme folder. For Day:

   ```sh
   sudo mkdir -p /boot/grub/themes/inglenook-day
   ```

   For Night:

   ```sh
   sudo mkdir -p /boot/grub/themes/inglenook-night
   ```

3. Copy the theme into it. For Day:

   ```sh
   sudo cp Ports/grub/dist/day/* /boot/grub/themes/inglenook-day/
   ```

   For Night:

   ```sh
   sudo cp Ports/grub/dist/night/* /boot/grub/themes/inglenook-night/
   ```

4. Make the font, as described in [Set the font](#set-the-font). The theme works without it, but GRUB then uses its own font.
5. Save a copy of your GRUB settings, `/etc/default/grub`. If the copy is already there, this keeps it:

   ```sh
   [ -e /etc/default/grub.before-inglenook ] || sudo cp -p /etc/default/grub /etc/default/grub.before-inglenook
   ```

6. Open the GRUB settings:

   ```sh
   sudo nano /etc/default/grub
   ```

7. Paste the line for your variant at the end, or change the `GRUB_THEME` line if there is one already. For Day:

   ```sh
   GRUB_THEME="/boot/grub/themes/inglenook-day/theme.txt"
   ```

   For Night:

   ```sh
   GRUB_THEME="/boot/grub/themes/inglenook-night/theme.txt"
   ```

8. If the file has a line `GRUB_TERMINAL=console` or `GRUB_TERMINAL_OUTPUT=console`, with or without quotes, put a `#` in front of it. The theme needs the graphical menu.
9. If your computer starts without showing the menu, also set these two, changing the lines that are already there:

   ```sh
   GRUB_TIMEOUT_STYLE=menu
   GRUB_TIMEOUT=5
   ```

10. Save the file (in nano: **Ctrl+O**, **Enter**, **Ctrl+X**).
11. On Linux Mint only: Mint sets its own theme in a file that GRUB reads after yours. This puts the line in a file that is read last. For Day:

    ```sh
    echo 'GRUB_THEME="/boot/grub/themes/inglenook-day/theme.txt"' | sudo tee /etc/default/grub.d/99_inglenook.cfg
    ```

    For Night:

    ```sh
    echo 'GRUB_THEME="/boot/grub/themes/inglenook-night/theme.txt"' | sudo tee /etc/default/grub.d/99_inglenook.cfg
    ```

12. Rebuild the GRUB menu:

    ```sh
    sudo update-grub
    ```

    The output includes `Found theme:` and the path from step 7. If it shows an error instead, fix the file before you restart.
13. Restart the computer.

Files to use:

- Inglenook Day: `dist/day/` (`theme.txt` and the `.png` files)
- Inglenook Night: `dist/night/` (`theme.txt` and the `.png` files)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. GRUB cannot read normal font files, so you convert the font once with `grub-mkfont`. The theme asks for FiraCode Nerd Font Mono Regular at size 20.

1. Download [FiraCode.zip](https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip) from the Nerd Fonts release, and unzip the regular weight into `/tmp/FiraCode`:

   ```sh
   curl -L -o /tmp/FiraCode.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip
   unzip -o /tmp/FiraCode.zip FiraCodeNerdFontMono-Regular.ttf -d /tmp/FiraCode
   ```

2. Convert it into the theme folder. For Day:

   ```sh
   sudo grub-mkfont -s 20 -o /boot/grub/themes/inglenook-day/firacode-nerd-font-mono-20.pf2 /tmp/FiraCode/FiraCodeNerdFontMono-Regular.ttf
   ```

   For Night:

   ```sh
   sudo grub-mkfont -s 20 -o /boot/grub/themes/inglenook-night/firacode-nerd-font-mono-20.pf2 /tmp/FiraCode/FiraCodeNerdFontMono-Regular.ttf
   ```

   It may print many lines starting with `WARNING: unsupported font feature`. They are harmless.
3. If you are in the middle of [Install](#install), go on with step 5 there. If the theme is already set up, rebuild the GRUB menu. GRUB loads every `.pf2` file in the theme folder:

   ```sh
   sudo update-grub
   ```

Keep the size at 20: the theme names the font by its size, and a different size is not picked up. On a very large screen you can make the menu bigger by changing `20` in both the command and every `FiraCode Nerd Font Mono Regular 20` in `theme.txt`.

## Check that it worked

When the computer starts, the boot menu has a plain background in the theme's colors, the entries are in FiraCode, and the selected entry sits on a soft amber band.

## Switch between Day and Night

1. Install the other variant's folder and its font, if you have not yet: steps 2 to 4 of [Install](#install).
2. Open the GRUB settings:

   ```sh
   sudo nano /etc/default/grub
   ```

3. Change the `GRUB_THEME` line and save the file. For Day:

   ```sh
   GRUB_THEME="/boot/grub/themes/inglenook-day/theme.txt"
   ```

   For Night:

   ```sh
   GRUB_THEME="/boot/grub/themes/inglenook-night/theme.txt"
   ```

4. On Linux Mint only: change the theme in the file that is read last too. For Day:

   ```sh
   echo 'GRUB_THEME="/boot/grub/themes/inglenook-day/theme.txt"' | sudo tee /etc/default/grub.d/99_inglenook.cfg
   ```

   For Night:

   ```sh
   echo 'GRUB_THEME="/boot/grub/themes/inglenook-night/theme.txt"' | sudo tee /etc/default/grub.d/99_inglenook.cfg
   ```

5. Rebuild the GRUB menu, then restart the computer:

   ```sh
   sudo update-grub
   ```

## Uninstall

1. See what you changed in the GRUB settings since the copy you saved in step 5 of [Install](#install). Lines with `>` are new, lines with `<` are the old ones:

   ```sh
   diff /etc/default/grub.before-inglenook /etc/default/grub
   ```

2. Open the GRUB settings, remove the `GRUB_THEME` line (or put your old one back), undo any other line you changed for the theme, and save the file:

   ```sh
   sudo nano /etc/default/grub
   ```

3. Delete the extra settings file from step 11 of [Install](#install). Without one, this does nothing:

   ```sh
   sudo rm -f /etc/default/grub.d/99_inglenook.cfg
   ```

4. Rebuild the GRUB menu:

   ```sh
   sudo update-grub
   ```

5. Delete the theme folders:

   ```sh
   sudo rm -rf /boot/grub/themes/inglenook-day /boot/grub/themes/inglenook-night
   ```

6. Delete the saved copy of the settings:

   ```sh
   sudo rm -f /etc/default/grub.before-inglenook
   ```

## Troubleshooting

- **The menu still looks the same**: check that `update-grub` printed `Found theme`. If it did not, check the path in `GRUB_THEME`. If it printed another theme's path, as on Linux Mint, do step 11 of [Install](#install). Some systems (Fedora, openSUSE) also need `GRUB_TERMINAL_OUTPUT="gfxterm"` in `/etc/default/grub`.
- **The text is in a different font**: the `.pf2` file is missing from the theme folder, or was made at another size. Redo [Set the font](#set-the-font) and run `sudo update-grub`.
- **The menu does not show at all**: set `GRUB_TIMEOUT_STYLE=menu` and `GRUB_TIMEOUT=5`, then run `sudo update-grub`. Holding **Shift** (BIOS) or tapping **Esc** (UEFI) while starting also opens it.
- **Ventoy**: this theme is for GRUB itself. Ventoy uses its own theme setup.

## Known limits

- The command line (**c**) and the entry editor (**e**) keep GRUB's own 16 console colors on black. A theme cannot change them.
- Entries have no icons.
- The theme sets one font size for every screen, so the menu looks smaller on very high resolution screens.
- Secure Boot setups that sign or lock down GRUB may ignore themes.
- The theme cannot switch between Day and Night by itself. GRUB runs before your desktop starts, and changing its theme needs administrator rights and a restart.

## Sources

- [GRUB manual: Theme file format](https://www.gnu.org/software/grub/manual/grub/html_node/Theme-file-format.html)
- [GRUB manual: Simple configuration (`GRUB_THEME`, `GRUB_TERMINAL_OUTPUT`)](https://www.gnu.org/software/grub/manual/grub/html_node/Simple-configuration.html)
- [grub-mkfont manual page](https://manpages.debian.org/trixie/grub-common/grub-mkfont.1.en.html)
- Layout adapted from [Catppuccin for GRUB](https://github.com/catppuccin/grub) ([MIT License](https://github.com/catppuccin/grub/blob/main/LICENSE), Copyright (c) 2021 Catppuccin). Its license notice is at the top of `theme.txt`.
- [FiraCode Nerd Font](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts/FiraCode), SIL Open Font License 1.1
