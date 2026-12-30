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

- Ptyxis needs no login or license. The recipe is manual because it isn't packaged for the Photographer's base image, and it starts the shell through a systemd user session, which a container doesn't have.
- The palette was tried in a Mint 27 container with Ptyxis 50.1 in both styles: the background, title bar, cursor, info wash and red showed as mapped. No shell ran there, so the other terminal colors were not seen. Not tried: root and SSH sessions, and switching with the desktop.
