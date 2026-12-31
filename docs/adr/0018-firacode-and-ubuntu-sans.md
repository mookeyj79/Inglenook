# Two recommended fonts: FiraCode and Ubuntu Sans

Supersedes [ADR 0006](0006-ibm-plex-mono.md).

IBM Plex Mono looked harsh and dated to the owner in daily use, above all as the font of menus and dialogs, where fixed-width letters are tiring to read. The theme is meant to be looked at for hours, so its fonts should be soft too.

- **FiraCode Nerd Font Mono** in terminals, terminal apps, and wherever an app shows code. One name for all of them: the build with icons does the plain font's job too, so no guide has to offer two.
- **Ubuntu Sans** for the desktop, menus and app text, with **Ubuntu Sans Mono** as the desktop's fixed-width font.

UbuntuSansMono Nerd Font was considered for terminals as well, as the closest match to Ubuntu Sans. The owner tried both and kept FiraCode.

## Consequences

- A port README has a **Set the font** section that names one of the two. A port with no font to set leaves the section out.
- The fonts are a recommendation, not a requirement: a port still works with any font.
- Fira Code has no italics, so an app that wants them slants the regular letters.
- A website loads plain Fira Code, since its visitors have no Nerd Font.
- The Photographer installs FiraCode, so every port shot with BlexMono is retaken.
- The preview site keeps IBM Plex Sans, Serif and Mono: they are its own look, not a recommendation.
