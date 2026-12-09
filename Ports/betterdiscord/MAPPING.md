# BetterDiscord: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

The theme sets Discord's own CSS custom properties, scoped to `.visual-refresh.theme-light` (Day) or `.visual-refresh.theme-dark` (Night), the classes Discord puts on its root and on popouts for each appearance. Discord does not document these properties. Each name was checked against Discord's own stylesheet (see Research).

| Discord variable | Color | Why |
|---|---|---|
| `--app-frame-background`, `--__header-bar-background`, `--background-base-lowest` | deeper | The server list, title bar and window frame: the area behind panels |
| `--background-base-lower`, `--background-secondary-alt`, `--custom-channel-members-bg` | deep | Channel list and member list, the sidebars |
| `--background-base-low`, `--chat-background`, `--chat-background-default`, `--home-background` | base | The chat, where content lives |
| `--background-surface-high`, `-higher`, `-highest`, `--bg-surface-raised`, `--card-background-default`, `--modal-background`, `--modal-footer-background` | raised | Popouts, cards, modals |
| `--background-accent`, `--background-mod-*`, `--interactive-background-hover`, `--interactive-background-active` | hover | Discord draws hovered and selected rows with these. Solid, where Discord uses a translucent overlay |
| `--interactive-background-selected` | accent wash | A selected row is "you are here" |
| `--message-background-hover` | deep | A hovered message is a step back from the chat, not a lift |
| `--border-*`, `--chat-border` | line | |
| `--text-default`, `--text-strong`, `--interactive-*-hover`, `--interactive-*-active` | text | |
| `--text-subtle`, `--channels-default`, `--channel-icon`, `--interactive-text-default`, `--interactive-icon-default` | dim | Channel names and supporting text |
| `--text-muted`, `--chat-text-muted`, `--interactive-muted`, `--input-placeholder-text-default`, `--icon-status-offline` | faint | Timestamps, placeholders, muted channels, offline |
| `--text-link`, `--text-brand`, `--brand-360` to `--brand-600`, `--control-brand-foreground*`, `--control-primary-background-*`, `--focus-primary`, `--mention-foreground` | accent | Links, primary buttons, focus, @-mentions: Discord's brand color is its "you are here" color |
| `--control-primary-text-*`, `--badge-notification-text` | on_accent | Text on an accent or badge fill |
| `--mention-background`, `--reaction-background-reacted-default`, `--message-highlight-background-default` | accent wash | Chips marking you: your mention, your reaction, the message you jumped to |
| `--reaction-text-reacted-default` | text | Text on a wash |
| `--reaction-border-reacted-default` | accent | The outline of your own reaction |
| `--message-mentioned-background-default` | oxblood wash | A message that mentions you. Attention, not focus; the same detail color as the badge |
| `--background-feedback-notification`, `--icon-feedback-notification`, `--badge-notification-background` | oxblood | The unread mention badge. Same choice as Slack's: not a failure, not "you are here", not a caution. It shows a count, so color is not its only signal |
| `--control-secondary-background-default` | hover | Secondary buttons |
| `--control-secondary-background-hover`, `-active`, `--control-secondary-border-default` | line | One step past hover |
| `--control-secondary-text-*`, `--input-text-default` | text | |
| `--input-background-default`, `--channeltextarea-background` | raised | The message box and search are inputs |
| `--input-border-default` | line | |
| `--text-feedback-*`, `--icon-feedback-*`, `--status-positive`, `--status-warning`, `--status-danger` | success, error, warning, info | State, by role |
| `--background-feedback-*` | the role's wash | Notices and banners |
| `--icon-status-online`, `--icon-status-idle`, `--icon-status-dnd` | success, warning, error | Presence dots. Each also has its own shape in Discord, so color is not the only signal |
| `--scrollbar-*-thumb`, `--scrollbar-auto-track` | line, deep | |
| `.hljs` and its token classes | deep background, PHILOSOPHY.md syntax mapping | Code blocks in messages |

## Gaps and trade-offs

