# Linux Cursors: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

Bibata draws with three stand-in colors, made to be replaced, and a few fixed ones for marks.

| Part of a cursor | Bibata's color | Color | Why |
|---|---|---|---|
| Body | `#00FF00` stand-in | text | Dark in Day, light in Night. Never firelight: the mouse cursor shows where the mouse is, not where you are working. The accent's "cursor" is the text cursor | <!-- inglenook-ignore -->
| Outline | `#0000FF` stand-in | base | Keeps the body clear on a window of the other mode | <!-- inglenook-ignore -->
| Disc behind the busy spinner | `#FF0000` stand-in | base | The spinner's colors are measured on base | <!-- inglenook-ignore -->
| Busy spinner | four brand colors | info and faint, in turn | In progress. Two tones are enough to see it turn |
| Not allowed, no drop | red | error | |
| Copy | green | success | Addition |
| Ask | orange | warning | |
| Link, context menu, move mark | gray, purple, blue | info | |
| Corner resize shapes | four colors | dim | Decoration only |

The spinner's soft shadow is left out: it was see-through black.

## Gaps and trade-offs

- Tier 2: cursors have no use for most of the palette.
- **Modern, right-handed, X11 only.** Bibata also has Original (sharp) and mirrored sets, and Windows builds. The build can make them from the same kind of template.
- **A `.tar.gz`, not a folder.** One variant is about 30 MB of uncompressed cursor files and 89 links to them, which is about 1 MB packed. Git cannot check links out on every Windows drive, so they are lines in `aliases.links` and the build puts them in the archive.
- **`cursors/thumbnail.png`** is the arrow again, as the picture Cinnamon's **Themes** settings show under **Mouse Pointer**. Without it they show a stock arrow. No app asks for a cursor of that name.
- **No `index.theme`.** libXcursor and Cinnamon need only the `cursors` folder, and Linux Folders ships an `index.theme` under the same theme name, so the two unpack into one folder without a conflict. KDE Plasma does need one: its [theme list](https://invent.kde.org/plasma/plasma-workspace/-/blob/master/kcms/cursortheme/xcursor/thememodel.cpp) skips a folder without it, so the README has Plasma users add a two-line file. Read in Plasma's source, not tried on Plasma. A cursor missing here falls back to the desktop's default.
- **Colors the screenshots cannot show:** the spinner turns, so the busy cursors are left out of the scene.

## Research

- [Xcursor](https://www.x.org/releases/current/doc/man/man3/Xcursor.3.xhtml): the file format, the sizes, and the lookup in `~/.icons`. `build/lib/Cursor.psm1` writes it.
- [Bibata Cursor](https://github.com/ful1e5/Bibata_Cursor), GPL-3.0: `svg/modern/` are the drawings, `render.json` names the three stand-in colors, and `configs/normal/x.build.toml` has the hotspots, sizes, frame delay and other names. All of it was carried over once, by a script, into the template and its `cursors.json`.
- [Catppuccin cursors](https://github.com/catppuccin/cursors) and [Rosé Pine cursor](https://github.com/rose-pine/cursor): recolored sets of other cursor themes, both under the GPL. Method only.

## Screenshot recipe

- The scene kind is `app`. A screen grab leaves the mouse cursor out, so `cursors.py` opens a small window that asks the desktop for each cursor by name and shows the picture it gets, large. They are the installed theme's own files, not drawings of them.
- No login or license.
- **apply** unpacks the archive as the README does, then sets `gtk-cursor-theme-name`, because the scene has no Cinnamon settings service to pass the `gsettings` value on.
