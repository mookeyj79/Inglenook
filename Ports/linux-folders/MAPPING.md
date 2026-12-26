# Linux Folders: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| Part of an icon | Mint-Y's color | Color | Why |
|---|---|---|---|
| Folder front, desktop | `folder` | ivy | A detail color with no meaning, so a folder never reads as a state. Firelight is only "you are here", and brass, the closest to Mint-Y-Sand, is the warning color |
| Folder back | `backfolder` | faint | |
| Paper in a folder, paper in the full trash | `paper`, white | `ansi.bright_white` | The one name that is light in both variants: raised in Day, text in Night |
| Mark on a folder, recycling mark | `emblem` | base | |
| Trash can | gray | dim, edges in faint | |

The soft shadow under each icon and the shine on its edge are left out: both were see-through black and white.

## Gaps and trade-offs

- Tier 2: a folder icon has no use for most of the palette.
- **App, file type and device icons are not recolored.** They are inherited from Mint-Y, the way Mint's own color editions (Mint-Y-Blue, Mint-Y-Sand) do it. App icons are mostly brand marks that people find by color, and the whole set is over 100 MB.
- **SVG, not PNG.** Mint-Y ships its folders as PNG files at each size and at 2x. The same drawings ship here as SVG, one per size, so small sizes keep their own simpler drawing and 2x is a link to the same folder.
- **A `.tar.gz`, not a folder.** Each icon has many other names (`inode-directory`, `user-desktop`), which are links. Git cannot check links out on every Windows drive, so they are lines in `aliases.links` and the build puts them in the archive.
- **Shared folder names.** Linux Cursors uses the same theme names. Only this port ships `index.theme`, so unpacking both into one folder overwrites nothing that differs.
- **Colors the screenshots cannot show:** the trash, the network folders and the drag target.

## Research

- [Icon theme specification](https://specifications.freedesktop.org/icon-theme-spec/latest/): `index.theme`, `Inherits`, and the lookup in `~/.icons`.
- [Mint-Y icons](https://github.com/linuxmint/mint-y-icons): `src/places/src.svg` and `extra.svg` are the drawings, `generate-color-variations.py` names their four colors, and the links in `usr/share/icons/Mint-Y-Sand` are the other names. The drawings come from Papirus, GPL-3.0-or-later per its README; the CC BY-SA parts of Mint-Y (app and device icons) are not used.
- The templates were made once, by a script: each icon was cut out of the sheet with its own size as the view box, its Inkscape data dropped, and each color replaced by a placeholder. To take a newer Mint-Y, do the same again.
- [Catppuccin's Papirus folders](https://github.com/catppuccin/papirus-folders): recolors only the folders too. Method only.

## Screenshot recipe

- The scene kind is `app`: Nemo on a staged home folder, in the Photographer's stock frame.
- No login or license.
- **apply** unpacks the archive as the README does, then sets `gtk-icon-theme-name`, because the scene has no Cinnamon settings service to pass the `gsettings` value on.
- **stage** makes the usual home folders and turns off Nemo's status bar, whose free space would differ in every take.
