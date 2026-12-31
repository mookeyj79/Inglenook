# Inglenook for <App>

**Tier:** <1 Full | 2 Partial | 3 Minimal>\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** <App> <version> on <OS>, or "Not tested yet"\
**Contributed by:** <written by `pwsh build/guides.ps1` from port.json>

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

## Contents

<Written by `pwsh build/guides.ps1`.>

## Before you start

- <App version or edition required>
- <Anything to install or enable first, or "Nothing">

## Install

1. <One action. Real path or menu name.>
2. <Next action.>
3. <...>

<For a shell file, use the block below in place of the numbered steps, with these headings. Drop the shell a tool does not run in (say why under **Known limits**), and drop the last heading when the file is code, not a variable.>

### Zsh or Bash (Linux, macOS, WSL)

1. Create the folder `~/.config/inglenook/`.
2. Save [`dist/day/<tool>.sh`](dist/day/<tool>.sh) or [`dist/night/<tool>.sh`](dist/night/<tool>.sh) there as `<tool>.sh`.
3. Add this line to the end of `~/.zshrc` (Zsh) or `~/.bashrc` (Bash), <after what it must follow>:

   ```sh
   source ~/.config/inglenook/<tool>.sh
   ```

4. Open a new terminal.

### PowerShell (Windows, macOS, Linux)

1. Create the folder `~/.config/inglenook/` (on Windows, `%USERPROFILE%\.config\inglenook\`).
2. Save [`dist/day/<tool>.ps1`](dist/day/<tool>.ps1) or [`dist/night/<tool>.ps1`](dist/night/<tool>.ps1) there as `<tool>.ps1`.
3. Run `notepad $PROFILE` (or open `$PROFILE` in any editor) and add this line to the end:

   ```powershell
   . ~/.config/inglenook/<tool>.ps1
   ```

4. Open a new PowerShell window.

### Setting the variable another way

<Which variable the file sets, and where to copy its value from, for readers who set variables another way (Windows system variables, a dotfiles manager). "variables" when it sets several.>

Files to use:

- Inglenook Day: `dist/day/<file>`
- Inglenook Night: `dist/night/<file>`

## Set the font

<For a terminal or code:> Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. <For app text:> Inglenook uses [Ubuntu Sans](https://github.com/canonical/Ubuntu-Sans-fonts) for app text. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. <Where to set the font in this app. Real menu or setting name.>
2. <Pick **FiraCode Nerd Font Mono** or **Ubuntu Sans**. Say which name the app shows if it differs.>

<If there is no font to set, delete this section.>

## Check that it worked

<What the reader should see. One or two lines.>

## Switch between Day and Night

1. <Steps to switch.>

## Switch automatically

<One part for each platform in port.json. Name several in one heading when they work the same, as in "### Windows, macOS and Linux". Each opens with the label for its "switching" value (ADR 0019). If it cannot switch on any platform, delete this section and say why under Known limits.>

### Linux

**<Follows the system by itself. | Follows your terminal. | Switches with the Cinnamon applet. | Switches with a command. | Cannot switch automatically. | Coming soon...>** <The steps, or why it cannot. For a command: have the reader copy day.sh and night.sh to ~/.local/share/inglenook/<app_name>/, say what to reopen, and link to ../cinnamon/README.md#switch-your-apps-too for the applet. Nothing more after "Coming soon...".>

## Make it see-through (optional)

<Only if the app has its own transparency setting: where it is. The theme itself is solid. Delete this section otherwise.>

## Uninstall

1. <Steps to remove the theme and return to the default.>

## Troubleshooting

- **<Symptom>**: <fix>

## Known limits

- <What the reader will notice that the theme cannot change, in the app's own terms. No color names, no contrast numbers.>

## Sources

- <The app's official docs for the theme format and install steps>
- <A credit line for any files reused from another project, with its license>
