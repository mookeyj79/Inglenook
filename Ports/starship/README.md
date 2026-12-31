# Inglenook for Starship

**Tier:** 1 Full\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Starship 1.27.0 on Linux Mint 22.3, in GNOME Terminal 3.52.0\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

The port is a whole `starship.toml`: a two-line prompt with colored segments for your system and user name, the folder, Git, the tools in the folder (Node, Python, Rust, Kubernetes and others), and the time, then the `❯` arrow on the next line. Its colors are a Starship palette at the end of the file.

Each variant has three files:

- `starship.toml` is the prompt.
- `starship.sh` (Bash and Zsh) or `starship.ps1` (PowerShell) points Starship at it, by setting `STARSHIP_CONFIG` to `~/.config/inglenook/starship.toml`.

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

- Starship 1.11 or later (palettes came in 1.11). Check with `starship --version`.
- Starship already set up in your shell. If not, follow the [Starship install guide](https://starship.rs/guide/) first.
- A terminal that shows 24-bit color, such as Windows Terminal or GNOME Terminal. For the full look, theme the terminal with Inglenook too, in the same variant.
- A Nerd Font in the terminal. See [Set the font](#set-the-font).

## Install

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy your variant's two files into `~/.config/inglenook/`.

   For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/starship/dist/day/starship.toml ~/.config/inglenook/starship.toml
   cp Ports/starship/dist/day/starship.sh ~/.config/inglenook/starship.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/starship/dist/night/starship.toml ~/.config/inglenook/starship.toml
   cp Ports/starship/dist/night/starship.sh ~/.config/inglenook/starship.sh
   ```

3. Load it from your shell's startup file. This adds the line once, at the end.

   For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/starship.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/starship.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/starship.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/starship.sh' >> ~/.bashrc
   ```

4. Open a new terminal. The prompt shows the colored segments.

### PowerShell (Windows, macOS, Linux)

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Copy your variant's two files into `~/.config/inglenook/`.

   For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/starship/dist/day/starship.toml ~/.config/inglenook/starship.toml
   Copy-Item Ports/starship/dist/day/starship.ps1 ~/.config/inglenook/starship.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/starship/dist/night/starship.toml ~/.config/inglenook/starship.toml
   Copy-Item Ports/starship/dist/night/starship.ps1 ~/.config/inglenook/starship.ps1
   ```

3. Load it from your PowerShell profile. This creates the profile if you have none, and adds the line once, at the end:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/starship.ps1' -Quiet)) { Add-Content $PROFILE "`n. ~/.config/inglenook/starship.ps1" }
   ```

4. Open a new PowerShell window. The prompt shows the colored segments.

### Setting the variable another way

Set `STARSHIP_CONFIG` to the full path of the saved `starship.toml`. Or skip the variable and save `starship.toml` as `~/.config/starship.toml`, the file Starship reads by default. If you already have a file there, save a copy of it first.

### Keeping your own prompt

To keep your own `starship.toml` and only take the colors, add two things from the Inglenook files to yours. The commands use `~/.config/starship.toml`, so change that path if your file is somewhere else. Run them in the `Inglenook` folder from step 1.

1. Add the Day and Night color tables to the end of your file. Each is added once.

   Zsh or Bash:

   ```sh
   for v in day night; do
     grep -qF "[palettes.inglenook-$v]" ~/.config/starship.toml ||
       { echo; sed -n '/^\[palettes\./,$p' "Ports/starship/dist/$v/starship.toml"; } >> ~/.config/starship.toml
   done
   ```

   PowerShell:

   ```powershell
   foreach ($v in 'day', 'night') {
       if (-not (Select-String -Path ~/.config/starship.toml -SimpleMatch "[palettes.inglenook-$v]" -Quiet)) {
           $table = (Get-Content -Raw "Ports/starship/dist/$v/starship.toml") -replace '(?s)^.*(?=\[palettes\.)', ''
           Add-Content ~/.config/starship.toml "`n$table"
       }
   }
   ```

2. Open your `starship.toml` and paste one of these lines near the top, above every `[section]`. If your file already has a `palette = ` line, replace it. To switch later, change this line.

   For Day:

   ```toml
   palette = "inglenook-day"
   ```

   For Night:

   ```toml
   palette = "inglenook-night"
   ```

Starship's color names (`red`, `green`, `blue` and the rest) then use Inglenook's colors, and you can also use the names in the table, such as `fg:success` or `bg:oxblood`, in your own styles.

Files to use:

- Inglenook Day: `dist/day/starship.toml`, `dist/day/starship.sh`, `dist/day/starship.ps1`
- Inglenook Night: `dist/night/starship.toml`, `dist/night/starship.sh`, `dist/night/starship.ps1`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

Starship draws in your terminal's font, and the prompt's segment edges and icons need a Nerd Font.

1. Open your terminal's font setting (Windows Terminal: **Settings**, your profile, **Appearance**, **Font face**; GNOME Terminal: **Preferences**, your profile, **Custom font**).
2. Pick **FiraCode Nerd Font Mono**.

## Check that it worked

1. Run `starship print-config palette`. It prints `palette = "inglenook-day"` (or `"inglenook-night"`).
2. Open a Git folder. The prompt starts with a deep red-brown segment for your system and user name, then a green-blue one for the folder and a blue-gray one for Git. The `❯` arrow is green.
3. Run a command that fails, such as `git nope`. The arrow turns red.

## Switch between Day and Night

1. Go to the `Inglenook` folder you cloned, and copy the other variant's prompt over the one you have. These commands work in Zsh, Bash and PowerShell.

   To Day:

   ```sh
   cp Ports/starship/dist/day/starship.toml ~/.config/inglenook/starship.toml
   ```

   To Night:

   ```sh
   cp Ports/starship/dist/night/starship.toml ~/.config/inglenook/starship.toml
   ```

2. Open a new terminal tab.

Switch your terminal's color scheme at the same time, so the prompt matches the background behind it.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

### Zsh or Bash

1. Remove the theme's line from your shell's startup file. The command saves a copy of the file first, ending in `.inglenook-bak`.

   For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/starship.sh' ~/.zshrc.inglenook-bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook-bak &&
     grep -vxF 'source ~/.config/inglenook/starship.sh' ~/.bashrc.inglenook-bak > ~/.bashrc
   ```

2. Delete the theme files:

   ```sh
   rm -f ~/.config/inglenook/starship.toml ~/.config/inglenook/starship.sh
   ```

3. Open a new terminal. Starship is back to `~/.config/starship.toml`, or to its default prompt if that file does not exist.

### PowerShell

1. Remove the theme's line from your profile. The command saves a copy of your profile first, ending in `.inglenook-bak`.

   ```powershell
   if (Test-Path $PROFILE) {
       Copy-Item $PROFILE "$PROFILE.inglenook-bak"
       Get-Content "$PROFILE.inglenook-bak" | Where-Object { $_ -ne '. ~/.config/inglenook/starship.ps1' } | Set-Content -Encoding UTF8 $PROFILE
   }
   ```

2. Delete the theme files:

   ```powershell
   Remove-Item ~/.config/inglenook/starship.toml, ~/.config/inglenook/starship.ps1 -ErrorAction Ignore
   ```

3. Open a new PowerShell window. Starship is back to `~/.config/starship.toml`, or to its default prompt if that file does not exist.

### If you only took the colors

Open your own `starship.toml` and delete the `palette = ` line and the two `[palettes.inglenook-...]` tables.

## Troubleshooting

- **The prompt did not change**: run `echo $STARSHIP_CONFIG` (PowerShell: `$env:STARSHIP_CONFIG`). It should end in `.config/inglenook/starship.toml`. If it shows another file, something later in your profile sets it again: move the source line to the end.
- **Starship logs `Could not find color palette`**: the `[palettes.inglenook-...]` table is missing, or its name differs from the `palette = ` line.
- **Boxes or question marks instead of the segment edges and icons**: set your terminal font to FiraCode Nerd Font Mono.
- **The colors look wrong or too bright**: your terminal may not show 24-bit color. On Windows, use Windows Terminal rather than the old console window.
- **The prompt is hard to read in Day**: the terminal is still on a dark scheme. Switch the terminal to Inglenook Day too.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- Starship draws only the prompt. The background behind it is your terminal's, so use it with an Inglenook terminal theme.
- Starship modules that are not in this prompt keep their own colors if you add them, recolored to Inglenook's red, green, blue and the others.

## Sources

- [Starship configuration](https://starship.rs/config/): config file location, `STARSHIP_CONFIG`, `palette` and `palettes`, the modules in this prompt
- [Starship advanced configuration](https://starship.rs/advanced-config/): style strings and palettes
- [Starship changelog](https://github.com/starship/starship/blob/master/CHANGELOG.md): palettes added in 1.11.0
