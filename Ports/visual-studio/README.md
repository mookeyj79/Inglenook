# Inglenook for Visual Studio

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Not tested yet\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

This is the Windows IDE, Visual Studio 2022 or 2026. For Visual Studio Code, see [Inglenook for Visual Studio Code](../vscode/README.md).

Each variant is its own small Visual Studio extension, shipped as source: `dist/day/` is **Inglenook Day** and `dist/night/` is **Inglenook Night**. You build each one into a `.vsix` file once, then install it. The theme colors the whole IDE: menus, tool windows, tabs, the status bar, dialogs, and the code editor.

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

- Visual Studio 2022 (17.0 or later) or Visual Studio 2026, Community, Professional, or Enterprise.
- The **Visual Studio extension development** workload, to build the extensions:
  1. Open **Visual Studio Installer** from the Start menu.
  2. Next to your Visual Studio, click **Modify**.
  3. On the **Workloads** tab, check **Visual Studio extension development**, then click **Modify**.

## Install

Run the commands in **Developer PowerShell for VS**, which has the build tools. Open it from the Start menu.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy the Day extension's files to a folder of your own. Building adds `bin` and `obj` folders next to them, so this keeps those out of the repo:

   ```powershell
   New-Item -ItemType Directory -Force "$HOME\Themes\inglenook-day"
   Copy-Item -Recurse -Force Ports/visual-studio/dist/day/* "$HOME\Themes\inglenook-day"
   ```

3. Copy the Night extension's files to a folder of your own. Building adds `bin` and `obj` folders next to them, so this keeps those out of the repo:

   ```powershell
   New-Item -ItemType Directory -Force "$HOME\Themes\inglenook-night"
   Copy-Item -Recurse -Force Ports/visual-studio/dist/night/* "$HOME\Themes\inglenook-night"
   ```

4. Build the Day extension. The first build downloads one NuGet package, so it needs an internet connection. When it finishes, it says "Build succeeded":

   ```powershell
   msbuild -restore -p:Configuration=Release "$HOME\Themes\inglenook-day\inglenook-day.csproj"
   ```

5. Build the Night extension:

   ```powershell
   msbuild -restore -p:Configuration=Release "$HOME\Themes\inglenook-night\inglenook-night.csproj"
   ```

6. Close every Visual Studio window.
7. Install the Day extension. This opens the VSIX Installer. Follow its steps, then close it when it says the install is complete:

   ```powershell
   Invoke-Item "$HOME\Themes\inglenook-day\bin\Release\inglenook-day.vsix"
   ```

8. Install the Night extension the same way:

   ```powershell
   Invoke-Item "$HOME\Themes\inglenook-night\bin\Release\inglenook-night.vsix"
   ```

9. Open Visual Studio. Choose **Tools** > **Theme** > **Inglenook Day** or **Inglenook Night**.

### Build in Visual Studio instead

This replaces steps 4 and 5.

1. In Visual Studio, choose **File** > **Open** > **Project/Solution** and open `inglenook-day.csproj` in the `Themes\inglenook-day` folder of your user folder.
2. In the toolbar, set the configuration to **Release**.
3. Choose **Build** > **Build Solution**. When it finishes, the Output window says "Build succeeded".
4. Do the same for Night with `inglenook-night.csproj` in `Themes\inglenook-night`.
5. Continue with step 6 above.

Files to use:

- Inglenook Day: `dist/day/` (`inglenook-day.vstheme`, `inglenook-day.csproj`, `source.extension.vsixmanifest`, `Properties/AssemblyInfo.cs`, `LICENSE`, `LICENSE-catppuccin`)
- Inglenook Night: `dist/night/` (`inglenook-night.vstheme`, `inglenook-night.csproj`, `source.extension.vsixmanifest`, `Properties/AssemblyInfo.cs`, `LICENSE`, `LICENSE-catppuccin`)

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Choose **Tools** > **Options**, then **Environment** > **Fonts and Colors**.
2. Under **Show settings for**, pick **Text Editor**.
3. Under **Font**, pick **FiraCode Nerd Font Mono**, then click **OK** if the page has one.

## Check that it worked

The title bar, menus, and tool windows turn to the theme's warm neutrals, and in a code file, keywords, strings, and types each take their own soft color. The selected tab and the caret glow amber.

## Switch between Day and Night

1. Choose **Tools** > **Theme**.
2. Pick **Inglenook Day** or **Inglenook Night**.

## Switch automatically

### Windows

**Coming soon...**

## Uninstall

1. Choose **Tools** > **Theme** and pick one of Visual Studio's own themes, such as **Dark** or **Light**.
2. Choose **Extensions** > **Manage Extensions**, then open the **Installed** list.
3. Find **Inglenook Day**, click **Uninstall**, and do the same for **Inglenook Night**.
4. Close Visual Studio. The changes run when it closes; follow the installer's steps if it asks.
5. In PowerShell, delete the folders you built the extensions in:

   ```powershell
   Remove-Item -Recurse -Force "$HOME\Themes\inglenook-day", "$HOME\Themes\inglenook-night" -ErrorAction Ignore
   ```

## Troubleshooting

- **The theme is not in Tools > Theme**: close every Visual Studio window and open it again. If it is still missing, check **Extensions** > **Manage Extensions** > **Installed**: the extension may be disabled there.
- **The build says the project type is not supported**: the **Visual Studio extension development** workload is missing. See [Before you start](#before-you-start).
- **Some code colors stay the same after switching themes**: colors you changed by hand in **Tools** > **Options** > **Environment** > **Fonts and Colors** win over any theme. In that page, pick **Text Editor** and click **Use Defaults**.

## Known limits

- Parts of Visual Studio that the theme does not name keep the colors of Visual Studio's own Light theme (Day) or Dark theme (Night). Most of these are tools you open rarely, such as the profilers, designers, and some Azure and database windows.
- Breakpoints and the current line while debugging use a soft tint behind the code, so their markers in the margin are paler than Visual Studio's own.
- Rainbow braces from extensions are all one color, the same as other punctuation.

## Sources

- [VSIX Color Compiler](https://learn.microsoft.com/visualstudio/extensibility/internals/vsix-color-compiler): the theme file format and the built-in theme IDs
- [Modernize Visual Studio theme colors](https://learn.microsoft.com/visualstudio/extensibility/migration/modernize-theme-colors): the Visual Studio 2026 color set and fallback themes
- [Customize your Visual Studio IDE settings](https://learn.microsoft.com/visualstudio/ide/personalizing-the-visual-studio-ide): choosing a theme and the font
- [Find and manage extension packages](https://learn.microsoft.com/visualstudio/ide/finding-and-using-visual-studio-extensions): installing a `.vsix` and uninstalling it
- The extension project and the list of themed colors are adapted from [Catppuccin for Visual Studio](https://github.com/catppuccin/visual-studio), [MIT License](https://github.com/catppuccin/visual-studio/blob/main/LICENSE), Copyright (c) 2021 Catppuccin. Every color is Inglenook's own. Its license notice ships in each extension as `LICENSE-catppuccin`.
