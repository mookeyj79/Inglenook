# Wireshark: color mapping

For maintainers. The install guide is [README.md](README.md).

The port has three files per variant. `{{variant.slug}}.jsonc` is the Wireshark 5.0 theme. `colorfilters` (the packet list coloring rules) and `preferences` (the 4.x `gui.*` color preferences) make the configuration profile. Theme colors are `#rrggbb`; rows take their colors as 16-bit channels, hence `|rgb16` and `|wash|rgb16`; preferences take `rrggbb`, hence `|nohash`.

Wireshark 5.0 and 4.x share `colorfilters`. 5.0 reads a profile's legacy `colorfilters` when it has no `coloring_rules.jsonc`, and writes `coloring_rules.jsonc` on the next save of the rules. 5.0 removed every `gui.*` color preference but `gui.colorized_frame.fg` and `.bg`, so the profile's `preferences` still sets Colorize Conversation there; the removed keys are skipped with a warning on stderr.

## Color mapping

### Theme (`{{variant.slug}}.jsonc`, Wireshark 5.0)

Every color has a `light` and a `dark` side. The build renders each variant on its own, so both sides carry the same variant, and the README pairs Day with the **Light** appearance mode and Night with **Dark** (the roles a theme cannot set, such as buttons and tooltips, come from Wireshark's light or dark baseline on Linux).

| Key | Color | Why |
|---|---|---|
| `brand.primary` | accent | Wireshark's identity color: links, the progress bar, Qt's accent role |
| `accent.success`, `.warning`, `.error`, `.info` | success, warning, error, info | the four states, as named |
| `palette.window` | deep | toolbars, the status bar, dialogs: recessed around the lists, as in qBittorrent |
| `palette.base` | base | the packet list, details tree and bytes pane |
| `palette.windowText`, `palette.text` | text | |
| `palette.alternateBase` | raised | alternating rows and the Welcome Page cards |
| `palette.mid` | line | frames and dividers carry no meaning |
| `palette.midlight` | hover | |
| `palette.highlight`, `palette.highlightedText` | accent wash, text | the selection in the details tree, the bytes pane and every other list: a firelight wash, as qBittorrent's lists |
| `border.field`, `border.separator` | line | |
| `packets.selection`, `.selectionText` | accent, on_accent | the selected packet stays the solid cursor row of the 4.x port |
| `packets.inactive`, `.inactiveText` | accent, on_accent | as `gui.inactive_frame` |
| `packets.marked`, `.markedText` | text, base | reverse video, as `gui.marked_frame` |
| `packets.ignored`, `.ignoredText` | base, faint | as `gui.ignored_frame` |
| `packets.hidden` | faint | hidden fields in the details tree: metadata |
| `conversation.client`, `.clientText` | clay wash, text | as `gui.stream.client` |
| `conversation.server`, `.serverText` | pine wash, text | as `gui.stream.server` |
| `filter.valid`, `.invalid`, `.deprecated` | success, error, warning washes | as `gui.color_filter_bg` |
| `filter.busy`, `.busyText` | raised, faint | an input waiting on a capture filter check |
| `filter.history`, `.bookmarkDisplay`, `.bookmarkCapture` | dim | glyphs with no meaning |
| `filter.bookmarkMatch` | success | the filter is saved |
| `filter.clear` | error | removal |
| `filter.apply` | accent | the primary action of the filter bar |
| `expert.error`, `.warn`, `.note` | error, warning, info washes | severities, the same washes as the error and Bad TCP rows |
| `expert.chat`, `.comment` | pine wash, ivy wash | below note; no role fits, so a syntax hue and a detail hue |
| `expert.none`, `.foreground` | deep, text | |
| `code.background`, `.text` | base, text | the Lua Debugger editor |
| `code.selection`, `.selectionText` | accent wash, text | a selection |
| `code.gutter`, `.gutterText` | deep, faint | |
| `code.pausedLine` | warning wash | paused: caution, as btop's paused process list |
| `code.string`, `.keyword`, `.number`, `.builtIn`, `.functionCall`, `.comment` | success, keyword, literal, type, info, faint | the syntax mapping; `builtIn` (`self`) takes the type row |
| `graphs` | steel, clay, pine, heather, ivy, rosewood, dusk, oxblood | no meaning, so no role colors (ember, brass, moss, firelight); the eight hues of Colorize Conversation |

### Coloring rules (`colorfilters`)

Wireshark 4.2's default rules, same names, filters and order. Every row is background, then foreground.

| Rule | Background | Text | Why |
|---|---|---|---|
| Bad TCP | warning wash | text | retransmissions, duplicate ACKs, zero windows: Wireshark's expert info rates most of them warnings or notes |
| HSRP State Change, Spanning Tree Topology Change, OSPF State Change | warning wash | text | a change |
| IPv4 TTL low or unexpected, IPv6 hop limit low or unexpected | warning wash | text | caution |
| ICMP errors | error wash | error | failure. Error rows also take ember text, a second signal beside the tint, like Wireshark's own red text on these rows |
| TCP RST, SCTP ABORT | error wash | error | a connection that failed |
| Checksum Errors | error wash | error | failure |
| TCP | dusk wash | text | ordinary traffic |
| TCP SYN/FIN | heather wash | text | kin to TCP, set apart |
| UDP | steel wash | text | |
| HTTP | pine wash | text | |
| ICMP | ivy wash | text | |
| ARP | clay wash | text | |
| SMB, DCERPC | rosewood wash | text | both Windows file and RPC traffic |
| Routing | oxblood wash | text | |
| Broadcast | base | dim | background noise, quiet, as Wireshark's own gray on white |
| System Event | deep | text | not network traffic; turned off (`!`) |

Ordinary protocols use the hues farthest from ember and brass (dusk, heather, steel, pine, ivy) for the common traffic. Clay, rosewood and oxblood sit near ember, so they go to ARP and rarer protocols, and error rows carry ember text as well.

### Preferences (`preferences`, Wireshark 4.x)

In 5.0 only the `gui.colorized_frame` rows still apply.

| Preference | Color | Why |
|---|---|---|
| `gui.active_frame.bg`, `.fg` | accent, on_accent | the selected packet is the cursor row, as in k9s. A firelight wash measured within 1 OKLab step of the brass and clay washes in Day, so it could not be told from a Bad TCP row |
| `gui.active_frame.style`, `gui.inactive_frame.style` | `FLAT` | `DEFAULT` ignores the colors and uses the system highlight |
| `gui.inactive_frame.bg`, `.fg` | accent, on_accent | still "you are here" with focus in another pane; one value for both |
| `gui.marked_frame.bg`, `.fg` | text, base | reverse video: marking carries no meaning of its own and must stand out over every rule |
| `gui.ignored_frame.bg`, `.fg` | base, faint | muted |
| `gui.stream.client.bg`, `.fg` | clay wash, text | Follow Stream: warm for the client |
| `gui.stream.server.bg`, `.fg` | pine wash, text | cool for the server |
| `gui.color_filter_bg.valid` | success wash | |
| `gui.color_filter_bg.invalid` | error wash | |
| `gui.color_filter_bg.deprecated` | warning wash | |
| `gui.colorized_frame.bg` | washes of oxblood, clay, ivy, pine, steel, dusk, heather, rosewood, then hover, deeper | View > Colorize Conversation 1 to 10: no meaning, so no role colors (ember, brass, moss, firelight). Eight detail and syntax hues, then two neutrals |
| `gui.colorized_frame.fg` | text, ten times | |

## Gaps and trade-offs

- Derived colors (5.0): Wireshark computes the hover tints, the Welcome Page header, links (the highlight raised to 4.5:1 against base, so a firelight wash comes out as a darker firelight, not a palette color), muted text, card surfaces, and the black or white text on the filter entry and accent fills (`contrastingText()`). A theme cannot set them.
- One theme per variant: the theme name and the appearance mode are global (`recent_common`), while the coloring rules are per profile, so the reader switches both. A single theme with Day as `light` and Night as `dark` would follow the system mode, but the build renders one variant per file.
- The title bar is native on Linux and Windows 10; macOS and Windows 11 tint it with `palette.window`.
- Wireshark 4.x has no UI theme: menus, panes, the details tree, the bytes view and their selection follow the system (the Qt platform theme). The filter entry's text and the hover tint are Wireshark's own there too.
- The washes are close together by design (wash strength 0.16 Day, 0.2 Night); protocol rows read as soft tints, and the Protocol column is the second signal.
- The scene cannot show: marked and ignored packets (no command-line switch for them), the invalid and deprecated filter states, Follow Stream, Colorize Conversation, the inactive selection, expert backgrounds, graphs, the Lua Debugger, and the routing, SMB/DCERPC, RST and TTL rules.
- The System Event rule (`systemd_journal || sysdig`) is turned off with `!`. Wireshark 5.0 registers those protocols only in Stratoshark, so the rule fails to compile and 5.0 shows an error at every start; 5.0's own default rules dropped it. A rule marked `!` is skipped in 4.x and 5.0 alike. It only ever matched journal and sysdig captures.

## Research

- Wireshark 5.0.0 source (tag `v5.0.0`): `resources/themes/README.md` and `theme.schema.json` (sections and keys), `ui/qt/utils/theme_manager.cpp` (the color sections: `brand`, `accent`, `expert`, `packets`, `conversation`, `palette`, `filter`, `code`, `border`; the README's top-level `separator` is `border.separator` in the code), `ui/recent.c` (`gui.theme_name` and `gui.color_scheme` in `recent_common`), `epan/color_filters.c` (legacy `colorfilters` read when there is no `coloring_rules.jsonc`), `ui/qt/utils/themes/legacy_color_prefs_migration.cpp` (only the Default profile's color preferences become a "Personal (Migrated)" theme), `epan/prefs.c` (`gui.colorized_frame.*` still registered), `doc/wsug_src/wsug_customize.adoc` (Themes chapter), `doc/Wireshark_Release_Notes.adoc`.
- Wireshark 4.2 source: `epan/color_filters.c` (the `@name@filter@[bg][fg]` line format, 16-bit channels, `#` lines skipped), `epan/prefs.c` (every `gui.*` color preference, `rrggbb` values, the `DEFAULT`/`FLAT`/`GRADIENT` styles), `ui/qt/packet_list.cpp` (styles other than `DEFAULT` apply the selection colors), `ui/qt/models/packet_list_model.cpp` (ignored, then marked, then the coloring rule), `ui/qt/widgets/syntax_line_edit.cpp` (filter entry colors).
- Wireshark 5.0 bundles Catppuccin, Solarized and Tokyo Night themes (`resources/themes/`): read for which sections a full theme sets; their colors were not taken. Dracula-inspired Wireshark profile (github.com/Anonymous-25/dracula-wireshark): a copied profile folder is the practical install for the rules.

## Screenshot recipe

- Wireshark needs no login or license (GPL-2.0, https://www.wireshark.org/about.html). Reading a capture file needs no capture rights.
- No 5.0 package exists for Ubuntu noble: the `ppa:wireshark-dev/stable` PPA has 4.6.9 and its nightly PPA 5.1 development builds. The recipe builds 5.0.0 from Wireshark's source release (`wireshark-5.0.0.tar.xz`, SHA-256 from `SIGNATURES-5.0.0.txt`) with the noble Qt 6.4 packages, the Wireshark GUI only.
- The recipe selects the theme and the appearance mode by writing `gui.theme_name` and `gui.color_scheme` to `recent_common`, what **Preferences** > **Appearance** > **Theme** stores, and opens the profile with `-C "Inglenook Day"` (or Night) instead of picking it from the status bar: neither tested by hand.
- The scene sets `QT_QPA_PLATFORMTHEME=gtk3`, as for 4.x; it changes no theme color.
- The scene turns on TCP checksum checks (`-o tcp.check_checksum:TRUE`, off by default) so the bad checksum row gets its rule, applies a display filter that keeps every packet so the filter entry shows its valid state, selects packet 14, and sets the font with `-o gui.qt.font_name`.
- The capture is written by `build/photograph/scenes/app/wireshark/capture.py`: fixed addresses, times and payloads, the same bytes every run.
