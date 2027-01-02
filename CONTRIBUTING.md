# Contributing to Inglenook

Thanks for helping. Inglenook only works if every port looks like it belongs in the same room, so the rules below are strict. Read [PHILOSOPHY.md](PHILOSOPHY.md) first: it is the source of truth for every design decision.

## Ways to help

- **Port Inglenook to an app.** See [Add a port](#add-a-port).
- **Fix a port** that looks wrong, is out of date, or has unclear install steps.
- **Suggest a wallpaper.** See [Add a wallpaper](#add-a-wallpaper).
- **Propose a palette change.** See [Change the palette](#change-the-palette).
- **Report a problem** in [GitHub Issues](https://github.com/mookeyj79/Inglenook/issues). Include the app, its version, the variant, and a screenshot with [nothing personal in it](#keep-personal-information-out).

## Rules every port follows

1. **No color values outside `palette/palette.json`.** Templates use placeholders only. No hex, `rgb()`, `hsl()`, or named CSS colors. Wallpapers are the one exception ([ADR 0007](docs/adr/0007-wallpapers-are-found-images-chosen-by-taste.md)).
2. **Never invent a color.** If a port needs something the palette lacks, open an issue proposing a palette change.
3. **Never edit `dist/` by hand.** Change the template or the palette, then rebuild.
4. **Both variants or neither.** If the app supports only one mode, ship that one and say so in the port README.
5. **Roles keep their meaning.** Ember is failure, moss is success, brass is a warning. Do not reassign a role because it looks nicer.
6. **Solid surfaces only.** The theme never sets transparency.
7. **Do not guess an app's theme format.** Follow the app's official docs and link them in the port README.
8. **Every port gets its own folder and its own README**, written as a step-by-step install guide.
9. **The install guide and real screenshots of both variants are in the pull request**, and the owner approves it, before a port ships. See [Install guide layout](#install-guide-layout) and [Screenshots](#screenshots). A port whose screenshots can only be taken by hand may ship before they are taken, if the owner agrees ([ADR 0011](docs/adr/0011-hand-shot-ports-may-ship-before-their-shots.md)).
10. **No personal information, anywhere.** Not in a guide, a file, a screenshot, or an image's metadata. See [Keep personal information out](#keep-personal-information-out).

Studying how Catppuccin, Nord, Dracula, and other themes ported to the same app is expected. Borrow their method, never their colors or names, and credit them if you reuse more than the basic structure.

## Layout and build

```
palette/palette.json          every color as OKLCH, for both variants, and the roles
Ports/<app_name>/README.md    install guide, for the person installing the theme
Ports/<app_name>/MAPPING.md   color mapping and research, for maintainers
Ports/<app_name>/port.json    name, category, tier, platforms, switching, and contributors
Ports/<app_name>/template/    theme files with palette placeholders
Ports/<app_name>/dist/        generated themes, ready to use
Ports/<app_name>/screenshot.json  the recipe the Photographer shoots the port with
Ports/<app_name>/screenshots/ day.png and night.png, from the real app
Ports/preview/                the preview site and the ports page
build/                        turns palette + templates into dist, runs the checks
build/photograph/             the Photographer's pins (pins.json also pins the build's resvg), base image, and scenes
wallpapers/                   optional images, with credits
docs/adr/                     recorded decisions and why
PHILOSOPHY.md                 the design rules
```

Requires [PowerShell 7](https://learn.microsoft.com/powershell/scripting/install/installing-powershell), and Docker to take Linux screenshots. A port with a `.png.svg` template also needs [resvg](https://github.com/linebender/resvg) at the version pinned in `build/photograph/pins.json` (`resvg.version`): the release binary from its GitHub releases, or your package manager's `resvg` when it is that version. CI and the Photographer image install the pinned release.

```sh
pwsh build/build.ps1                     # rebuild every port
pwsh build/build.ps1 -Port <app_name>    # rebuild one port
pwsh build/check.ps1                     # every check CI runs
pwsh build/test.ps1                      # test the build modules and entry scripts (-Name 'Build:*' for some)
sh build/test-shards.sh                  # the same tests in parallel shards, as CI runs them
pwsh build/contrast.ps1                  # every contrast measurement, passing or not
pwsh build/roles.ps1                     # which palette names each port's templates use
pwsh build/guides.ps1                    # write the Contents list of every install guide
pwsh build/site.ps1                      # assemble the Pages site into _site/
pwsh build/photograph.ps1 -Port <app>    # take a Linux port's screenshots in Docker
pwsh build/photograph.ps1                # retake every stale Linux port (-All: every Linux port)
pwsh build/photograph.ps1 -Port preview  # retake the preview shots (Ports/preview/shots.json)
```

`check.ps1` prints the contrast table for both variants and warns about any color outside the sRGB gamut. `contrast.ps1` takes the same measurements. To try values before they go in the palette, point it at an edited copy with `-Palette <file>`, or change single numbers with `-Set`, repeated as needed. Narrow the list with `-Variant`, `-Role`, `-Surface`, or `-Failing`, or print the table with `-Table`:

```sh
pwsh build/contrast.ps1 -Set day.colors.brass.l=0.48 -Variant day -Role brass
```

The preview page, the ports page, and each port's install guide are published to GitHub Pages by [`.github/workflows/pages.yml`](.github/workflows/pages.yml) on every push to `main` that changes them. To look at the site locally:

```sh
pwsh build/site.ps1
python3 -m http.server -d _site 8765    # then open http://127.0.0.1:8765/
```

## Add a port

The quickest way is [Claude Code](https://claude.com/claude-code): open the repo and run `/new-port <app_name>`. The steps it follows are in [`.claude/skills/new-port/SKILL.md`](.claude/skills/new-port/SKILL.md), and they work by hand too:

1. **Research** the app's theme format, install path, light and dark support, how many colors it can show, and where it sets its font. Use official docs.
2. **Pick a tier**: 1 Full, 2 Partial, or 3 Minimal (see [PHILOSOPHY.md](PHILOSOPHY.md#port-tiers)).
3. **Map every color slot** to a neutral, a role, or a named color. Follow the syntax and terminal mappings in PHILOSOPHY.md.
4. **Write the template** in `Ports/<app_name>/template/`, using these placeholders. `color` stands for any neutral, named color, role, or `ansi.<slot>`:

   | Placeholder | Output |
   |---|---|
   | `{{color}}` | `#rrggbb`, such as `{{base}}`, `{{moss}}`, or `{{error}}` |
   | `{{color\|nohash}}` | `rrggbb` |
   | `{{color\|rgb}}` | `r, g, b` |
   | `{{color\|sgr}}` | `r;g;b`, for terminal escape codes: `38;2;{{text\|sgr}}` is a foreground, `48;2;...` a background |
   | `{{color\|comma}}` | `r,g,b` with no spaces, for tools that take a comma list, such as ripgrep's `--colors` |
   | `{{color\|argb}}` | `FFRRGGBB`, opaque alpha first, in upper case, for Visual Studio themes |
   | `{{color\|rgb16}}` | `r,g,b` as 16-bit channels (0 to 65535, each 8-bit channel times 257), for Wireshark's coloring rules |
   | `{{color\|wash}}` | `#rrggbb`, the color mixed into `base` at the variant's wash strength, for selections, diff lines, and chips. Named colors only, or a role or ANSI slot that points at one |
   | `{{color\|wash\|comma}}` | the wash in another format: `\|wash` can take one more filter, `nohash`, `rgb`, `sgr`, `comma`, `argb`, or `rgb16`, such as `{{steel\|wash\|comma}}` for ripgrep |
   | `{{color\|clear}}` | `#rrggbb00`, fully transparent, for app settings that can only be switched off with a color |
   | `{{color\|name}}` | the neutral or named color drawn, by name, such as `firelight` for `{{accent\|name}}` |
   | `{{ansi.<slot>}}` | the terminal color for an ANSI slot (`black` to `white`, `bright_<slot>`), per ADR 0005. Bright slots are computed by the build |
   | `{{meta.name}}`, `{{meta.version}}`, `{{meta.repository}}` | theme name, palette version, repo URL |
   | `{{variant.name}}`, `{{variant.mode}}`, `{{variant.key}}` | variant name, `light` or `dark`, `day` or `night` |
   | `{{variant.name\|slug}}` | the name as an identifier, such as `inglenook-night`. Works on any `meta.`, `variant.`, or `port.` value |
   | `{{meta.slug}}`, `{{variant.slug}}` | the theme and variant names as identifiers, `inglenook` and `inglenook-night`, with no filter. Use these in file names: Windows does not allow `\|` in a file name, and `build/check.ps1` fails on any path Windows cannot check out |
   | `{{port.<key>}}` | a per-variant app value that is not a color, from `Ports/<app_name>/values.json` (`{ "day": { "<key>": "..." }, "night": { ... } }`) |

   `build/lib/Placeholders.psm1` defines them. `build/check.ps1` reports every placeholder that does not resolve, and fails if this table misses a filter.

   **Tools that take their colors from the shell** (fzf, less, zsh plugins, PSReadLine) ship a shell file per variant, named after the tool, that the user sources from their profile:

   | Template | dist/day/ and dist/night/ | For |
   |---|---|---|
   | `<tool>.env` | `<tool>.sh` and `<tool>.ps1` | a tool that takes environment variables, in any shell. One `NAME=value` per line, plus blank lines and `# comments`. The build writes `export NAME='value'` and `$env:NAME = 'value'`, so both shells get the same values. A value cannot contain a single quote |
   | `<tool>.sh` and `<tool>.ps1` | the same | a tool that needs code in both shells, such as adding to a variable that is already set |
   | `<tool>.zsh` | the same | a Zsh-only tool (the line editor, Zsh plugins). Bash is not supported: say so in the README |
   | `<tool>.ps1` | the same | a PowerShell-only tool (PSReadLine, `$PSStyle`) |

   `check.ps1` parses every shell file and sources it in a fresh shell, which must print nothing: `.sh` in bash and zsh, `.zsh` in zsh, `.ps1` in PowerShell. A script that starts with a shebang (`#!`), such as an install script the reader runs, is only parsed, by the shell its shebang names. A shell that is not installed is a warning locally; CI checks them all. `build/lib/Shell.psm1` holds these rules.

   **Apps whose themes take images** (GRUB's styled boxes) get solid images from the build, never a committed image with colors in it. A template `<name>.png.fill` holds one color placeholder and an optional size, such as `{{accent|wash}} 8x8`, and builds into `<name>.png`, a solid image of that color (1x1 when no size is given).

   **Ports with ornaments** (ADR 0014) take them from `assets/ornaments/`, never a copy in the template. A template `<name>.ornament` holds the file name of one ornament, such as `divider.svg`, and builds into `<name>`, a copy of that file as it is (`media/divider.svg.ornament` becomes `media/divider.svg`).

   An app that takes only raster images, where an ornament from `assets/ornaments/` belongs (ADR 0014), gets it as a PNG from a template `<name>.png.svg`: an SVG with its size in pixels on the `<svg>` element and its color from a placeholder (the ornament role, or an oxblood or ivy wash for a large backdrop, per ADR 0015), such as `<svg width="32" height="32" viewBox="..." color="{{ornament}}">` around shapes filled with `currentColor`. The build renders it with resvg into `<name>.png`, clear where the SVG draws nothing. To draw an ornament, put `{{ornament:<file>}}` inside the `<svg>` element, such as `{{ornament:backdrop-damask.svg}}`: the build puts in the shapes of that file from `assets/ornaments/`, so the template sets the size and color and never copies the ornament.

   The same template draws a theme's preview picture, such as Cinnamon's `thumbnail.png`, when the app shows one in its theme list. Draw letters as shapes: text would depend on the fonts of the machine that builds.

   **A port that includes another port's file** (Cinnamon ships the GTK port's stylesheets) borrows its template, never a copy of it. A template `<name>.from` holds the path of that template file under `Ports/`, such as `gtk/template/{{variant.name}}/gtk-3.0/gtk.css`, and builds into `<name>`, exactly as the other port builds it. Changing the lent file changes both ports, so rebuild both.

   **A theme that is many files and links** (an icon or cursor theme) ships as one archive. A template folder `<name>.tar.gz/` builds into the archive `<name>.tar.gz` of its built files. Never commit a link: Git cannot check one out on every Windows drive. A file ending in `.links` in that folder lists them instead, one `name -> target` a line, relative to its own folder, and is not shipped itself.

   **Mouse cursors** come from a template folder `<name>.xcursors/` of SVG drawings and a `cursors.json` (sizes, frame delay, and each cursor's hotspot and drawing), which builds into the folder `<name>/` of X11 cursor files. `build/lib/Cursor.psm1` describes the fields.

   An app whose theme is one ZIP archive (Telegram's `.tdesktop-theme`) gets it from a template folder `<name>.zip/`: the build renders the folder's files as usual, then packs them into the archive `<name>`, stored and dated so the same files always give the same bytes.

5. **Build and check**:

   ```sh
   pwsh build/build.ps1 -Port <app_name>
   pwsh build/check.ps1
   ```

6. **Write the README** from [`port-readme-template.md`](.claude/skills/new-port/port-readme-template.md). Fill in every section, in the order [Install guide layout](#install-guide-layout) gives. Then run `pwsh build/guides.ps1` to write the **Contents** list. Put the color mapping, trade-offs, and research in `MAPPING.md` from [`port-mapping-template.md`](.claude/skills/new-port/port-mapping-template.md).
7. **Write the screenshot recipe.** Screenshots come from the Photographer, which installs the app in a throwaway desktop, applies the port, stages a fixed scene, and shoots Day and Night. Your part is `Ports/<app_name>/screenshot.json`, the recipe. Every port needs one, and `check.ps1` fails without it. A Linux recipe looks like this:

   ```json
   {
     "kind": "terminal",
     "platform": "linux",
     "version": "3.58.0",
     "install": ["apt-get install -y gnome-terminal"],
     "apply": ["bash \"$INGLENOOK_PORT/dist/$INGLENOOK_VARIANT/install.sh\""],
     "stage": [],
     "launch": ["gnome-terminal -- bash \"$INGLENOOK_SCENE/run.sh\""],
     "window": { "class": "Gnome-terminal" }
   }
   ```

   - `kind` is the scene kind. Its staged content is in `build/photograph/scenes/<kind>/` (a file icon theme's is in `editor/`). If none fits, open an issue before adding one.
     - `terminal`: a terminal emulator. `prompt`: a shell prompt, in a host terminal. `cli`: a command-line or full-screen terminal tool.
     - `editor`: a code editor, showing the shared file. `icon-theme`: file icons, in the editor's Explorer. `document`: a viewer or editor of documents, such as PDFs or notes.
     - `desktop`: a whole desktop or shell: wallpaper, panel, menus. `web`: a web page or web app's own pages, in Chromium.
     - `app`: any other desktop app with a window of its own, such as a chat client, music player, torrent client or game launcher.
   - In the kind's folder, a subfolder named exactly after a port (`scenes/cli/bat/`, `scenes/app/obs-studio/`) is that port's own. Every other file and folder there is shared by every port of the kind. A port's shots are made from the shared part and its own folder only, so changing one port's folder retakes no other port. Put what only your port uses in its own folder; `check.ps1` fails on a folder only one recipe uses under another name, on a recipe that uses another port's folder, and on an own folder in the wrong kind.
   - `platform` is `linux` if the app runs there, else `windows`, else `macos`. A Windows recipe's steps are PowerShell lines.
   - `install` runs as root when the image is built; `apply`, `stage`, and `launch` run for each variant as an ordinary user, from the repo root. Steps see `INGLENOOK_VARIANT` (`day` or `night`), `INGLENOOK_PORT` (the port's folder), `INGLENOOK_SCENE` (the scene's folder), and `INGLENOOK_VERSION`.
   - `apply` is your README's install steps. `stage` never changes a color, and turns off self-update and first-run dialogs.
   - `window` finds the app's window by `class` or by a `title` regex. A whole desktop has no `window`.
   - An app that lives inside another port, such as a prompt in a terminal, names that port as its `host`, which launches it, and gives only `install`, `apply`, and `stage`.
   - `version` is the exact app version, unless the Ubuntu package date in `build/photograph/pins.json` already pins the app. See [Move a pin](#move-a-pin).
   - An app that only recommends a login, or lets you skip it, gets a normal recipe. One that requires a login or a license key to reach its themed screen, or whose trial is licensed for evaluation only, gets a manual recipe: only `kind`, `platform`, and `manual`, the reason in one sentence. Record which, with links to its terms, in `MAPPING.md`. Never put a key or a login in a recipe.

   Behind every shot is the variant's wallpaper, shown as it is: Cabin Seating in Day and Mission Fireplace in Night (credits in [`wallpapers/README.md`](wallpapers/README.md)). The Photographer sets it; a recipe never does. Then take the path that fits:

   - **A Linux recipe, with Docker**: run `pwsh build/photograph.ps1 -Port <app_name>`. It writes `screenshots/day.png` and `night.png` and adds the Day and Night table to the README if it is missing. Check every row of your `MAPPING.md` table in both shots, and list under **Gaps** any color the scene cannot show. Commit the images and the table with the port.
   - **A Windows or macOS recipe, or no Docker**: commit the recipe. On your pull request, the `screenshots` workflow shoots the port and attaches the images to the run. Check them the same way, then commit them as `screenshots/day.png` and `night.png`: they carry their stamp, so the port is fresh. Windows takes run only on a hosted runner, because a take changes system settings. macOS has no runner yet, so a macOS recipe is listed as not shot.
   - **A manual recipe**: run `pwsh build/photograph.ps1 -Port <app_name>` first: with no shots yet, it names the scene content and each variant's backdrop. Shoot both variants by hand to that scene, save them as `screenshots/day.png` and `night.png`, then run the same command again: it stamps them and adds the table. After the merge, the workflow keeps one "Screenshots for <App>" issue open whenever the shots are stale.

   `check.ps1` fails on a port with a recipe and no `screenshots/day.png` or `night.png`.

   **Tested with**: once you have looked at a good run's shots, replace "Not tested yet" in the README with the app version and OS the recipe shot, such as `GNOME Terminal 3.58.0 on Linux Mint 27`. You write this line, the pipeline never does. If a recipe step stands in for something the reader does by hand, note it in `MAPPING.md` as not tested by hand.

   **How it stays current.** Each image carries a fingerprint of what it was made from: the port's `dist/` and recipe, its host's, its scene (the kind's shared files and its own folder), the Photographer (`build/photograph/`, `photograph.ps1` and its rules modules), and each variant's backdrop wallpaper. When one changes, the port is stale. `pwsh build/photograph.ps1` with no `-Port` retakes every stale Linux port. A take that differs from the committed shot is taken again to confirm it, and only images whose exact pixels changed are written. An image a take matches exactly keeps its pixels and gets the new fingerprint, so the port is fresh again. `check.ps1` never fails on a stale port.

   The `screenshots` workflow does the same in GitHub Actions. On a pull request it shoots the ports whose own files the pull request changed, plus one port of each scene kind when it changed something they share, such as the font, attaches the images, and says in the run summary whether they match the ones you committed. It never blocks a merge. After a merge to `main` it retakes only the ports whose own files the merge changed. A change to something ports share (the Photographer, a pin, a scene's shared files, a host, the backdrop) retakes nothing by itself. The run summary always lists the ports that are out of date and were not shot.

   To choose the ports yourself, put a line in the pull request's body before you merge it. It decides exactly what the run on `main` shoots:

   | Line | Shoots |
   |---|---|
   | `Reshoot: fzf, btop` | These ports only, by their folder names under `Ports/` |
   | `Reshoot: stale` | Every port that is out of date |
   | `Reshoot: all` | Every port |
   | `Reshoot: none` | Nothing |

   A line in a code block or an HTML comment does not count. The pull request run fails on a port name it does not know. It checks the body as it was when the run started, so write the line before your last push. The line works only when the merge starts the workflow, which a change to docs alone does not. For anything else, use **Run workflow**: it takes a comma-separated list of ports, nothing for every stale port, or **all**.

   The changed images arrive in one pull request from `build/screenshots`, rebuilt from the newest `main` on each run. A run adds to the shots already there. Those that `main` has made out of date are dropped. Merge it when you choose.

   **Leave out a bad shot.** Fix a bad shot on `main`, in the port, its recipe or the Photographer. To merge the good ones without waiting for the fix, put that port's files on `build/screenshots` back to what `main` has. First check that no screenshots run is active, since one that shoots the port would deliver it again:

   ```sh
   gh run list --workflow screenshots.yml --limit 10
   git fetch origin main build/screenshots
   git worktree add --detach <folder> origin/build/screenshots
   git -C <folder> restore --source=origin/main --staged --worktree -- Ports/<port>/screenshots Ports/<port>/README.md
   git -C <folder> commit -m "Leave out <port>"
   git -C <folder> push origin HEAD:refs/heads/build/screenshots
   git worktree remove <folder>
   ```

   The port keeps its old picture and stays out of date. Later runs do not bring the bad shot back, but one that shoots the port takes a new one. Any other hand edit to that branch is lost.
8. **List the port** on the ports page by adding `Ports/<app_name>/port.json`:

   ```json
   {
     "name": "Windows Terminal",
     "category": "terminal",
     "tier": 1,
     "platforms": ["windows"],
     "switching": { "windows": "system" },
     "contributors": ["your-github-username"]
   }
   ```

   `category` is one of the ids in [`Ports/ports.json`](Ports/ports.json). `platforms` takes `windows`, `macos`, `linux`, and `web`. `switching` says how the port changes between Day and Night on each platform: `system`, `terminal`, `applet`, `command`, `never`, or `soon` ([ADR 0019](docs/adr/0019-the-cinnamon-applet-is-the-main-automatic-switch.md) says what each means). The README's **Switch automatically** section opens each platform's part with the matching label. `contributors` lists who made the port, by GitHub username only; see [Contributors](#contributors). An optional `monogram` (1 to 3 characters) replaces the initials the card shows while its icon loads. A port with a manual recipe whose shots are not taken yet adds `"screenshots": "pending"`, and its card says "Screenshots coming"; remove it when the shots go in. Leave `planned` in `Ports/ports.json` alone: the built port wins over its entry, and `check.ps1` warns until someone removes it. When several ports are built at once, the person merging them clears the list in one commit after the merges. `check.ps1` enforces all of this.
9. **Add a card icon** (optional). Icons are single-color SVGs that take their color from the page ([ADR 0008](docs/adr/0008-port-icons-are-single-color.md)):

   ```sh
   pwsh build/icon.ps1 -Search "<app name>"
   pwsh build/icon.ps1 -Port <app_name> -Glyph <name>
   pwsh build/icon.ps1 -Port <app_name> -Brand <slug> -Mark <url showing the mark may be used>
   ```

   The script writes `Ports/<app_name>/icon.svg` and prints an `"icon"` credit to paste into `port.json`.

## Install guide layout

Every port's `README.md` is its install guide, and every guide has these sections, in this order. A reader who has used one can find their way in all of them. Leave out **Set the font** or **Switch automatically** when it does not apply: no section exists only to say that something cannot be done. If the reader would miss it, say so in a line under **Known limits**. The title, the **Tier**, **Variants**, **Tested with** and **Contributed by** lines, the two screenshots, and a sentence or two about the app come first.

| Section | What goes in it |
|---|---|
| **Contents** | Links to the main sections. `pwsh build/guides.ps1` writes it; never edit it by hand |
| **Before you start** | The app version needed, and anything to install or turn on first |
| **Install** | Numbered steps, one action each, with the command to run (below). Another way to install is a `###` here, not a section of its own |
| **Set the font** | Where the app, or the terminal it runs in, sets its font. Leave it out if there is no font to set |
| **Check that it worked** | What the reader should see |
| **Switch between Day and Night** | How to switch by hand |
| **Switch automatically** | How the app switches on each system it runs on (below). Leave it out if every system is `never` |
| **Uninstall** | How to remove the theme and get the default back |
| **Troubleshooting** | A symptom in bold, then the fix |
| **Known limits** | What the reader will notice that the theme cannot change |
| **Sources** | The app's official docs, and credit for any reused files |

A section only this app needs, such as **Make it see-through (optional)**, goes right after **Switch automatically**, or after **Switch between Day and Night** when there is no such section.

**Switch automatically** has a `###` part for each platform in `port.json`. Platforms that work the same share one, such as `### Windows, macOS and Linux`. Each part opens with the label for that platform's `switching` value:

| `switching` | Label | Use it when |
|---|---|---|
| `system` | **Follows the system by itself.** | The app follows the light or dark setting. Give any steps to turn that on |
| `terminal` | **Follows your terminal.** | The app takes its colors or its variant from the terminal |
| `applet` | **Switches with the Cinnamon applet.** | The applet sets this theme itself, with no command |
| `command` | **Switches with a command.** | A script can switch it. Ship `day.sh` and `night.sh`, have the reader copy them, and say what to reopen |
| `never` | **Cannot switch automatically.** | It cannot be done safely on this system, but can on another. Say why |
| `soon` | **Coming soon...** | Nobody has looked into it or tested it yet. Write nothing more |

[ADR 0019](docs/adr/0019-the-cinnamon-applet-is-the-main-automatic-switch.md) has the reasons, and what a command must do.

### How to write it

- Write for someone who has never themed this app.
- One action per step. Use the real menu, setting and file names, as the app's official docs or the app itself show them.
- Give a command for everything a command can do: getting the files, making a folder, copying, adding a line to a config file, reloading, removing. Never write only "copy this file into that folder". Choices made in the app's own menus stay as words.
- Say in a sentence what each command does, above its code block. When several commands run in one go with nothing to decide between them, one block to paste is fine, with a line first on what it does.
- Give each system its own full list under a `###` heading when its commands differ, so nobody has to pick lines out of a mixed one. Use PowerShell on Windows, and commands that also work in Windows PowerShell 5.1.
- A command must be safe to run twice and must not overwrite a config file the reader may already have. Add to it, or save a copy first.
- Follow your own steps on a clean install before you submit. Whatever you did not try, say so in `MAPPING.md`.
- Say what the reader should see when a step worked, and how to undo it all.
- Give paths that work for anyone: `~/.config/...` or `%APPDATA%\...`, never your own home folder.
- Leave out color measurements, role names, palette versions and research. Those go in `MAPPING.md`.
- Follow [Writing style](#writing-style).

`check.ps1` fails when a guide strays from this layout, and when these two tables do not match the rules it checks. [`Ports/fzf/README.md`](Ports/fzf/README.md) is a short example, and the [template](.claude/skills/new-port/port-readme-template.md) is the place to start.

## Contributors

Every port names the people who made it, so a question or a problem with it can go to someone who knows the app. List them in `contributors` in `port.json`, then run `pwsh build/guides.ps1`: it writes the **Contributed by** line at the top of the guide.

- Use GitHub usernames only: no real names, emails, or other links. The list is public.
- Only add someone who has agreed to be listed. If you make a real change to someone's port, add yourself after them.
- Being listed means issues about the port may be assigned to you or mention you. If you can no longer help with it, open a pull request that takes your name off. The owner looks after a port with nobody else on it.

**To report a problem with a port**, open an [issue](https://github.com/mookeyj79/Inglenook/issues) with the port's name in the title, and mention the first person on its **Contributed by** line.

## Screenshots

Every port needs `screenshots/day.png` and `screenshots/night.png`, committed in the same pull request as the port. The standard, so every port looks like part of one set:

- **The real app**, with the port applied by the steps in its install guide. Never a mock-up, a drawing, or an edited image.
- **Both variants**, showing the same thing: the same content, window size and position. Only the colors differ.
- **The staged scene** for its kind, from `build/photograph/scenes/<kind>/`, never your own files, chats or desktop.
- **The variant's wallpaper** behind it: Cabin Seating in Day, Mission Fireplace in Night.
- **The recommended font**, solid surfaces, and no transparency.
- **PNG at full size**, not scaled or saved as a JPEG first.

The Photographer does all of this for you: `pwsh build/photograph.ps1 -Port <app_name>`. Use it wherever it can shoot the app. Step 7 of [Add a port](#add-a-port) has the details, and what to do without Docker or on Windows. When a shot can only be taken by hand, and the app runs on Linux, `bash build/hand-shots.sh <port> [monitor]` does steps 2 to 4 on a Linux Mint Cinnamon desktop (it needs `flameshot`; monitors count from 0). It opens or lists a fresh copy of the port's scene files, puts each variant's wallpaper up, tells you when to switch the app, shoots that one monitor, and puts your own wallpaper back. By hand:

1. Use a new user account or a virtual machine, so nothing of yours is on screen.
2. Set up the scene and wallpaper the command above names.
3. Shoot both variants.
4. Remove the metadata: `mogrify -strip day.png night.png` (ImageMagick).
5. Save them in `screenshots/` and run the command again. It stamps them, so do this after step 4.
6. Look at both images at full size, against the list below.

## Keep personal information out

Everything in a pull request is public at once, and stays in the history even if a later commit removes it. **You are responsible for checking your own work before you push.** A pull request with personal information in it is closed, not fixed in place.

Before you push, make sure none of this is in any file or image, yours or anyone else's:

- Real names, user names, computer names, and home folder paths such as `/home/<name>` or `C:\Users\<name>`
- Email addresses, phone numbers, street addresses, and locations
- Accounts, avatars, contacts, chats, messages, and notifications
- Passwords, keys, tokens, and license numbers
- IP addresses, server and network names, and private links
- Open tabs, bookmarks, history, recent files, and file names of your own
- Image metadata: the author, the device, the date, and the place. A wallpaper keeps its author, copyright notice, license and source: that is its attribution

If something needs a name or an address, make one up: `you` for a user, and `example.com` for a site or an email.

`check.ps1` looks for home folder paths, email addresses, keys, and image metadata in ports, scenes, wallpapers and `assets/`. **It cannot see what is in a picture**, so look at every image at full size yourself.

Set Git to use your GitHub noreply address, so your commits do not publish your email: turn on **Keep my email addresses private** in GitHub's **Settings** > **Emails**, then run `git config user.email` with the address shown there.

If something slips through, do not only delete it in a new commit. Change any password or key at once, then tell the owner, without repeating the information in a public issue.

## Change the palette

1. Edit `palette/palette.json` only. Values are OKLCH: `l` from 0 to 1, `c` from 0 to 0.4, `h` in degrees.
2. Bump `meta.version`: patch for a tuned value, minor for a new role or named color, major for a role whose meaning changed or a color that was removed.
3. Run the build and the checks. Every port rebuilds, and the build prints one line per port: `changed`, `version stamp only`, or `unchanged`. Read the contrast table and any gamut warnings.
4. For a new role or a changed meaning, add an ADR in [`docs/adr/`](docs/adr/) explaining why.
5. The preview screenshots show the palette. Retake them with `pwsh build/photograph.ps1 -Port preview` and commit them with the change, or add `preview` to the pull request's `Reshoot:` line and merge the rolling screenshots pull request after it.

## Move a pin

A pin is the exact version of an app, font, base image, or runner that screenshots are made with: a recipe's `version`, or an entry in `build/photograph/pins.json`. Pins move by hand, never on a schedule. Good times are a port's first recipe, an app update that changes or breaks a port, and before a palette major version.

1. Move one pin in its own pull request. The one exception: a port fix that needs a newer app moves that app's pin in the same pull request.
2. Every port that uses the pin goes stale. Look at the new shots on the pull request run, which shoots one port of each scene kind for a shared pin, and at the rest in the rolling screenshots pull request after the merge. The merge does not retake them by itself: add a `Reshoot:` line to the pull request ("How it stays current" in step 7 of [Add a port](#add-a-port)). If an app version moved, update that port's **Tested with** line.

## Add a wallpaper

Wallpapers come from [Wikimedia Commons](https://commons.wikimedia.org/), where every file has a recorded license and author, or from the page of the museum or artist that states the license. `build/wallpaper.ps1` finds, checks, and adds them:

```sh
pwsh build/wallpaper.ps1 -Search "cabin window plants"                    # grade Commons candidates from previews
pwsh build/wallpaper.ps1 -Search "library fireplace" -Variant night       # only images that suit Night
pwsh build/wallpaper.ps1 -Scrub                                          # reduce every wallpaper's hidden data to its credit
pwsh build/wallpaper.ps1 -Check "File:One.jpg|File:Two.jpg"              # grade originals, print their credits
pwsh build/wallpaper.ps1 -Add "File:Example.jpg" -Name example -Variant night  # save it, its thumbnail, and its credit
pwsh build/wallpaper.ps1 -Add "<image url>" -Source "<museum page>" -Name example -Variant day  # a painting from a museum's own download
pwsh build/wallpaper.ps1 -Add room.jpg -Source "<artist's page>" -License "CC BY-NC 4.0" -Name example -Variant night  # an image from its artist's page
pwsh build/wallpaper.ps1 -Web example                                     # a smaller copy for the preview site
```

Wallpapers are chosen by taste: calm and cozy, with warm color that sits well with the palette. Day: sunlit cabin interiors, window light on plants, a forest through a window. Night: firelit or lamplit libraries and reading rooms, fireplaces. Paintings: public domain landscape paintings of a cabin, chalet, cottage or mill in its landscape, and open country, with even color; museums upload many to Commons, and the rest come from the museum's own download ([ADR 0017](docs/adr/0017-wallpapers-include-paintings.md)). Illustrated rooms, anime style included: a cozy, lived-in room by day or by lamplight, and no characters from someone else's series. Look at every illustrated room zoomed in before adding it: most are AI-generated, and melted objects or impossible furniture keep one out. A room may also be generated for Inglenook, with the owner's approval ([ADR 0021](docs/adr/0021-illustrated-rooms-may-be-generated.md) says what it has to pass and how it is credited). Two rules are hard:

- **License**: allows redistribution: CC0, public domain, CC BY, CC BY-SA, CC BY-NC, CC BY-NC-SA, or the artist's written permission. No NoDerivatives, and nothing that is only "free for personal use". Read the license on the artist's own page: a gallery or wallpaper site that reposts an image cannot license it. When that page names a Creative Commons license with no version, write it without one, such as `CC BY-SA`; never guess the version.
- **Format**: a landscape JPEG at least 1920 px wide.

A NonCommercial image or one used with permission is **restricted** ([ADR 0020](docs/adr/0020-wallpapers-may-be-noncommercial-or-used-with-permission.md)). It is never in a screenshot or on the preview site, and its section has a **Reuse** row, which `-Add` writes and `check.ps1` looks for.

**Use only free downloads that may already be shared.** The license, or a written permission the artist has already published, has to allow redistribution before you consider the image. Leave out paid packs, and images you would have to ask about: nobody writes to an artist for Inglenook. For a permission already published, write `wallpapers/permissions/<name>.md`: the artist's name as they show it, the date, a link to where they published it, and their own words. Leave out email addresses. Then add the image with `-License "Used with permission"`.

`-Check` downloads two originals from Commons at a time, then prints the command that checks the rest. When Commons blocks the machine, the script says until when and exits 3, and every run before then stops without asking Commons.

Lightness, saturation, and detail are grades. They rank search results and suggest a variant from lightness: `day` at L* 60 or above, `night` at 40 or below, `both` in between.

`-Add` needs `-Variant day`, `night`, or `both`. It saves the original as `wallpapers/<name>.jpg`, with its picture untouched and its hidden data (camera, serial numbers, dates, places, contact details) replaced by its credit, a 640 px thumbnail in `wallpapers/thumbs/`, and prints the credit section for [`wallpapers/README.md`](wallpapers/README.md). Paste the section at the end of its group (**Photos**, **Paintings**, **Illustrated Rooms** or **Lo-fi Rooms**), then run `pwsh build/wallpaper-packs.ps1 -Overview` to redraw the thumbnails at the top. A pair (one Day and one Night image of the same kind of scene) is one section with a subsection per image, listed before its group's single images. `check.ps1` confirms every image has a group, a thumbnail, a credit, and a variant mark, the overview is current, and every pair has one Day and one Night image.

The preview site shows a web copy, not the original: `-Web` writes a 2400 px copy to `wallpapers/web/`, and the preview's `values.json` names it. `check.ps1` confirms every web copy has its original and that a page shows it only in a variant its original is marked for.

**Packs.** `pwsh build/wallpaper-packs.ps1` builds each group, in Day and in Night, as a Windows `.deskthemepack` and a Linux archive in `_packs/`, which is not committed. The group's heading and the variant mark decide which pack an image is in, and one marked Both is in two. It needs `gcab` (`sudo apt install gcab`). Publish each `-CREDITS.txt` beside its `.deskthemepack`: the credits are also inside, as comments in the `.theme` file. The Linux archive's `slideshow.sh` starts the pack's slideshow in Cinnamon, and the Cinnamon guide has the reader copy it to switch with Day and Night.

## Branches and pull requests

- Branch names: `port/<app_name>` for ports, `palette/<change>` for palette changes, `build/<change>` for tooling and docs. Never commit to `main` directly.
- Run `pwsh build/build.ps1` and `pwsh build/check.ps1` before every commit that touches `palette/` or `Ports/`. CI runs the same checks on every pull request. To run them automatically before each commit, turn on the repo's hook once per clone: `git config core.hooksPath .githooks`, or `prek install`, which runs the same checks from `.pre-commit-config.yaml`. `check.ps1` warns while neither is on.
- Changing the build itself: the rules live in `build/lib/`, and the scripts in `build/` only run them. Run `pwsh build/test.ps1` too, and add a test there for a new rule.
- A port's pull request holds the whole port: templates, `dist/`, `port.json`, `MAPPING.md`, the install guide, and both screenshots. One without its guide or screenshots is not merged, unless the owner has agreed to wait for shots that can only be taken by hand.
- Show both variants in the description, and go through its checklist. The last item, [no personal information](#keep-personal-information-out), is the one to take most care over.

## Writing style

Plain and short. Numbered steps, one action each. Real paths and real menu names. Use a colon, comma, or period where an em dash would go; `check.ps1` fails on em dashes.

## License

By contributing, you agree your work is released under the [MIT License](LICENSE). Third-party assets (wallpapers, fonts) must have a license that allows redistribution, and that license and its credit must be recorded next to the asset.
