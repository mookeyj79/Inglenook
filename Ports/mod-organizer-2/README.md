# Inglenook for Mod Organizer 2

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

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

- Mod Organizer 2, version 2.5 or later.
- Close Mod Organizer 2 before you copy the files.

## Install

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Set the `stylesheets` folder. It is next to `ModOrganizer.exe`, in the folder Mod Organizer 2 is installed in. Put that folder's path where `<Mod Organizer 2 folder>` is:

   ```powershell
   $stylesheets = "<Mod Organizer 2 folder>\stylesheets"
   ```

   To find it from Mod Organizer 2, open **Settings**, the **Theme** tab, and click **Explore...**. Then close Mod Organizer 2.

   If the folder is under `C:\Program Files`, you need administrator rights: right-click **PowerShell** in the Start menu, click **Run as administrator**, go back to the `Inglenook` folder with `cd`, and run this step there.

3. Copy the Day style, `Inglenook Day.qss`, and its folder `inglenook-day`, which holds the check marks:

   ```powershell
   Copy-Item -Recurse -Force Ports/mod-organizer-2/dist/day/stylesheets/* $stylesheets
   ```

4. Copy the Night style, `Inglenook Night.qss`, and its folder `inglenook-night`:

   ```powershell
   Copy-Item -Recurse -Force Ports/mod-organizer-2/dist/night/stylesheets/* $stylesheets
   ```

5. Start Mod Organizer 2 and open **Settings** (the wrench button on the tool bar).
6. Open the **Theme** tab.
7. In **Style**, pick **Inglenook Day** or **Inglenook Night**.
8. Click **OK**. The window changes at once.

Then set the mod list colors, which Mod Organizer 2 keeps apart from the style:

9. Show the values for your variant, one for each row of the color table. For Day:

   ```powershell
   Get-Content Ports/mod-organizer-2/dist/day/mod-list-colors.txt
   ```

   For Night:

   ```powershell
   Get-Content Ports/mod-organizer-2/dist/night/mod-list-colors.txt
   ```

10. Open **Settings**, the **Theme** tab. Under **Colors**, double-click **Is overwritten (loose files)**.
11. In the color window, type that row's value from the list into the **HTML** box.
12. Set **Alpha channel** to 255, so the color is solid.
13. Click **OK**.
14. Repeat steps 10 to 13 for every row in the list, then click **OK** in **Settings**.

Files to use:

- Inglenook Day: `dist/day/stylesheets/` and `dist/day/mod-list-colors.txt`
- Inglenook Night: `dist/night/stylesheets/` and `dist/night/mod-list-colors.txt`

Keep each `.qss` file next to its folder: the check marks are in the folder.

## Set the font

Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

Mod Organizer 2 has no font setting, so the theme sets **Ubuntu Sans** itself. Install the font and restart Mod Organizer 2. Without it, Mod Organizer 2 uses its usual font.

## Check that it worked

The window turns soft green-gray in Day or warm dark brown in Night. The selected mod has a soft amber band, and the **Run** button is amber. Select a mod that has conflicts: the mods it overwrites turn faintly green, and the mods that overwrite it turn faintly red.

## Switch between Day and Night

1. Open **Settings**, the **Theme** tab.
2. In **Style**, pick the other variant and click **OK**.
3. Set the mod list colors again with the other variant's values, as in steps 9 to 14 of [Install](#install).

## Switch automatically

### Windows

**Coming soon...**

## Uninstall

1. Open **Settings**, the **Theme** tab.
2. In **Style**, pick **None** or the style you used before.
3. Under **Colors**, click **Reset Colors**.
4. Click **OK**.
5. Close Mod Organizer 2.
6. In PowerShell, delete the styles and their folders. Use the same `stylesheets` folder as in step 2 of [Install](#install):

   ```powershell
   $stylesheets = "<Mod Organizer 2 folder>\stylesheets"
   Remove-Item "$stylesheets\Inglenook Day.qss", "$stylesheets\Inglenook Night.qss" -ErrorAction Ignore
   Remove-Item -Recurse -Force "$stylesheets\inglenook-day", "$stylesheets\inglenook-night" -ErrorAction Ignore
   ```

## Troubleshooting

- **Inglenook is not in the Style list**: the `.qss` files must sit directly in the `stylesheets` folder next to `ModOrganizer.exe`, not in a folder below it. Restart Mod Organizer 2 after copying.
- **Checked boxes are amber squares with no check mark**: the `inglenook-day` or `inglenook-night` folder is missing or has a different name. Copy it again with step 3 or 4 of [Install](#install).
- **Conflict highlights look see-through or too strong**: set **Alpha channel** to 255 for every row under **Colors**.

## Known limits

- The mod list colors are not part of the style. Set them by hand for each variant, as in the install steps, and again after **Reset Colors**.
- Separator colors are your own. Mod Organizer 2 picks black or white text for them.
- The flag icons in the mod list (conflicts, notes, endorsements), the tool bar icons, and the game's icon keep their own colors.
- The line that shows where a dragged mod will land is drawn by Mod Organizer 2 itself, as a see-through band.
- Placeholder text in empty filter boxes uses a faded text color Mod Organizer 2 picks.
- Links in mod descriptions and in some dialogs keep the usual blue.
- Plugins that bring their own windows may not follow the theme in every part.

## Sources

- [Mod Organizer 2 wiki: Settings window, Theme tab](https://github.com/ModOrganizer2/modorganizer/wiki/Settings-window)
- [Mod Organizer 2 source: how styles are found and loaded](https://github.com/ModOrganizer2/modorganizer/blob/master/src/moapplication.cpp)
- [Qt: Style Sheets reference](https://doc.qt.io/qt-6/stylesheet-reference.html)
