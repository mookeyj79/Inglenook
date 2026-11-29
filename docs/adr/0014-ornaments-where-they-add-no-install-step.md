# Ornaments where they add no install step

Supersedes [ADR 0010](0010-ornaments-only-in-packaged-themes.md).

ADR 0010 allowed ornaments only in a theme the build packages whole, such as a VS Code extension, because an ornament would add files and steps to a hand install. Some hand installs already take a whole folder the build makes, such as Cinnamon's theme folder with its `assets/`. One more file in that folder adds no step, so the reason behind ADR 0010 does not apply there.

An ornament may now go in any port where it adds no install step: a package, a folder the user copies whole, or a single file that carries the ornament inside it. A port where an ornament would mean another file to copy, another line to paste or another setting to change still gets none. The preview site keeps its ornaments.

Text glow and gradients on text stay out everywhere.

## Considered options

- **Keep ADR 0010.** Turned down: it left out ports where the ornament costs the reader nothing.
- **Ornaments in every port that can draw one.** Turned down: a hand install should take as few steps as possible.

## Consequences

- An ornament is a `currentColor` shape from `assets/ornaments/`, filled with a palette color that has no role: oxblood or ivy, or a wash of either. (The color is superseded by [ADR 0015](0015-ornaments-use-the-ornament-role.md): the ornament role.) It never uses firelight or a status color, so it never reads as "you are here" or as state. Text is never drawn on it.
- A port that uses ornaments says so in its MAPPING.md, including why it adds no install step.
- Ports the research in `docs/research/ornament-ports.md` lists as folder or single-file installs (Cinnamon, Typora, Mod Organizer 2, GRUB and others) may now take one. Cinnamon is the first.
