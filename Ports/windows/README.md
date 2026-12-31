# Inglenook for Windows

**Tier:** 3 Minimal\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

This port is a Windows theme file. It sets three things that Windows itself lets a theme set: the accent color, light or dark mode, and the wallpaper. Windows draws everything else (the taskbar, Start, Settings, File Explorer) in its own light and dark grays. See [Known limits](#known-limits).

For the terminal, use the [Windows Terminal](../windows-terminal/README.md) port as well.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- Windows 11, or Windows 10 version 1903 or later.
- Nothing to install. The theme does not change any system files.

## Install

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create a folder for the theme:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook"
   ```

3. Copy the two wallpapers into it. They must stay there: the theme files point to them.

   ```powershell
   Copy-Item wallpapers/cabin-seating.jpg "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook"
   Copy-Item wallpapers/mission-fireplace.jpg "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook"
   ```

4. Copy the Day and Night themes into the same folder:

   ```powershell
   Copy-Item Ports/windows/dist/day/inglenook-day.theme "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook"
   Copy-Item Ports/windows/dist/night/inglenook-night.theme "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook"
   ```

5. Apply the variant you want. Windows changes at once and opens **Settings** > **Personalization** > **Themes**. For Day:

   ```powershell
   Invoke-Item "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook\inglenook-day.theme"
   ```

   For Night:

   ```powershell
   Invoke-Item "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook\inglenook-night.theme"
   ```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.theme`, with `wallpapers/cabin-seating.jpg`
- Inglenook Night: `dist/night/inglenook-night.theme`, with `wallpapers/mission-fireplace.jpg`

## Check that it worked

The wallpaper is a sunlit cabin (Day) or a fireplace (Night). In **Settings** > **Personalization** > **Colors**, the mode is Light (Day) or Dark (Night), and the accent color is a warm amber. Switches that are on in Settings are amber too.

## Switch between Day and Night

1. Open **Settings** > **Personalization** > **Themes**.
2. Click **Inglenook Day** or **Inglenook Night**.

You can also switch from PowerShell. For Day:

```powershell
Invoke-Item "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook\inglenook-day.theme"
```

For Night:

```powershell
Invoke-Item "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook\inglenook-night.theme"
```

## Switch automatically

### Windows

**Coming soon...**

## Make it see-through (optional)

The theme is solid. Windows has its own **Transparency effects** switch in **Settings** > **Personalization** > **Colors**, which blurs the taskbar and Start. It is up to you.

## Uninstall

1. Open **Settings** > **Personalization** > **Themes**.
2. Click **Windows (light)** or **Windows (dark)** to go back to a Windows theme.
3. Right-click **Inglenook Day** and click **Delete**. Do the same for **Inglenook Night**.
4. In PowerShell, delete the theme's folder and the wallpapers in it:

   ```powershell
   Remove-Item -Recurse -Force "$env:LOCALAPPDATA\Microsoft\Windows\Themes\Inglenook" -ErrorAction Ignore
   ```

## Troubleshooting

- **The desktop is black or a plain color after applying**: the wallpaper is not where the theme looks for it. Check that both `.jpg` files are in `%LOCALAPPDATA%\Microsoft\Windows\Themes\Inglenook` (step 3 of [Install](#install)), then apply the theme again.
- **The mode stays light (or dark)**: set it by hand in **Settings** > **Personalization** > **Colors** > **Choose your mode**: **Light** for Day, **Dark** for Night.
- **The accent color is not amber**: in **Settings** > **Personalization** > **Colors** > **Accent color**, choose **Manual**, then apply the theme again.
- **Nothing changes**: on a work or school PC, an administrator may lock the personalization settings.

## Known limits

- **Only the accent, the mode, and the wallpaper change.** The taskbar, Start, Settings, File Explorer, and menus keep Windows' own light or dark grays. Changing those needs a tool that patches Windows system files, which this theme does not do.
- **The accent color shifts a little.** Windows makes its own lighter and darker shades of the accent: in dark mode, links and switches use a lighter shade.
- **Old Control Panel windows and dialogs** stay light in dark mode. That is how Windows draws them.
- **No warning or error colors.** Windows keeps its own colors for those.
- **The font of Windows' own menus and windows** stays the same. Windows has no setting for it.

## Sources

- [Theme File Format](https://learn.microsoft.com/windows/win32/controls/themesfileformat-overview)
- [Personalize your Colors in Windows](https://support.microsoft.com/windows/change-colors-in-windows-d26ef4d6-819a-581c-1581-493cfcc005fe)
