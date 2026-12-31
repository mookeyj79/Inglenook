# Inglenook for Neovim

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Neovim 0.12.6 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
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
- [Make it see-through (optional)](#make-it-see-through-optional)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- Neovim 0.10 or later.
- A terminal that shows 24-bit color, such as Windows Terminal, GNOME Terminal, iTerm2, or kitty.

## Install

One colorscheme holds both variants. It shows Inglenook Day when Neovim's `background` option is `light` and Inglenook Night when it is `dark`.

The files go in Neovim's config folder: `~/.config/nvim` on Linux and macOS, `~\AppData\Local\nvim` on Windows. To check yours, run `:echo stdpath('config')` in Neovim. If it says something else, use that folder in the commands below.

### Linux and macOS

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folders for the theme, if they are not there yet:

   ```sh
   mkdir -p ~/.config/nvim/colors ~/.config/nvim/lua/inglenook
   ```

3. Copy the colorscheme:

   ```sh
   cp Ports/neovim/dist/day/colors/inglenook.lua ~/.config/nvim/colors/
   ```

4. Copy both variants:

   ```sh
   cp Ports/neovim/dist/day/lua/inglenook/day.lua Ports/neovim/dist/night/lua/inglenook/night.lua ~/.config/nvim/lua/inglenook/
   ```

5. Turn it on. This adds one line to the end of your config, unless it is already there. If you use `init.lua`, or have no config yet:

   ```sh
   grep -qsxF "vim.cmd.colorscheme('inglenook')" ~/.config/nvim/init.lua || printf '\n%s\n' "vim.cmd.colorscheme('inglenook')" >> ~/.config/nvim/init.lua
   ```

   If you use `init.vim` instead:

   ```sh
   grep -qsxF "colorscheme inglenook" ~/.config/nvim/init.vim || printf '\n%s\n' "colorscheme inglenook" >> ~/.config/nvim/init.vim
   ```

6. Restart Neovim.

### Windows

Run these in PowerShell.

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Create the folders for the theme, if they are not there yet:

   ```powershell
   New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\nvim\colors", "$env:LOCALAPPDATA\nvim\lua\inglenook"
   ```

3. Copy the colorscheme:

   ```powershell
   Copy-Item Ports\neovim\dist\day\colors\inglenook.lua "$env:LOCALAPPDATA\nvim\colors"
   ```

4. Copy both variants:

   ```powershell
   Copy-Item Ports\neovim\dist\day\lua\inglenook\day.lua, Ports\neovim\dist\night\lua\inglenook\night.lua "$env:LOCALAPPDATA\nvim\lua\inglenook"
   ```

5. Turn it on. This adds one line to the end of your config, unless it is already there. If you use `init.lua`, or have no config yet:

   ```powershell
   $init = "$env:LOCALAPPDATA\nvim\init.lua"
   if (-not (Test-Path $init)) { New-Item -ItemType File $init }
   if (-not (Select-String -Path $init -SimpleMatch "vim.cmd.colorscheme('inglenook')" -Quiet)) { Add-Content $init '', "vim.cmd.colorscheme('inglenook')" }
   ```

   If you use `init.vim` instead:

   ```powershell
   $init = "$env:LOCALAPPDATA\nvim\init.vim"
   if (-not (Test-Path $init)) { New-Item -ItemType File $init }
   if (-not (Select-String -Path $init -SimpleMatch "colorscheme inglenook" -Quiet)) { Add-Content $init '', "colorscheme inglenook" }
   ```

6. Restart Neovim.

Files to use:

- Both variants: `dist/day/colors/inglenook.lua` (the same file is in `dist/night/`)
- Inglenook Day: `dist/day/lua/inglenook/day.lua`
- Inglenook Night: `dist/night/lua/inglenook/night.lua`

If you only want one variant, copy only its file in step 4. Neovim then always shows that variant.

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. In a terminal, Neovim uses the terminal's font: set **FiraCode Nerd Font Mono** in your terminal's settings. For GNOME Terminal, see [Inglenook for GNOME Terminal](../gnome-terminal/README.md).
2. In a Neovim GUI such as Neovide, add `vim.o.guifont = 'FiraCode Nerd Font Mono:h11'` to `init.lua`.

## Check that it worked

Run `:colorscheme`. Neovim prints `inglenook`, and the background turns soft green-gray (Day) or warm dark brown (Night).

## Switch between Day and Night

1. Run `:set background=dark` for Inglenook Night, or `:set background=light` for Inglenook Day. The colors change at once.
2. To always start in one variant, open `init.lua` and add a line above the `colorscheme` line. Its place matters, so paste it by hand. On Linux and macOS:

   ```sh
   nano ~/.config/nvim/init.lua
   ```

   On Windows:

   ```powershell
   notepad "$env:LOCALAPPDATA\nvim\init.lua"
   ```

   The line for Day:

   ```lua
   vim.o.background = 'light'
   ```

   The line for Night:

   ```lua
   vim.o.background = 'dark'
   ```

## Switch automatically

### Windows, macOS and Linux

**Follows your terminal.** Neovim reads the terminal's background color when it starts, and picks Day or Night to match. When your terminal switches, reopen Neovim. This works as long as you have not set `background` yourself.

## Make it see-through (optional)

Neovim has no transparency of its own. Some terminals do: Windows Terminal (**Settings** > your profile > **Appearance** > **Background opacity**) and GNOME Terminal (**Preferences** > your profile > **Colors** > **Use transparent background**). The theme itself stays solid.

## Uninstall

1. Delete the theme files. On Linux and macOS:

   ```sh
   rm -f ~/.config/nvim/colors/inglenook.lua
   rm -rf ~/.config/nvim/lua/inglenook
   ```

   On Windows:

   ```powershell
   if (Test-Path "$env:LOCALAPPDATA\nvim\colors\inglenook.lua") { Remove-Item -Recurse "$env:LOCALAPPDATA\nvim\colors\inglenook.lua" }
   if (Test-Path "$env:LOCALAPPDATA\nvim\lua\inglenook") { Remove-Item -Recurse "$env:LOCALAPPDATA\nvim\lua\inglenook" }
   ```

2. Open your config, remove the `colorscheme` line for Inglenook, and save. If you use `init.vim`, open that instead. On Linux and macOS:

   ```sh
   nano ~/.config/nvim/init.lua
   ```

   On Windows:

   ```powershell
   notepad "$env:LOCALAPPDATA\nvim\init.lua"
   ```

3. Restart Neovim.

## Troubleshooting

- **`E185: Cannot find color scheme 'inglenook'`**: `colors/inglenook.lua` is not in the config folder that `:echo stdpath('config')` shows. Check the folder name is `colors`.
- **`inglenook: neither lua/inglenook/day.lua nor night.lua is installed`**: copy the files from step 4 into `lua/inglenook`, not into `lua`.
- **The colors look wrong or too bright**: your terminal does not show 24-bit color. Run `:set termguicolors?`; if it says `notermguicolors`, add `vim.o.termguicolors = true` to `init.lua`, or use a terminal that supports 24-bit color.
- **Neovim shows the wrong variant**: Neovim could not read your terminal's background. Set `background` in `init.lua` as in "Switch between Day and Night".

## Known limits

- Colors need a terminal with 24-bit color. In a terminal limited to 256 or 16 colors, Neovim falls back to its own default colors.
- Plugins that set their own colors instead of using Neovim's standard highlight groups keep their own colors.

## Sources

- [Neovim: `:colorscheme`](https://neovim.io/doc/user/syntax.html#%3Acolorscheme)
- [Neovim: highlight groups](https://neovim.io/doc/user/syntax.html#highlight-groups), [Tree-sitter highlight groups](https://neovim.io/doc/user/treesitter.html#treesitter-highlight-groups), [diagnostic highlights](https://neovim.io/doc/user/diagnostic.html#diagnostic-highlights)
- [Neovim: `'background'`](https://neovim.io/doc/user/options.html#'background') and [`'termguicolors'`](https://neovim.io/doc/user/options.html#'termguicolors')
- [Neovim: config folder locations](https://neovim.io/doc/user/starting.html#base-directories)
