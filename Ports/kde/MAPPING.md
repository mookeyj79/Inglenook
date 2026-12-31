# KDE color scheme: color mapping

For maintainers. The install guide is [README.md](README.md).

The port is one KDE color scheme file per variant, `{{variant.slug}}.colors`, an INI file read by KDE Frameworks' KColorScheme. Any app built on KDE Frameworks lists every `.colors` file in its `color-schemes` data folders, so the same file serves Kdenlive's **Settings** > **Color Scheme** menu, Okular, K3b and the rest, and Plasma's Colors settings page. Colors are `r,g,b` (`{{color|comma}}`), the form KDE's own schemes use.

## Color mapping

Every color set (`[Colors:<set>]`) has the same twelve keys. The sets differ in their backgrounds; the foregrounds are the same in every set except Selection.

| App setting | Color | Why |
|---|---|---|
| `Colors:Window` BackgroundNormal | deep | the window around views: docks, toolbars, dialogs. Recessed around the content, as in the GTK port |
| `Colors:Window` BackgroundAlternate | deeper | tab bars and alternate shading on window surfaces |
| `Colors:View` BackgroundNormal | base | lists, trees, text views, the project bin: where content lives |
| `Colors:View` BackgroundAlternate | raised | alternating rows, as in the qBittorrent port |
| `Colors:Button` BackgroundNormal, BackgroundAlternate | raised, hover | lifted surfaces; hover for the alternate (pressed, checked) shade |
| `Colors:Tooltip` BackgroundNormal, BackgroundAlternate | raised, deep | lifted |
| `Colors:Header`, `Colors:Header][Inactive` BackgroundNormal, BackgroundAlternate | deeper, deep | title bars and header areas (Kirigami and Plasma toolbars) |
| `Colors:Complementary` BackgroundNormal, BackgroundAlternate | deeper, deep | KDE uses it for contrasting areas (Plasma's OSDs, lock screen). The theme has no contrasting surface, so the most recessed one |
| ForegroundNormal | text | |
| ForegroundInactive | dim | KDE's secondary text: subtitles, placeholders, inactive labels. Dim, not faint, because it often runs as whole lines |
| `Colors:Header][Inactive` ForegroundNormal, ForegroundInactive | dim, faint | the title area of an unfocused window steps back |
| ForegroundActive | accent | KDE's "active" text: the item in use. "You are here" |
| ForegroundLink, ForegroundVisited | accent | links; no role for a visited link, as in the qBittorrent port |
| ForegroundNegative | error | |
| ForegroundNeutral | warning | |
| ForegroundPositive | success | |
| DecorationFocus | accent | focus frames, the focused input, the current item's outline |
| DecorationHover | dim | the hover outline. Not accent: hover is not "you are here" |
| `Colors:Selection` BackgroundNormal, BackgroundAlternate | accent wash | the selection is a firelight wash |
| `Colors:Selection` foregrounds | text; ForegroundInactive dim | text keeps its color on the wash. The state colors are text too: no named color is measured on a wash |
| `Colors:Selection` DecorationFocus, DecorationHover | accent | |
| `ColorEffects:Disabled` | contrast effect: Fade, 0.35 | disabled text fades toward its background (see below) |
| `ColorEffects:Inactive` | off | an unfocused window keeps its colors |
| `ColorEffects:*` Color | faint | required key, unused while the color effect is off |
| `WM` active title bar, title, blend | deeper, text, text | read by window decorations that use the scheme |
| `WM` inactive title bar, title, blend | deep, faint, faint | |
| `General` shadeSortColumn, accentActiveTitlebar | false, false | no extra tint on the sorted column, no accent title bar |

## Gaps and trade-offs

- **Derived colors.** KColorScheme computes some colors from the ones the file gives: the Light, Mid, Dark and Shadow bevel shades (from each background and `[KDE] contrast`), the Negative, Neutral, Positive, Link, Active and Visited background tints (each foreground mixed into its set's background), and disabled text. The file cannot set them. Disabled text uses the Fade contrast effect at 0.35: KDE mixes the text toward its background, which lands near faint on both variants. Turning every effect off would leave disabled text looking enabled.
- **Kdenlive's own colors.** Clip colors on the timeline (audio, video, image, title clips), the monitor overlays and the audio meters are Kdenlive settings, not part of a color scheme, so they keep Kdenlive's colors. The timeline background, the track headers, and the ruler do follow the scheme.
- **Widget style.** The scheme colors the app; the widget style draws it. KDE apps ship the Breeze style, which reads every set. Another style (Fusion, a platform style) reads only Qt's palette, so Header, Complementary and the Decoration keys are lost.
- **Icons** are the app's icon theme (Breeze), drawn in their own colors. On Plasma, KDE recolors monochrome icons from the scheme's text color; outside Plasma (Kate on Cinnamon in the shots) they keep Breeze's dark glyphs, which are faint on Night's surfaces.
- **Title bar.** Outside Plasma, the window frame is the desktop's (Cinnamon's on Mint). The `WM` keys reach only KDE window decorations.
- The scene cannot show: the negative, neutral and positive text colors, selection, tooltips, and the Complementary set.

## Research

- Catppuccin for KDE (github.com/catppuccin/kde): one `.colors` file per flavor and accent, generated from a template (`templates/colors.tera`), installed to `~/.local/share/color-schemes/` along with Aurorae decorations and a Plasma look-and-feel package. Learned that the full set list is Button, Complementary, Header, Header Inactive, Selection, Tooltip, View, Window, plus `ColorEffects`, `General`, `KDE` and `WM`; that the selection set's foregrounds are all one color; and that a scheme alone is enough for apps, the rest is for Plasma.
- Breeze's own `BreezeLight.colors` and `BreezeDark.colors` (invent.kde.org/plasma/breeze, `colors/`): the key list and the effect keys, as KDE ships them. Values not used.
- KColorScheme (`frameworks/kcolorscheme`, `src/kcolorschememodel.cpp`): the model lists every `*.colors` file in each `color-schemes` folder under the generic data paths; the file name without `.colors` is the scheme id and `[General] Name` is the name shown. `src/kcolorschememanager.cpp`: an app saves its pick in its own config, `[UiSettings] ColorScheme`, as the id since KF 6.16 and as the name before, and still reads a name.
- Kdenlive source (`src/mainwindow_actions.cpp`): the **Color Scheme** menu is `KColorSchemeMenu` on the shared `KColorSchemeManager`.
- Kdenlive on Flathub (`org.kde.kdenlive`): the sandbox has its own data folder, so the scheme goes in `~/.var/app/org.kde.kdenlive/data/color-schemes/`. `~/.local/share` is not in the sandbox's data paths.
- Windows: Qt's generic data location is `%LOCALAPPDATA%` (then `%ProgramData%` and the app's `bin\data`), so the scheme goes in `%LOCALAPPDATA%\color-schemes\`.

## Screenshot recipe

- The shots are Kate, not Kdenlive: Kdenlive's video monitors need an audio output, which the Photographer's container doesn't have (its AppImage forces PulseAudio), and it shows an error dialog that closes the app. Kate reads the same scheme through the same `KColorSchemeManager`.
- Kate needs no login or license (LGPL-2.0-or-later). The recipe installs Ubuntu 26.04's `kate` (`4:25.12.3-0ubuntu1`), with the Breeze widget style and icons, and `qt6-svg-plugins`, without which Kate shows no icons.
- Kate is shot on its welcome view with no file open: a document would be drawn by Kate's own editor color theme, which the scheme doesn't set.
- Apply writes `[UiSettings] ColorScheme=<name>` to `katerc` instead of picking the scheme in **Settings** > **Window Color Scheme**: not tested by hand.
- Stage starts a new session with the welcome view on.
