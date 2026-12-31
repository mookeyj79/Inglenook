# Inglenook for Docker build output

**Tier:** 3 Minimal\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** Docker 29.10.1 (buildx 0.39.1) on Linux\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

This themes the step list that `docker build` (and `docker buildx build`, `docker compose build`) draws while it builds: finished steps, canceled steps, and the step that failed.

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

- Docker with BuildKit, which every `docker build` uses since Docker 23. Check with `docker buildx version`. Docker Desktop on Windows and macOS has it.
- Your terminal set to Inglenook in the same variant, such as [GNOME Terminal](../gnome-terminal/README.md). Docker only picks from the terminal's 16 colors, so the terminal decides how they look.

## Install

Docker reads these colors from one environment variable, `BUILDKIT_COLORS`. The theme is a file that sets it, which your shell loads when it starts.

### Zsh or Bash (Linux, macOS, WSL)

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` and copy the file for your variant into it. For Day:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/docker/dist/day/docker.sh ~/.config/inglenook/docker.sh
   ```

   For Night:

   ```sh
   mkdir -p ~/.config/inglenook
   cp Ports/docker/dist/night/docker.sh ~/.config/inglenook/docker.sh
   ```

3. Load it when your shell starts. This adds one line to the end of your startup file, unless the line is already there. For Zsh:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/docker.sh' ~/.zshrc || printf '\n%s\n' 'source ~/.config/inglenook/docker.sh' >> ~/.zshrc
   ```

   For Bash:

   ```sh
   grep -qsxF 'source ~/.config/inglenook/docker.sh' ~/.bashrc || printf '\n%s\n' 'source ~/.config/inglenook/docker.sh' >> ~/.bashrc
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Get the theme files:

   ```powershell
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Make the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`) and copy the file for your variant into it. For Day:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/docker/dist/day/docker.ps1 ~/.config/inglenook/docker.ps1
   ```

   For Night:

   ```powershell
   New-Item -ItemType Directory -Force ~/.config/inglenook
   Copy-Item Ports/docker/dist/night/docker.ps1 ~/.config/inglenook/docker.ps1
   ```

3. Load it when PowerShell starts. This creates your profile if you have none, and adds one line to the end of it, unless the line is already there:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Force $PROFILE }
   if (-not (Select-String -Path $PROFILE -SimpleMatch 'inglenook/docker.ps1' -Quiet)) { Add-Content $PROFILE '', '. ~/.config/inglenook/docker.ps1' }
   ```

4. Open a new PowerShell window.

### Setting the variable another way

To set it yourself (Windows system variables, a dotfiles manager), use this value. It is the same for Inglenook Day and Inglenook Night, because the terminal supplies the colors.

```sh
BUILDKIT_COLORS='run=green:cancel=yellow:warning=yellow:error=red'
```

## Set the font

Docker draws in your terminal, so it uses the terminal's font. Set [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal's settings, for example in Windows Terminal under **Settings**, your profile, **Appearance**, **Font face**, or in GNOME Terminal under **Preferences**, your profile, **Text**, **Custom font**. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Run `docker build .` in a folder with a `Dockerfile`. Each step turns green when it finishes. A step that fails shows in red, and steps canceled because of it in yellow.

## Switch between Day and Night

1. Switch your terminal to the other variant. The Docker colors are the same for both, so nothing else has to change.

2. To keep the files matching, copy the other variant's file over the one you have. Run this from the `Inglenook` folder you cloned. In Zsh or Bash, for Night:

   ```sh
   cp Ports/docker/dist/night/docker.sh ~/.config/inglenook/docker.sh
   ```

   For Day:

   ```sh
   cp Ports/docker/dist/day/docker.sh ~/.config/inglenook/docker.sh
   ```

   In PowerShell, for Night:

   ```powershell
   Copy-Item Ports/docker/dist/night/docker.ps1 ~/.config/inglenook/docker.ps1
   ```

   For Day:

   ```powershell
   Copy-Item Ports/docker/dist/day/docker.ps1 ~/.config/inglenook/docker.ps1
   ```

## Switch automatically

### Windows, macOS and Linux

**Follows your terminal.** The Docker file uses your terminal's own colors, so the build output changes as soon as your terminal does.

## Uninstall

1. Remove the line from your startup file. In Zsh or Bash, this saves a copy of the file first, with `.inglenook.bak` at the end of its name. For Zsh:

   ```sh
   cp ~/.zshrc ~/.zshrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/docker.sh' ~/.zshrc.inglenook.bak > ~/.zshrc
   ```

   For Bash:

   ```sh
   cp ~/.bashrc ~/.bashrc.inglenook.bak &&
   grep -vxF 'source ~/.config/inglenook/docker.sh' ~/.bashrc.inglenook.bak > ~/.bashrc
   ```

   In PowerShell, open your profile (on macOS and Linux, open `$PROFILE` in any editor), delete the `. ~/.config/inglenook/docker.ps1` line, and save:

   ```powershell
   notepad $PROFILE
   ```

2. Delete the theme from `~/.config/inglenook/`. In Zsh or Bash:

   ```sh
   rm -f ~/.config/inglenook/docker.sh
   ```

   In PowerShell:

   ```powershell
   if (Test-Path ~/.config/inglenook/docker.ps1) { Remove-Item ~/.config/inglenook/docker.ps1 }
   ```

3. Open a new terminal. Finished steps are back to Docker's own blue (cyan on Windows).

## Troubleshooting

- **The colors did not change**: the build is not drawing its live step list. Docker only colors it in a terminal; with `--progress=plain`, or when the output goes to a file or a pipe, there are no colors. Use `--progress=tty` to force the live list.
- **No colors at all**: the `NO_COLOR` variable is set. Docker turns colors off whenever it is.
- **The colors look nothing like Inglenook**: your terminal is not set to Inglenook. Docker uses the terminal's own green, yellow and red.
- **"running scripts is disabled on this system"**: Windows PowerShell does not run profiles until you allow it. Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, then open a new window.

## Known limits

- Only the step lines are colored. The `[+] Building` header, the error report after a failed build, and the warnings Docker prints at the end use your terminal's normal text.
- A running step's log lines are drawn dimmed by Docker, not by the theme.
- Steps never show the warning color yet: Docker reads the setting but does not use it.
- The classic builder (`DOCKER_BUILDKIT=0`) has no colors.

## Sources

- [Docker docs: Build variables, BUILDKIT_COLORS](https://docs.docker.com/build/building/variables/#buildkit_colors)
- [Docker docs: docker buildx build, --progress](https://docs.docker.com/reference/cli/docker/buildx/build/#progress)