- Tier 2. Discord has no theme format. Its colors are undocumented CSS variables that change between releases, so a Discord update can leave parts of the window in Discord's own colors.
- Only the Light and Dark appearances. Ash (`theme-darker`), Onyx (`theme-midnight`) and the Nitro color themes are left alone, so picking one shows Discord as it is rather than a half-themed mix.
- Discord draws hovers, selections and many surfaces as translucent overlays. The theme replaces each with a solid color (solid surfaces only).
- No font. Discord's appearance settings only scale its font; changing the typeface would take a `font-family` override on Discord's own font variables, which the README does not ask for.
- Role colors, avatars, emoji, banners, Nitro and Shop pages, and the streaming presence keep Discord's own colors.
- Unverified in a live client. Every name is in Discord's stylesheet, but no one has yet seen the theme in a signed-in Discord (see Screenshot recipe). The first hand-shot pass should check each row of the table above and list anything still in Discord's own colors.
- Discord's refresh renames its color variables often, so names go stale. Recheck them against Discord's stylesheet (see Research) when parts of the window fall back to Discord's own colors.

## Research

- Discord's own stylesheet, checked on 2026-12-09: the CSS files the web app at `discord.com/app` loads (stable channel, build 689480). Every variable the template sets is declared there, except `--focus-primary`, which Discord reads but sets from script. The color tokens are declared on `.theme-light`, `.theme-dark`, `.theme-darker` and `.theme-midnight`; `.visual-refresh` still exists, and the template's `.visual-refresh.theme-*` selector outranks Discord's single class. Discord's highlight.js rules use single classes, so the template's code block rules win. The check renamed stale names from the draft: `--background-modifier-hover`, `-active` and `-selected` became `--interactive-background-*`; `--background-message-hover` became `--message-background-hover`; `--interactive-normal`, `-hover` and `-active` became `--interactive-icon-*`; `--message-reacted-*` became `--reaction-*-reacted-default`; `--badge-text-default` became `--badge-notification-text`; `--status-online`, `-idle`, `-dnd` and `-offline` became `--icon-status-*`. `--header-primary`, `--header-secondary` and `--info-help-foreground` were dropped: Discord no longer has them.
- [Catppuccin for Discord](https://github.com/catppuccin/discord) (MIT), at commit `b9b5547` (2026-02-06): one `.theme.css` per flavor, compiled from SCSS, scoped to `.visual-refresh.theme-dark` and `.visual-refresh.theme-light`. Learned: which Discord variables matter in the 2025 visual refresh (`--background-base-*`, `--background-surface-*`, `--text-*`, `--control-*`, `--brand-*`), the scoping by appearance class, and that code blocks use highlight.js classes. Its alpha overlays and generated brand ramps were not taken; every value here is a solid palette color. No colors were taken.
- BetterDiscord's docs: [Theme Structure](https://docs.betterdiscord.app/themes/introduction/structure) (a JSDoc meta block at the very start with `@name`, `@author`, `@description`, `@version` required; file named `*.theme.css`; vanilla CSS in one file), [Quick Start](https://docs.betterdiscord.app/themes/introduction/quick-start) (the themes folder per OS), and [Installing Addons](https://docs.betterdiscord.app/users/guides/installing-addons) (Open Themes Folder, then enable).
- Discord's appearance classes are `theme-light`, `theme-dark`, `theme-darker` (Ash) and `theme-midnight` (Onyx). The template scopes with `theme-` plus the variant's mode, which is `light` for Day and `dark` for Night.

## Screenshot recipe

- **Manual.** Discord requires an account to reach any themed screen: "To access the services on an ongoing basis, you will need to create a Discord account" ([Discord Terms of Service](https://discord.com/terms), section 4). There is no guest mode, and a login never goes in a recipe.
- BetterDiscord itself is against Discord's terms: they forbid modifying Discord's software and "using any unauthorized software designed to modify the services" ([Terms of Service](https://discord.com/terms), sections 6 and 9), and [BetterDiscord's FAQ](https://docs.betterdiscord.app/users/getting-started/faq) says so too. A recipe that patched Discord with BetterDiscord and signed in an account would break those terms on the shooting account, a second reason it cannot be automated.
- Kind `app`: Discord is a desktop app with its own window. A suggested scene for the hand shots: a server with the channel list (one selected channel, one unread, one muted), a chat with a few messages, a link, a code block, a reaction, and a mention of you, the member list with online, idle and offline members, and an unread badge on a server icon.
- No recipe step stands in for a reader step. Not tested by hand yet.
