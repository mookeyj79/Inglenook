# Ptyxis: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `Background` | base | |
| `Foreground` | text | |
| `CursorBackground` | accent | "You are here" |
| `CursorForeground` | on_accent | Text on an accent fill |
| `TitlebarBackground` | deep | A recessed area around the terminal |
| `TitlebarForeground` | text | |
| `Color0` to `Color15` | `ansi.black` to `ansi.bright_white` | ADR 0005 |
| `BellBackground`, `BellForeground` (the visual bell, and the bar over a program that ended) | info wash, text | Information |
| `SuperuserBackground`, `SuperuserForeground` (while a program runs as root) | warning wash, text | Caution, not a failure |
| `RemoteBackground`, `RemoteForeground` (during an SSH session) | info wash, text | |

## Gaps and trade-offs

- Tier 1. The optional keys left out are `SelectedTabBackground` and its hover and active forms: without them the tab bar draws its own shades of the title bar.
- No selection color: a palette has no key for it.
- One palette holds both variants, in a `[Light]` and a `[Dark]` section, so the app switches between them itself. The build renders one variant at a time, so each `dist` folder has its own section and the reader joins the two files. Both start with the same `[Palette]` group: GKeyFile merges groups of the same name. `section` in `values.json` is the section's name.

## Research

- [`ptyxis-palette.c`](https://gitlab.gnome.org/chergert/ptyxis/-/blob/main/src/ptyxis-palette.c): the keys, which are optional, and that a palette with one of `[Light]` and `[Dark]` must have the other.
- `org.gnome.Ptyxis.gschema.xml` in Ubuntu 26.04's `50.1-1ubuntu2`: the palette belongs to a profile, the style and font to the app.
- The stable Flatpak has the application ID `app.devsuite.Ptyxis` ([README](https://gitlab.gnome.org/chergert/ptyxis)), so its palettes are in another folder. Not tested, and the README says so.

## Screenshot recipe

- Ptyxis needs no login or license. The recipe is automatic, on the Photographer's Linux Mint 27 base.
- `ptyxis-agent` starts the shell through `systemd-run --user --scope` whenever it finds `systemd-run` 240 or newer, and no setting turns that off ([`ptyxis-run-context.c`](https://gitlab.gnome.org/chergert/ptyxis/-/blob/50.1/agent/ptyxis-run-context.c), `has_systemd`). The container has the program but no user session, so the shell would not start. The recipe moves `systemd-run` aside with `dpkg-divert`, and the agent then starts the shell directly.
- `GTK_THEME` is unset for Ptyxis, because libadwaita does not support it. `GSK_RENDERER=cairo` draws without a graphics card.
- The recipe picks the palette, style and font with `gsettings`, in place of the clicks in the install guide. Those clicks are not tested by hand.
- The shots show the background, text, title bar, cursor, and the ANSI red, green, yellow, blue, magenta, cyan and bright black. They don't show the bell, root and SSH colors, or the other ANSI colors.
- An earlier try by hand in a Mint 27 container showed the info wash as mapped. Not tried: root and SSH sessions, and switching with the desktop.
