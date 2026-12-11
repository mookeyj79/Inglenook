# Inglenook stands alone

Supersedes [ADR 0013](0013-nowheres-theme-script-applies-inglenook.md) and [ADR 0012](0012-the-user-applies-the-theme.md).

Inglenook installs nothing. It ships each port's files for both variants, and each port's README is how to install them by hand: copying a file, adding a `source` line, picking Day or Night, and switching between them. No installer, variant setting, switch command or light and dark detection lives here.

A port's README names no other project as a way to install the theme. The theme and the owner's own shell setup are separate projects, and neither depends on the other. Every port's guide is complete for a reader who has only the app and this repo.

ADR 0012 already said the user applies the theme, but its reasons and consequences leaned on a shell setup applying it too, and ADR 0013 recorded that setup as an installer for Inglenook. Both are replaced by this one.

## Consequences

- A port's guide may hand the user a script for its own app, such as GNOME Terminal's `install.sh`, or a package the app installs itself, such as a VS Code extension. The user runs it as a step of the guide. Nothing runs on its own.
- A shell file's guide says where its source line goes in terms of the tool itself, such as "after the plugin loads" or "after anything else that sets `LS_COLORS`".
- A mapping choice is justified on its own terms, never by matching another project's files.
- File names and layout under `dist/` are free to change with the port. Nothing outside this repo is promised a path.
- An automatic sunrise and sunset switch is not part of the theme.
