# Inglenook for Visual Studio Code

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** VS Code 1.148.0 on Linux Mint 22.3\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is its own small VS Code extension: `dist/day/` is **Inglenook Day** and `dist/night/` is **Inglenook Night**. Install both, then pick one or let VS Code follow your system's light or dark setting.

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

- VS Code 1.80 or later. Check it in **Help** > **About**.
- [Node.js](https://nodejs.org) (the LTS version) to package the extensions. It is only needed during install. If you cannot install Node.js, see [Install without Node.js](#install-without-nodejs).

## Install

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Package the Day extension, then come back to the `Inglenook` folder. This makes `inglenook-day.vsix`:

   ```powershell
   cd Ports/vscode/dist/day
   npx.cmd --yes "@vscode/vsce" package --out inglenook-day.vsix
   cd ../../../..
   ```

3. Package the Night extension, then come back to the `Inglenook` folder. This makes `inglenook-night.vsix`:

   ```powershell
   cd Ports/vscode/dist/night
   npx.cmd --yes "@vscode/vsce" package --out inglenook-night.vsix
   cd ../../../..
   ```

4. Install both in VS Code:

   ```powershell
   code --install-extension Ports/vscode/dist/day/inglenook-day.vsix
   code --install-extension Ports/vscode/dist/night/inglenook-night.vsix
   ```

5. Open VS Code. Press **Ctrl+K**, then **Ctrl+T** to open the color theme list. Pick **Inglenook Day** or **Inglenook Night**.

### macOS and Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Package the Day extension, then come back to the `Inglenook` folder. This makes `inglenook-day.vsix`:

   ```sh
   cd Ports/vscode/dist/day
   npx --yes @vscode/vsce package --out inglenook-day.vsix
   cd ../../../..
   ```

3. Package the Night extension, then come back to the `Inglenook` folder. This makes `inglenook-night.vsix`:

   ```sh
   cd Ports/vscode/dist/night
   npx --yes @vscode/vsce package --out inglenook-night.vsix
   cd ../../../..
   ```

4. On macOS, make sure the `code` command works in the terminal: in VS Code, press **Cmd+Shift+P**, type `shell command`, and run **Shell Command: Install 'code' command in PATH**. On Linux, skip this step.

5. Install both in VS Code:

   ```sh
   code --install-extension Ports/vscode/dist/day/inglenook-day.vsix
   code --install-extension Ports/vscode/dist/night/inglenook-night.vsix
   ```

6. Open VS Code. Press **Ctrl+K**, then **Ctrl+T** (on macOS, **Cmd+K**, then **Cmd+T**) to open the color theme list. Pick **Inglenook Day** or **Inglenook Night**.

### Install from the VS Code window

If the `code` command does not work, this replaces the step that uses it.

1. Open VS Code. Press **Ctrl+Shift+P** (**Cmd+Shift+P** on macOS), type `Extensions: Install from VSIX`, and press **Enter**.
2. Pick `Ports/vscode/dist/day/inglenook-day.vsix` and click **Install**. VS Code shows "Completed installing extension".
3. Do the same with `Ports/vscode/dist/night/inglenook-night.vsix`.

Files to use:

- Inglenook Day: `dist/day/` (`package.json`, `themes/inglenook-day-color-theme.json`, `media/`, `LICENSE`)
- Inglenook Night: `dist/night/` (`package.json`, `themes/inglenook-night-color-theme.json`, `media/`, `LICENSE`)

### Install without Node.js

Newer versions of VS Code may ignore extension folders copied by hand, so use this only if the steps above are not an option. If the themes are not in the list afterwards, use the steps above instead.

#### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close every VS Code window.
3. Copy both extensions into VS Code's extensions folder:

   ```powershell
   New-Item -ItemType Directory -Force ~/.vscode/extensions/inglenook.inglenook-day, ~/.vscode/extensions/inglenook.inglenook-night
   Copy-Item -Recurse -Force Ports/vscode/dist/day/* ~/.vscode/extensions/inglenook.inglenook-day
   Copy-Item -Recurse -Force Ports/vscode/dist/night/* ~/.vscode/extensions/inglenook.inglenook-night
   ```

4. Open VS Code. Press **Ctrl+K**, then **Ctrl+T**, and pick **Inglenook Day** or **Inglenook Night**.

#### macOS and Linux

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Close every VS Code window.
3. Copy both extensions into VS Code's extensions folder:

   ```sh
   mkdir -p ~/.vscode/extensions/inglenook.inglenook-day ~/.vscode/extensions/inglenook.inglenook-night
   cp -R Ports/vscode/dist/day/. ~/.vscode/extensions/inglenook.inglenook-day/
   cp -R Ports/vscode/dist/night/. ~/.vscode/extensions/inglenook.inglenook-night/
   ```

4. Open VS Code. Press **Ctrl+K**, then **Ctrl+T** (on macOS, **Cmd+K**, then **Cmd+T**), and pick **Inglenook Day** or **Inglenook Night**.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

VS Code sets the editor and the terminal font separately. Both take FiraCode Nerd Font Mono, which has the icons of shell prompts and file listings.

1. Press **Ctrl+Shift+P**, type `Preferences: Open User Settings (JSON)`, and press **Enter**.
2. Paste these lines inside the outer braces. If other lines follow them, add a comma after the last one:

   ```json
   "editor.fontFamily": "'FiraCode Nerd Font Mono'",
   "terminal.integrated.fontFamily": "'FiraCode Nerd Font Mono'"
   ```

3. Save. The editor and the terminal switch font right away.

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. The side bar and the frame around the editor are a shade deeper than the editor. Select some code: the selection is a soft amber tint and the code keeps its colors.

## Switch between Day and Night

To switch by hand, press **Ctrl+K**, then **Ctrl+T**, and pick the other variant.

## Switch automatically

### Windows and macOS

**Follows the system by itself.**

1. Open your user `settings.json` (step 1 of [Set the font](#set-the-font)).
2. Paste these lines inside the outer braces. If other lines follow them, add a comma after the last one:

   ```json
   "window.autoDetectColorScheme": true,
   "workbench.preferredLightColorTheme": "Inglenook Day",
   "workbench.preferredDarkColorTheme": "Inglenook Night"
   ```

3. Save. VS Code now switches when you change Windows **Settings** > **Personalization** > **Colors** > **Choose your mode**, or macOS **System Settings** > **Appearance**.

### Linux

**Coming soon...**

## Uninstall

1. Press **Ctrl+K**, then **Ctrl+T**, and pick another theme, such as **Light Modern** or **Dark Modern**.
2. Uninstall both extensions. In a terminal, on any system:

   ```sh
   code --uninstall-extension inglenook.inglenook-day
   code --uninstall-extension inglenook.inglenook-night
   ```

   Or open the Extensions view with **Ctrl+Shift+X**, search for `@installed Inglenook`, click the gear on each one, and choose **Uninstall**.
3. Remove the `window.autoDetectColorScheme`, `workbench.preferredLightColorTheme`, `workbench.preferredDarkColorTheme`, and font lines from `settings.json` if you added them.

If you used the folder install, close VS Code and delete the two folders instead of step 2. On Windows, in PowerShell:

```powershell
Remove-Item -Recurse -Force ~/.vscode/extensions/inglenook.inglenook-day, ~/.vscode/extensions/inglenook.inglenook-night -ErrorAction Ignore
```

On macOS and Linux:

```sh
rm -rf ~/.vscode/extensions/inglenook.inglenook-day ~/.vscode/extensions/inglenook.inglenook-night
```

## Troubleshooting

- **`npx` or `npx.cmd` is not recognized**: Node.js is not installed or the terminal was opened before installing it. Install Node.js LTS and open a new terminal.
- **`vsce` stops and asks a question**: answer `y`. It may ask about a missing README in the extension folder.
- **Inglenook is not in the theme list**: reload with **Ctrl+Shift+P** > `Developer: Reload Window`. If you used the folder install, package and install the extensions as in [Install](#install) instead.
- **Terminal colors look a little off**: VS Code adjusts terminal text it thinks is hard to read. Set `"terminal.integrated.minimumContrastRatio": 1` to show Inglenook's colors as they are.
- **The title bar is the system default**: set `"window.titleBarStyle": "custom"`. On Windows this is the default.
- **Some colors look like VS Code's own theme**: a setting in `workbench.colorCustomizations` or `editor.tokenColorCustomizations` overrides Inglenook. Remove it, or check for another theme extension forcing colors.

## Known limits

- **Selected text keeps its syntax colors.** The selection is a soft tint, not a solid block with plain text.
- **Overlapping highlights hide each other.** Where a search match, a highlighted word, or the current line meets the selection, the one on top covers the one below instead of blending with it.
- **Changed characters inside a diff line** get a thin outline, not a stronger highlight.
- **Rainbow brackets are off.** All brackets are the same quiet color. To turn bracket colors off entirely, set `"editor.bracketPairColorization.enabled": false`.
- **Buttons do not change color on hover.**
- **Shadows** under popups and menus are VS Code's default shadow.
- **Some newer or rarely seen parts**, such as the notebook editor, chat, and the welcome page, use VS Code's own Light Modern or Dark Modern colors.

## Sources

- [Color Theme guide](https://code.visualstudio.com/api/extension-guides/color-theme): theme file, `colors`, `tokenColors`, semantic highlighting
- [Theme Color reference](https://code.visualstudio.com/api/references/theme-color): every workbench color key
- [Contribution points](https://code.visualstudio.com/api/references/contribution-points#contributes.themes): `contributes.themes`, `label`, `uiTheme`, `path`
- [Publishing extensions](https://code.visualstudio.com/api/working-with-extensions/publishing-extension): `vsce package`, required `publisher` and `engines`
- [Extension Marketplace](https://code.visualstudio.com/docs/configure/extensions/extension-marketplace): **Install from VSIX**, `code --install-extension`, extensions folder per OS
- [Themes](https://code.visualstudio.com/docs/configure/themes): **Ctrl+K Ctrl+T**, following the OS color scheme
