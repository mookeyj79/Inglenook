# OpenCode: color mapping

For maintainers. The install guide is [README.md](README.md).

One OpenCode V2 theme per variant (`~/.config/opencode/themes/<slug>.json`): a complete `base` token tree, every token an explicit color, and one mode section named after the variant's mode (`light` for Day, `dark` for Night) that holds the hue scales. With one mode, OpenCode uses it whichever mode is asked for.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `text.base`, `text.selection` | text | |
| `text.muted` | dim | |
| `text.faint` | faint | |
| `text.action.primary` | text; `$selected` accent; `$disabled` faint | The chosen item in a list is "you are here" |
| `text.action.secondary` | dim; `$hovered` text; `$focused` accent | |
| `text.action.destructive` | base, on an error fill | `base` on ember measures the same as ember on `base` |
| `text.formfield` | text; hovered, focused, pressed, selected accent; disabled faint | |
| `text.feedback.*` | error, warning, success, info | |
| `background.base`, `formfield`, `feedback.*`, `diff.background.context` | base | Solid surface |
| `background.selection` | accent wash | |
| `background.raised.base`, `@dialog.background.base` | raised | Panels, the prompt, dialogs |
| `background.raised.high`, `max`, hovered actions | hover | |
| `background.action.primary.$focused` | accent wash | The row under the cursor in a list, as btop's selected row |
| `background.action.destructive` | error | |
| `border` | line | |
| `scrollbar` | faint | |
| `diff.text.added`, `highlight.added` | success | |
| `diff.text.removed`, `highlight.removed` | error | |
| `diff.text.context` | dim | |
| `diff.text.hunkHeader`, `lineNumber.text` | faint | Metadata |
| `diff.background.added`, `lineNumber.background.added` | success wash | |
| `diff.background.removed`, `lineNumber.background.removed` | error wash | |
| `find.background.match` | steel wash | Every match (ADR 0009) |
| `find.background.current`, `find.text.current` | accent, on_accent | The match at the cursor |
| `syntax.*` | per the syntax mapping | `variable` is text, `operator` and `punctuation` dim |
| `markdown.heading` | info | As Helix and Neovim headings |
| `markdown.link`, `image` | reference | The URL |
| `markdown.linkText`, `imageText` | accent | What you follow |
| `markdown.code` | literal | Inline code |
| `markdown.blockQuote`, `listItem`, `listEnumeration` | dim | |
| `markdown.horizontalRule` | line | |
| `markdown.text`, `emphasis`, `strong`, `codeBlock` | text | Emphasis and strong are styles, not colors |
| `hue.gray` (the `neutral` alias) | 100 text, 200 dim, 300 faint, 400 line, 500 hover, 600 to 900 base | OpenCode reads some steps directly (separators at 400). Steps run from the text end to the background end in both modes; base fills the surface end because no other neutral sits between hover and base in both variants |
| `hue.firelight` (the `accent` and `interactive` aliases) | 100 to 500 firelight, 600 to 900 firelight wash | OpenCode reads accent steps 200 to 500 for prompt and message marks |
| `hue.red`, `orange`, `yellow`, `green`, `cyan`, `blue`, `purple` | ember, clay, brass, moss, pine, steel, heather: the color at 100 to 500, its wash at 600 to 900 | The terminal slot mapping |
| `categorical` (agents, then the shell mode) | blue, purple, cyan, orange | Steel for the first agent; heather for shell mode, as Claude Code's `bashBorder` |

## Gaps and trade-offs

- Every hue scale has two colors, the named color and its wash, never a ramp. A ramp would be colors the palette lacks. OpenCode's own step shifts (`decrease`, used for a hovered user message and the prompt background) find no lower step on surfaces that are not on a scale, so those hovers stay the surface color.
- The neutral scale is the same names in both variants because one template serves both. Day's raised and deep surfaces are lighter than base, Night's darker, so neither fits the scale's surface end in both; base stands in.
- **Colors the screenshots cannot show:** everything past the home screen: diffs, syntax, Markdown, dialogs, find matches and feedback colors.
- One file per variant, so OpenCode's `system` mode cannot switch Day and Night by itself. A single file with both modes would need both variants' colors in one build.

## Research

- [Catppuccin](https://github.com/catppuccin/opencode): one file per flavor and accent in the older V1 format (`defs` and a flat `theme` map), copied to `~/.config/opencode/themes/`. Same install method here. OpenCode 2 still reads V1 files, but migrates them by generating hue ramps and interpolated neutrals (`packages/cli-rs/crates/ui/src/theme/v1.rs`), which would put colors on screen that are not in the palette. So this port writes V2 directly.
- OpenCode source at v2.4.6: `theme/document.rs` (the V2 schema: a complete `base`, `hue` needs `accent`, `interactive` and `neutral`, hue names are free, every scale has all nine steps, syntax and Markdown take hex or `$hue` references only), `theme/resolve.rs` (one mode's section laid over `base`), and the built-in `opencode` theme in `theme/generated/themes.json` for which steps each surface uses.
- The `opencode` release binary runs the TypeScript TUI, whose loader is `packages/theme/src/tui/schema.ts` at v2.4.6. It takes the same V2 document as the Rust files above (free hue names, nine steps a scale, hex or `$hue` references only in syntax and Markdown). The Rust files are `packages/cli-rs/crates/ui/src/theme/`, the opencode-native preview.
- Theme selection moved from `tui.json` to `cli.json` in OpenCode 2.

## Screenshot recipe

- OpenCode needs no login to open its home screen; a provider is only needed to send a prompt. MIT license.
- The recipe installs the v2.4.6 linux-x64 release from GitHub, checked against its SHA-256. The host is the GNOME Terminal port.
- Stage (`build/photograph/scenes/cli/opencode/stage.sh`) opens OpenCode on its home screen in the scene's repo with `OPENCODE_DISABLE_AUTOUPDATE` and `OPENCODE_DISABLE_MODELS_FETCH` set (both read in `packages/cli` at v2.4.6: `services/updater.ts`, `server-process.ts`), so it makes no update or model call. The prompt's placeholder is picked at random on each start (`Math.random` in `packages/tui/src/component/prompt/index.tsx`, no setting), so the scene types a fixed prompt with xdotool and never sends it. A recorded session would show more (diffs, Markdown, tool output) and is the next step once the home screen shoots.
- Apply copies the theme and writes `cli.json` with `theme.name`, as the README's install steps: not tested by hand.
