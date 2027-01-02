# Theme ports repo

This repo holds one color theme and every app port of it. The theme has two variants that always ship together:

- **Inglenook Day** (light): a cabin room in natural light, soft neutral background leaning faintly green
- **Inglenook Night** (dark): a library by the fire, warm smoked-walnut background

The theme's family name lives in `palette/palette.json` under `meta.name`. Read it from there. Never hardcode it.

The design rules are in PHILOSOPHY.md. They are binding, not background reading. The user owns them: when what the user sees disagrees with a rule or an ADR, render it, show both, and offer to change the rule.

@PHILOSOPHY.md

## Layout

Read [docs/layout.md](docs/layout.md), the file tree with what each file is for, before adding, moving or looking for a file outside one port's folder. Update it when you add or move one.

## Rules that are never broken

1. **No color values outside `palette/palette.json`.** Templates use placeholders only. This includes hex, rgb(), hsl(), and named CSS colors. The one exception is wallpapers, which are images (ADR 0007). Port icons use `currentColor` only (ADR 0008).
2. **Never invent a color.** If a port needs something the palette lacks, stop and propose a palette change to the user. Do not approximate.
3. **Never edit files in `dist/` by hand.** Change the template or the palette, then rebuild.
4. **Both variants or neither.** If the app supports only one mode, ship that one and say so in the port README.
5. **Roles keep their meaning.** Ember is failure, moss is success, brass is a warning, firelight is "you are here", per PHILOSOPHY.md. Do not reassign a role because it looks nicer.
6. **Solid surfaces only.** The theme never sets transparency, except in the drag selection box (ADR 0002). A README may point to the app's own setting as an optional extra.
7. **Do not guess an app's theme format.** Look it up in the app's official docs and link the source in the port README.
8. **Every port gets its own folder and its own README.** The folder is `Ports/<app_name>/`. The README is a step-by-step install guide, laid out as in "Install guide layout" in CONTRIBUTING.md. A `port.json` lists it on the ports page; never list ports by hand in the root README.
9. **A port ships only with passing checks, the owner's approval, and real screenshots of both variants.** The one exception is a port whose shots can only be taken by hand: it may ship with `"screenshots": "pending"` in its port.json until they are taken (ADR 0011).
10. **No personal information in a port or a screenshot.** No real names, home folder paths, addresses, accounts, keys, or image metadata. `check.ps1` reads text and metadata only, so look at every new image at full size. The list is "Keep personal information out" in CONTRIBUTING.md.

## When asked for a new theme or port

Requests look like "create a Windows theme" or "make a theme for Typora". Use the `new-port` skill (`/new-port <app_name>`). It covers research, tier choice, color mapping, templates, build, checks, screenshots, and the install guide.

Studying how Catppuccin, Nord, Dracula, and other themes ported to the same app is expected, per PHILOSOPHY.md. Borrow their method, never their colors or names.

## When asked to change a color

1. Edit `palette/palette.json` only. Values are OKLCH.
2. Bump `meta.version` per "Changing the palette" in PHILOSOPHY.md.
3. Run the build, then the checks. Read the contrast table and any gamut warnings the check prints.
4. Summarize which ports changed, from the build's per-port line (`changed`, `version stamp only`, `unchanged`).
5. `git grep` the old value (OKLCH and hex) across `Ports/` and `docs/`, and fix what MAPPING.md files and docs still say. No check catches a stale value in prose.
6. If the change adds a role, run `pwsh build/roles.ps1 -Role <role>` and list the ports that don't use it.

If a check fails after a change the user asked for, report it. Do not adjust other values to make it pass without asking.

## Commands

```
pwsh build/build.ps1                     # rebuild every port
pwsh build/build.ps1 -Port <app_name>    # rebuild one port
pwsh build/check.ps1                     # run all checks (CI runs this too)
pwsh build/test.ps1                      # test the build modules and entry scripts (CI runs this too)
pwsh build/test.ps1 -Name 'Build:*'      # only the tests whose name matches
pwsh build/test.ps1 -Shard 1/3           # one part of the tests
sh build/test-shards.sh                  # every test, in parallel shards (the hook and CI run this)
pwsh build/contrast.ps1                  # every contrast measurement (-Table, -Palette <file>, -Set day.colors.moss.l=0.48)
pwsh build/roles.ps1                     # which palette names each port uses (-Role <name> for one)
pwsh build/guides.ps1                    # rewrite the guides' Contents lists, after changing a section
pwsh build/site.ps1                      # assemble the Pages site into _site/
pwsh build/icon.ps1 -Search <words>      # find a card icon (see the port-icon skill)
pwsh build/wallpaper.ps1 -Search <words> # find a wallpaper (see the wallpaper skill)
pwsh build/wallpaper-packs.ps1           # build the wallpaper packs (-Overview: only the README's overview)
pwsh build/photograph.ps1 -Port <app>    # take a Linux port's screenshots in Docker
pwsh build/photograph.ps1                # retake every stale Linux port (-All: every Linux port)
bash build/hand-shots.sh <port>          # for the user: take a manual-recipe port's shots on their desktop
pwsh build/screenshots.ps1 stale         # list the stale ports, and why each is stale
```

