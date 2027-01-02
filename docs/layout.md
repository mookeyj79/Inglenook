# Layout

What every file and folder outside one port's own is for. Paths are from the repo root.

```
PHILOSOPHY.md               design rules (source of truth for decisions)
GLOSSARY.md                 project terms
assets/splash.jpg           the splash image at the top of the root README
assets/ornaments/           filigree SVGs, currentColor only; ports where they add no install step, and the preview (ADR 0014), in the ornament role (ADR 0015)
docs/adr/                   recorded decisions and why
docs/research/              research notes behind the palette
prototypes/                 throwaway prototype pages, gitignored
palette/palette.json        every color as OKLCH, for both variants, and the roles (source of truth for values)
wallpapers/                 optional images (found, or generated rooms, ADR 0021), thumbnails, web copies for the preview site (web/),
                            credits (README.md), and artists' permissions (permissions/<name>.md, ADR 0020)
Ports/ports.json            category names and icon credits, planned ports, and unlisted folders for the ports page
Ports/categories/           one icon per category (<category>.svg), shown on cards with no icon of their own; not a port
Ports/preview/              the preview site: landing page with live demos, ports page, install-guide shell
  template/guides/guide.html the ports page's per-port pages: site.ps1 fills this one shell with each
                            port's README.md and publishes it at /Ports/<app_name>/
Ports/<app_name>/
  port.json                 name, category, tier, platforms, how it switches on each (switching), contributors
                            (GitHub usernames), icon credit (feeds the ports page and the guide)
  icon.svg                  optional single-color card icon (ADR 0008)
  values.json               optional per-variant app values that are not colors ({{port.<key>}})
  site.json                 what the Pages site publishes (only the preview has one)
  template/                 files with palette placeholders, no raw colors
  dist/day/                 generated output, committed
  dist/night/               generated output, committed
  screenshot.json           the recipe: how the Photographer installs, applies, stages and finds the app
  shots.json                the preview's shot list instead of a recipe (only the preview has one)
  screenshots/              day.png and night.png, from the Photographer
  README.md                 step-by-step install guide for users; also its page on the Pages site
  MAPPING.md                color mapping, trade-offs, and research notes, for maintainers
build/lib/                  the rules, as modules the scripts share:
  Palette.psm1              loads and validates the palette; OKLCH to hex, gamut, contrast, wash, ANSI
  Placeholders.psm1         the {{...}} grammar: resolves, lists problems, reads template files
  Shell.psm1                shell files: <tool>.env to .sh and .ps1, and whether a shell file sources cleanly
  Cursor.psm1               X11 cursor files from SVG drawings
  Build.psm1                renders a port into dist/ and compares a build with dist/
  Catalog.psm1              finds ports, validates port.json, ports.json, icons, site.json,
                            screenshot.json, shots.json
  Guide.psm1                the install guides: section order, Contents list, contributors, switching labels (ADR 0019)
  Privacy.psm1              personal information in text and image metadata; the wallpaper scrub that keeps the credit
  Wallpaper.psm1            wallpaper rules: grades, groups, variant marks and pairs, license
  WallpaperPack.psm1        wallpaper packs: what each holds, its theme, XML, install scripts and credits; the README overview
  Picture.psm1              reads, resizes and credits pictures, with ImageSharp
  Photographer.psm1         screenshot rules: step order, step scripts, backdrop, crop, README table,
                            pins, fingerprint, take verdict, why line
  Png.psm1                  PNG files: the stamp in a shot's text chunk, pixel compare, crop
  ScreenshotRun.psm1        screenshot workflow: what a run shoots, what it delivers, what the PR says
build/build.ps1             palette + templates = dist
build/check.ps1             runs the rules: palette, gamut, contrast, structure, port list, raw color,
                            placeholders, drift, leftovers, file format, wallpapers, em dashes, install guides,
                            personal information
build/test.ps1              tests the build/lib modules on small fixtures
build/test-shards.sh        runs test.ps1 in shards, all at once: what the hook, prek and CI run
build/contrast.ps1          every contrast measurement, and trying values before they go in
build/roles.ps1             which palette names each port uses
build/guides.ps1            writes the Contents list and Contributed by line of every install guide
build/site.ps1              assembles the GitHub Pages site, the port list, and the install guides into _site/
build/icon.ps1              finds and fetches a port's card icon
build/wallpaper.ps1         finds, checks, and adds wallpapers from Wikimedia Commons or a museum's download
build/wallpaper-packs.ps1   builds the Windows and Linux wallpaper packs into _packs/ (not committed)
build/photograph.ps1        takes a port's Day and Night screenshots (the Photographer): Linux in
                            Docker, Windows only on a hosted runner in the screenshots workflow
build/photograph/           pins.json, the Linux base image and take script, the Windows desktop
                            and take scripts, scenes/<kind>/ content
build/hand-shots.sh         for the user: takes a manual-recipe port's two screenshots on a Cinnamon desktop
build/screenshots.ps1       the screenshot workflow's steps that are not a shot (stale list, plan, summary, delivery)
.github/workflows/screenshots.yml  retakes ports after a merge (those it changed, or its Reshoot line); delivers one rolling PR from build/screenshots,
                            so new shots arrive on origin/build/screenshots, not main. Its deliver step needs the
                            repo setting "Allow GitHub Actions to create and approve pull requests"
.githooks/pre-commit        runs the tests and check.ps1 before a commit (git config core.hooksPath .githooks)
.pre-commit-config.yaml     the same checks for prek (prek install, prek run --all-files)
.claude/skills/new-port/    the new-port skill and the port README and MAPPING templates
.claude/skills/port-icon/   the port-icon skill
.claude/skills/wallpaper/   the wallpaper skill
```
