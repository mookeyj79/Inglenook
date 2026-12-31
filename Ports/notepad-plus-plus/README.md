# Inglenook for Notepad++

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Notepad++ 8.9.9.1 on Windows Server 2025\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

The port is two Style Configurator themes. They color the editor: the text and its syntax colors, the margins, the selection, search highlights, and the tabs. Notepad++ keeps one theme for Light Mode and one for Dark Mode, so you can set Day for one and Night for the other.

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

- Notepad++ 8.9 or later. Check it in **?** > **About Notepad++**.
- Nothing else.

## Install

Run the commands in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Set the themes folder. This is the usual one:

   ```powershell
   $themes = "$env:APPDATA\Notepad++\themes"
   ```

   With the portable version of Notepad++, or if you chose not to use `%AppData%` when you installed it, the folder is `themes` next to `notepad++.exe`. Put its path in instead:

   ```powershell
   $themes = "<Notepad++ folder>\themes"
   ```

   If that folder is under `C:\Program Files`, you need administrator rights: right-click **PowerShell** in the Start menu, click **Run as administrator**, go back to the `Inglenook` folder with `cd`, and run this step there.

3. Create the folder, if it is not there yet:

   ```powershell
   New-Item -ItemType Directory -Force $themes
   ```

4. Copy the Day and Night themes into it:

   ```powershell
   Copy-Item "Ports/notepad-plus-plus/dist/day/Inglenook Day.xml" $themes
   Copy-Item "Ports/notepad-plus-plus/dist/night/Inglenook Night.xml" $themes
   ```

5. Close Notepad++ and open it again. Themes are read at startup.
6. Open **Settings** > **Preferences** > **Dark Mode** and pick **Light mode**. Click **Close**.
7. Open **Settings** > **Style Configurator**. In **Select theme**, pick **Inglenook Day**, then click **Save & Close**.
8. Open **Settings** > **Preferences** > **Dark Mode** and pick **Dark mode**. Click **Close**.
9. Open **Settings** > **Style Configurator**. In **Select theme**, pick **Inglenook Night**, then click **Save & Close**.

Notepad++ now remembers Inglenook Day for Light Mode and Inglenook Night for Dark Mode.

Files to use:

- Inglenook Day: `dist/day/Inglenook Day.xml`
- Inglenook Night: `dist/night/Inglenook Night.xml`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. The themes already set it, so once it is installed there is nothing to do. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

To use another font, or another size:

1. Open **Settings** > **Style Configurator**.
2. Under **Language**, pick **Global Styles**. Under **Style**, pick **Default Style**.
3. Change **Font name** and **Font size**, then click **Save & Close**.

The change applies to the theme that is selected. Do it once for each of the two themes.

## Check that it worked

Open a `.ps1` or `.py` file. In Light Mode the page is a soft, faintly green off-white; in Dark Mode it is a warm dark brown. Select a word: the selection is a soft amber, and the other places the same word appears get a soft blue-gray mark.

## Switch between Day and Night

Open **Settings** > **Preferences** > **Dark Mode** and pick **Light mode** for Day or **Dark mode** for Night. Notepad++ switches to the theme you set for that mode.

In Dark Mode, Notepad++ draws its menu bar, toolbar, and panels in its own dark tone, set under **Settings** > **Preferences** > **Dark Mode**. **Black** sits closest to Inglenook Night.

## Switch automatically

### Windows

**Follows the system by itself.**

1. Open **Settings** > **Preferences** > **Dark Mode**.
2. Pick **Follow Windows**.

## Uninstall

1. Open **Settings** > **Style Configurator**, pick **Default (stylers.xml)** in **Select theme**, and click **Save & Close**. In Dark Mode, pick **DarkModeDefault** instead.
2. Close Notepad++.
3. In PowerShell, delete the two theme files. If you used another folder in step 2 of [Install](#install), put it in the first line:

   ```powershell
   $themes = "$env:APPDATA\Notepad++\themes"
   Remove-Item "$themes\Inglenook Day.xml", "$themes\Inglenook Night.xml" -ErrorAction Ignore
   ```

## Troubleshooting

- **Inglenook is missing from Select theme**: check that the files are in the folder from step 2 of [Install](#install), then restart Notepad++. If you use the portable version, they go in the `themes` folder next to `notepad++.exe`.
- **The theme changes when you switch modes**: that is how Notepad++ works. Set the theme for each mode (steps 6 to 9 of [Install](#install)).
- **Text shows in another font**: FiraCode Nerd Font Mono is not installed. Install it, or pick another font (see Set the font).
- **A language you use has no syntax colors**: the themes color the common languages. Others show in the plain text color until you set them in **Style Configurator**.

## Known limits

- **The menu bar, toolbar, status bar, and dialogs** keep the Windows look in Light Mode, and the Notepad++ dark tone in Dark Mode. A theme cannot color them.
- **The selection and search marks** are drawn see-through over the text by Notepad++, so they look softer than the colors the theme gives them.
- **Some languages** have no syntax colors of their own: assembly, Fortran, LaTeX, Perl, R, and other less common ones show in the plain text color. The themes cover C, C++, C#, Java, JavaScript, TypeScript, Go, Rust, Python, Ruby, PHP, Lua, PowerShell, Bash, batch files, SQL, HTML, XML, CSS, JSON, YAML, TOML, INI and properties files, makefiles, diffs, and the search results panel.
- **Selected text** keeps its syntax colors. Notepad++ ignores a theme's color for selected text unless you turn that on yourself.
- **Your own language definitions** (User Defined Languages) keep their own colors.

## Sources

- [Themes](https://npp-user-manual.org/docs/themes/), Notepad++ User Manual
- [Preferences: Dark Mode](https://npp-user-manual.org/docs/preferences/#dark-mode), Notepad++ User Manual
- [Configuration Files: stylers.xml](https://npp-user-manual.org/docs/config-files/), Notepad++ User Manual
