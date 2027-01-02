---
name: new-port
description: Create a new port of this repo's theme for an app, tool, OS, or website. Use when asked to "make a theme for X", "create a Windows theme", "port the theme to X", or "add X support".
argument-hint: [app-name]
---

# New port

Create a port of the theme for: $ARGUMENTS

A port is done when it builds from the palette, passes the checks, has real screenshots of both variants, has a README someone else could install from, and the owner has approved it. Follow the steps in order.

## 1. Load the rules

- Read `PHILOSOPHY.md` and `palette/palette.json`.
- Look at one existing port in `Ports/` for conventions, if any exist. `Ports/preview/` is the preview site, not an app port.

## 2. Pin down the target

- Pick the folder name (`<app_name>`): lowercase, hyphenated, the app's common name (`windows-terminal`, `typora`, `vscode`).
- If `Ports/<app_name>/` exists, this is an update, not a new port. Say so and continue as an update.
- If the app is one the Photographer cannot shoot in the sandbox (see "What the Photographer cannot shoot" in step 9), say so now and flag it on the port's issue at triage, so the screenshot path is planned before the port is built.
- If the request is ambiguous, ask one question before going further. "Windows theme" is the classic case: it could mean the OS theme, Windows Terminal, or both. An OS theme usually controls far less than people expect, so say what it can and cannot change.

## 3. Research how the app is themed

Search the web and read the app's official documentation. Do not rely on memory for file formats or setting names. Find:

- **Format**: CSS, JSON, XML, INI, a settings UI, a browser user style, something else
- **Location**: where the theme file goes on Windows first, then other platforms
- **Reach**: what can be colored (background, text, syntax, UI surfaces, status colors)
- **Palette size**: full 24-bit color, or only 16 or 256 terminal colors (then the port is approximate and says so)
- **Modes**: does it support light and dark, and can it follow the OS setting
- **Font**: can the font be set, and where (setting name, file key, or menu)
- **Transparency**: whether the app offers it. The theme is always solid; if the app has its own transparency setting, the README may mention it as an optional extra
- **Versioning**: does the format differ between app versions

Then look at how other themes ported to this app. This is expected, not optional. Find the Catppuccin port first (it has the widest coverage), then Nord, Dracula, Gruvbox, or Rosé Pine. From them, learn:

- The file layout and install method that works in practice
- Which settings are worth theming and which are ignored by the app
- How they ship light and dark together
- Workarounds for things the app does not officially support

Take the method, never the colors or the names. Every color still comes from the palette. If you reuse more than the basic structure of someone's port, check its license and credit it in the README.

Keep the source URLs. The official docs go in the README's **Sources**. The ports you studied go in `MAPPING.md` under **Research**.

If the app cannot be themed at all, say so and stop. Do not ship a workaround that patches app files unless the user asks for it.

## 4. Choose the tier

Per PHILOSOPHY.md:

- **Tier 1, Full**: the complete palette
- **Tier 2, Partial**: most of the palette, with gaps the app imposes
- **Tier 3, Minimal**: only background, accent, and status colors

Tell the user the tier and the known gaps in two or three lines, then carry on. Only wait for an answer if the port would be Tier 3 or worse than they likely expect.

## 5. Map the app's slots to colors

List every color slot the app exposes and give each one a neutral, a role, or a named color. Copy `port-mapping-template.md` from this skill's folder to `Ports/<app_name>/MAPPING.md` and write the table there. It is for maintainers, not in the README.