Run build and check before every commit that touches `palette/` or `Ports/`. Run the tests too when `build/` changes. In a new clone, turn the hook on once: `git config core.hooksPath .githooks` (or `prek install`).

## Template placeholders

The placeholder table (`{{<neutral>}}`, `{{<color>}}`, `{{<role>}}`, `{{color|wash}}`, `{{ansi.<slot>}}`, `{{port.<key>}}`, and the rest) is in CONTRIBUTING.md, step 4 of "Add a port". `build/lib/Placeholders.psm1` is the source of truth, and `check.ps1` fails if that table misses a filter.

## Working style

- Work on a branch named `port/<app_name>`, `palette/<change>`, or `build/<change>` for tooling and docs. Do not commit to `main` directly.
- Do not install a theme on the user's machine or change system settings unless asked. Building files in the repo is the job.
- For your own look at a render, capture at 1280x800 or crop to the area in question before reading the image.
- To render a page headless (a prototype, `_site/`), use Playwright from one venv under `$HOME`, never the scratchpad: create it once with `uv venv ~/.venvs/playwright && uv pip install -p ~/.venvs/playwright playwright`, and launch the installed Chromium (`executable_path="/usr/bin/chromium"`) instead of `playwright install`.
- Port screenshots come from the Photographer (`pwsh build/photograph.ps1 -Port <app_name>`), never from a mock, and so do the preview shots (`-Port preview`). Ask the user for shots only when the port has a manual recipe, and give them `bash build/hand-shots.sh <port>` to run when it is a Linux one. Show the user every new or changed shot (the rolling PR counts). On every landing, follow "Landing and reshoots" below.
- Hand screenshot work and wallpaper searches to subagents whenever possible: taking and comparing shots, looking at contact sheets, reading image pages. Images and page dumps fill the main chat's context. The subagent looks at every image at full size and reports in text: what it found, the file paths, and any problem. The lead opens only an image that needs a decision, and shows the user the pull request or a picker page.
- Before asking the user to lock a palette candidate, list every check it fails and every gamut warning.
- Run `node --check` on a prototype page's script before rendering it: a syntax error leaves the page blank with no message.
- READMEs are for their readers: a port README for the person installing it, the root README for a visitor. No measurements, role names, palette versions, ADR links, research notes, or notes to an agent in them. Reasons, mapping choices and research behind a port go in that port's MAPPING.md; decisions across ports go in `docs/adr/`.
- Writing style for docs: plain and short. `check.ps1` fails on em dashes.

### Landing and reshoots

For every landing (`/land`, "merge this"). You work out the reshoots, never the user.

1. **Before the merge, write the `Reshoot:` line in the PR body.** It decides exactly what the run on `main` shoots (forms: "How it stays current" in CONTRIBUTING.md, step 7).
   - Compare the whole PR with `main`. Name each port whose screenshot could look different: colors, fonts, layout, staged content, app version. Comments, guides and uninstall scripts don't count. In doubt, name it.
   - Shared changes (Photographer, pins, shared scenes, backdrop) count too, however many ports they alter. Don't ask first.
   - List the stale ports from the PR branch, up to date with `main`: `git fetch origin && pwsh build/screenshots.ps1 stale`. Add leftovers whose picture is really out of date, unless the open rolling PR has a fresh shot waiting. Leave out a port that is stale only through a comment or a setup detail.
   - No port to shoot: `Reshoot: none`. If the PR changes nothing that starts the workflow, use **Run workflow** for the leftovers.
2. **After the run delivers, a subagent looks at every new shot** at full size, before the rolling PR merges.
   - Leave a bad shot out ("Leave out a bad shot" in CONTRIBUTING.md, step 7), so the port keeps its old picture, and fix it in its own PR. Merge the good ones without waiting.
   - Ask the user only when it is unclear whether a change is intended, or the theme's look needs a decision.
   - The rolling PR's checks are held until someone approves them. After the look at the shots, approve them yourself with `gh api --method POST repos/mookeyj79/Inglenook/actions/runs/<id>/approve`, but only when the user has agreed to that in this session. Otherwise ask.
3. **Show the user the merged shots, and report** which ports were reshot and why. Only list manual-recipe ports. Otherwise mention a port only if it keeps failing or needs shooting by hand.

## Agent skills

### Issue tracker

Issues live in GitHub Issues on `mookeyj79/Inglenook`, managed with the `gh` CLI. See `../docs/agents/issue-tracker.md`.

### Triage labels

Uses the five default triage labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `../docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `../docs/agents/domain.md`.
