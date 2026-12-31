# Velocitty: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `Background` | base | |
| `Foreground` | text | |
| `Titlebar` (headerbar, tab bar, search bar, menus) | deep | A recessed area around the terminal. Its text is `Foreground` |
| `Color1` to `Color16` | `ansi.black` to `ansi.bright_white` | ADR 0005. Velocitty counts from 1 |
| `Admin` (headerbar and tab while a program runs as root) | warning | Caution, not a failure |
| `Remote` (headerbar and tab during an SSH session) | info | |
| `Blue`, `Green`, `Red`, `Yellow` (colors the user can give a tab) | steel, moss, ember, brass | The named color, not the role |
| `Teal`, `Turquoise` | pine, dusk | The closest that are not taken |
| `Purple`, `Pink`, `Orange` | heather, rosewood, clay | The closest. Orange is not firelight, which only means "you are here" |

## Gaps and trade-offs

- Tier 1: every key a palette has is set.
- No cursor or selection color: Velocitty sets only the text, the background and the 16 colors on its VTE terminal, so the cursor takes the text color and a selection is drawn in reverse.
- One palette holds both variants, in a `[Light]` and a `[Dark]` section, so the app switches between them itself. The build renders one variant at a time, so each `dist` folder has its own section and the reader joins the two files. Both start with the same `[Palette]` group: GKeyFile merges groups of the same name. `section` in `values.json` is the section's name.
- Text on `Admin`, `Remote` and the tab colors is white or near-black, picked by Velocitty for contrast.
- `bold-is-bright` is on by default and not part of a palette, so the README turns it off by hand.
- Firelight appears nowhere, because there is no cursor key.

## Research

- Velocitty 1.1.3's own source, installed in `/usr/lib/python3/dist-packages/velocitty`: `palette.py` reads a palette from `~/.local/share/velocitty/palettes/<name>.palette`, takes `[Light]` and `[Dark]` or `[Palette]` for both, and refuses one with a key missing. `tab.py` (`set_colors`) is what reaches the terminal. `window.py` has the style buttons in the menu.
- The bundled palettes in `/usr/share/velocitty/palettes`, generated from Gogh, show the file format.

## Screenshot recipe

- Velocitty needs no login or license. The recipe is manual only because the Photographer's base image is Mint 22.3. When the base moves to Mint 27, write an automatic one.
- The palette was tried in a Mint 27 container with Velocitty 1.1.3, running the terminal scene in both styles: every color showed as mapped. Not tried: the tab colors, `Admin`, `Remote`, and switching with the desktop.
- The committed shots come from the Photographer's own take script, run once from a throwaway copy of the repo with the base image set to `linuxmintd/mint27-amd64` and an automatic recipe: `velocitty` 1.1.3 installed, the palette set as in the README, `FiraCode Nerd Font Mono 12`, 110 by 30, cursor blink off, and the style set by `gsettings set org.x.velocitty color-scheme light` or `dark`. They were then stamped as hand-taken.