- Surfaces: `base` for the main background, `deep` and `deeper` for recessed areas (sidebars, title bars, panels behind content), `raised` for lifted ones (popups, cards, inputs), `hover` for hovered and active rows, `line` for borders and dividers.
- Text: `text` for content, `dim` for supporting text and punctuation, `faint` for comments, placeholders, and metadata.
- Focus, selection, cursor, links, primary buttons: `accent`, with `on_accent` for text on an accent fill. Selections and highlighted lines use a wash (`{{accent|wash}}`, or another color's wash for diff lines).
- Search and find matches: follow "Search and matches" in PHILOSOPHY.md. Every match is a `{{steel|wash}}` with `text` on it (steel text, bold, where the app colors only the text); the match at the cursor is an `accent` fill with `on_accent` text; a 16-color tool uses the blue slot in reverse. Never firelight for a match away from the cursor, never steel for a selection.
- State: `error`, `warning`, `success`, `info`.
- Syntax: follow the syntax mapping in PHILOSOPHY.md exactly.
- Detail colors: `oxblood` and `ivy` for badges and small accents only. They carry no meaning.
- Terminal ANSI: use `{{ansi.<slot>}}` for all sixteen slots. The build fills them from the palette (ADR 0005): red is ember, green moss, yellow brass, blue steel, magenta heather, cyan pine, and each bright slot is the same hue, slightly stronger. Black and white map to neutrals:

  | Slot | Day | Night |
  |---|---|---|
  | black | `text` | `raised` |
  | bright black | `faint` | `faint` |
  | white | `line` | `dim` |
  | bright white | `raised` | `text` |

Prefer a role where one fits; use a named color only for a slot that is about the color itself. If a slot has no fitting color, use the closest one. If nothing is close, stop and propose a palette change. Never invent a color.

## 6. Write the template

- Put files in `Ports/<app_name>/template/`, named the way the app expects.
- Use placeholders for every color. The table is in CONTRIBUTING.md, step 4 of "Add a port".
- One template should serve both variants. Split only if the app needs structurally different files per mode.
- Use `{{meta.name}}` and `{{variant.name}}` for display names inside the file.
- A tool that takes its colors from the shell (environment variables, shell variables, PSReadLine) ships a shell file named after the tool: `template/<tool>.env` for environment variables in any shell (built into `<tool>.sh` and `<tool>.ps1`), `<tool>.sh` plus `<tool>.ps1` when it needs code, `<tool>.zsh` for Zsh only, `<tool>.ps1` for PowerShell only. The table is in CONTRIBUTING.md, step 4. Start each file with a `#` comment naming the theme, the variant, and the tool. The port stands alone: it never depends on another port's file or on anyone else's shell setup.
- No raw color values, including in comments.

## 7. Build and check

```
pwsh build/build.ps1 -Port <app_name>
pwsh build/check.ps1
```

The checks cover drift, raw colors, contrast, and whether JSON, SVG, XML, and CSS output is valid. Then verify by hand:

- Formats the check does not parse (TOML, INI, HTML, app-specific files) load in a parser or match a known-good file.
- Both `dist/day/` and `dist/night/` exist, unless the app is single mode.

Fix the template and rebuild until everything passes. Never edit `dist/`.

## 8. Write the install guide

Copy `port-readme-template.md` from this skill's folder to `Ports/<app_name>/README.md` and fill in every section.

The README is first and foremost a step-by-step install guide. Write it for someone who has never themed this app:

- Number every step. One action per step.
- Use real paths, real menu names, and real setting names, taken from the docs you read in step 3. Windows first.
- Say what the reader should see when a step worked.
- Include how to switch variants and how to uninstall.
- Keep the template's sections and their order, and leave out **Set the font** or **Switch automatically** when it does not apply. A section of the app's own goes right after **Switch automatically**; a second way to install is a `###` under **Install**. When the sections are done, run `pwsh build/guides.ps1` to write the **Contents** list.
- Fill in **Switch automatically** for every platform, each part opening with its label from ADR 0019. If a script can switch the app on Linux, add it as `template/{{variant.key}}.sh`, with the steps to copy it as in `Ports/xfce-terminal/README.md`; the ADR says what it has to do. `pwsh build/guides.ps1` lists the port in the Cinnamon guide. If the app cannot switch on one system, say why there; if it cannot on any, delete the section and say why under **Known limits**. **Coming soon...** is for a platform nobody has looked into or tested yet.
- For a shell file, the install is: save the file to `~/.config/inglenook/`, add one line to the profile that sources it (`source ~/.config/inglenook/<tool>.sh` in `~/.zshrc` or `~/.bashrc`, `. ~/.config/inglenook/<tool>.ps1` in `$PROFILE`, after the tool or plugin loads), open a new shell. For an environment variable, also show the value for readers who set variables another way. A Zsh-only port says Bash is not supported, and why, under **Known limits**. The README template has this block with its headings; keep them.
- Fill in **Set the font**: where this app sets its font, pointing to FiraCode Nerd Font Mono for a terminal or code, or Ubuntu Sans for app text (ADR 0018). If there is no font to set, delete the section.
- **Known limits** says what the reader will notice, in the app's own terms. A 16 or 256 color app says its colors are approximate. The reasons go in `MAPPING.md`.
- **Sources** lists the official docs, and a credit for any reused files. Nothing else.
- Keep out role names, placeholders, contrast numbers, palette versions, ADR links, build commands, research notes, TODOs, and notes to an agent.
- The README is also published as the port's page on the Pages site (`/Ports/<app_name>/`). Link to repo files with relative paths: a link to another port's README opens that port's guide, other files open on GitHub, and `build/site.ps1` stops on a link to a file that does not exist.

## 9. Write the recipe and get the screenshots

A port ships only with real screenshots of both variants, taken by the Photographer. Write `Ports/<app_name>/screenshot.json`, the recipe. Every port needs one: `check.ps1` fails without it, and fails without `screenshots/day.png` and `night.png`, unless the recipe is manual and `port.json` has `"screenshots": "pending"` (ADR 0011). Ask the owner before shipping a port that way. Start from the example in CONTRIBUTING.md (Add a port, step 7), or the closest existing `Ports/*/screenshot.json`, and change only what differs. `build/lib/Catalog.psm1` holds the fields and `check.ps1` validates them.

- **kind**: the scene kind that fits the app, as CONTRIBUTING.md (Add a port, step 7) describes them: `terminal`, `prompt`, `cli`, `editor`, `icon-theme`, `document`, `desktop`, `web`, or `app` for any other desktop app with its own window. Never add a kind for one app: a chat client, a music player or a launcher is `app`. The content is in `build/photograph/scenes/<kind>/`. What only this port stages goes in a subfolder named exactly after the port (`scenes/app/<app_name>/`); everything else in the kind's folder is shared by every port of the kind and retakes all of them when it changes. If no kind fits, stop and propose one to the user.
- **platform**: `linux` if the app runs there, else `windows`, else `macos`.
- The backdrop is not the recipe's: every shot sits on the variant's wallpaper (Cabin Seating in Day and Mission Fireplace in Night), set by the Photographer.
- **host**: for an app that lives inside another port (a prompt in a terminal, an icon theme in VS Code). The host launches it, so give only `install`, `apply`, and `stage`.
- **apply**: the README's install steps, verbatim, with `$INGLENOOK_PORT/dist/$INGLENOOK_VARIANT/` for the files. **stage** never changes a color, and turns off self-update and first-run dialogs. A `cli` recipe that opens its own terminal (no host) runs `bash "$INGLENOOK_SCENE/font.sh"` first, so every CLI shot has the same font.
- **version**: the exact app version, required unless the Ubuntu package date in `build/photograph/pins.json` pins the app. This is the port's first pin. Moving a pin in `pins.json` is its own PR; see "Move a pin" in CONTRIBUTING.md.
- Does the app **require** a login or a license to reach its themed screen, or only recommend one? Look it up in its docs and license terms, and write the answer with links under **Screenshot recipe** in `MAPPING.md`. Required means a manual recipe.
- A step that stands in for something the reader does by hand (a dialog answered by a config file) gets a line in `MAPPING.md` under **Screenshot recipe**: not tested by hand.

- **Live tools** (btop and other dashboards, anything that redraws on a timer or shows a clock): freeze them through the tool's own config: a long refresh interval, a fixed or hidden clock, static sample data the tool can read. No elaborate rigs around the tool. If the shots will not settle after about 15 minutes of trying, stop and report the blocker to the user with options (a recorded replay, a manual recipe, or leaving the live part out of the scene).

What the Photographer cannot shoot in the sandbox:

- **Apps that need a privileged daemon**, such as Docker BuildKit (a real `docker build`): the Photographer's container has no mount or namespace privileges. The workaround is a recorded replay, as the docker and claude-code scenes do.
- **Windows-only apps**: only the hosted Windows runner in the `screenshots` workflow shoots them, on the pull request.
- **macOS apps**: no runner is pinned, so the user takes the shots.

Then follow the one path that fits:

- **Linux recipe, Docker works** (it does in the sandbox): run `pwsh build/photograph.ps1 -Port <app_name>`. Go through the color checklist: for each row of the `MAPPING.md` table, find the color in both shots and confirm it reads as its role. List each color the scene cannot show under **Gaps** in `MAPPING.md`; never stage a fake one. Show both shots to the user, then commit the images and the README with the port.
- **Windows or macOS recipe, or no Docker here**: commit the recipe. The `screenshots` workflow shoots it on the pull request and attaches the images to the run. Ask the user to review them there, go through the checklist on them, and commit them as `screenshots/day.png` and `night.png`. macOS has no runner pinned yet, so the run lists a macOS recipe as not shot: ask the user for the shots.
- **Manual recipe** (the app requires a login or license): write only `kind`, `platform`, and `manual`, the reason in one sentence. Run `pwsh build/photograph.ps1 -Port <app_name>`: with no shots it names the scene and each variant's backdrop. For a Linux app, ask the user to run `bash build/hand-shots.sh <app_name> [monitor]` on their Cinnamon desktop: it puts up each wallpaper, prompts them and shoots. Put any file the app should show in `build/photograph/scenes/<kind>/<app_name>/`, and describe the rest of the scene under **Screenshot recipe** in `MAPPING.md`; the script uses both. For other systems, ask the user to take both shots by hand to that scene. Then run the same command again to stamp them and add the table.

**Tested with**: after a good run that the user has reviewed, replace "Not tested yet" with the app version and OS the recipe shot, such as `GNOME Terminal 3.58.0 on Linux Mint 27`, adding `in <host> <version>` for a guest. The pull request author writes this line; the pipeline never does. A manual port keeps "Not tested yet" until someone installs it by hand.

## 10. Finish

- Write `Ports/<app_name>/port.json` so the port shows on the ports page: `name`, `category` (an id from `Ports/ports.json`), `tier` (1 to 3), `platforms` (`windows`, `macos`, `linux`, `web`), and `switching` (the label id for each platform, from ADR 0019), and `contributors` (the GitHub username of whoever is making the port; ask the user if it is not them). Leave its `planned` entry in `Ports/ports.json` alone: the built port wins, and the lead clears the list once after the merges, so parallel port PRs do not conflict. If no category fits, ask the user before adding one.
- Give the card an icon with the `port-icon` skill (`/port-icon <app_name>`). If no icon fits, the card keeps its category's icon.
- Go through "Keep personal information out" in CONTRIBUTING.md: read every changed file, and look at every image at full size. `check.ps1` cannot see what is in a picture.
- Commit on a branch named `port/<app_name>`, with the install guide and both screenshots in the same pull request.
- Show the user both screenshots and ask for approval. The port is not done without it.
- Report back in a few lines: tier, what is covered, what is not, which screenshot path the port took, and what the user needs to do.

Do not install the theme on the user's machine unless they ask.
