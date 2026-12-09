# Wireshark: color mapping

For maintainers. The install guide is [README.md](README.md).

The port is a configuration profile per variant: `colorfilters` (the packet list coloring rules) and `preferences` (the `gui.*` color preferences). Rows take their colors as 16-bit channels, hence `|rgb16` and `|wash|rgb16`; preferences take `rrggbb`, hence `|nohash`.

## Color mapping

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
| System Event | deep | text | not network traffic |

Ordinary protocols use the hues farthest from ember and brass (dusk, heather, steel, pine, ivy) for the common traffic. Clay, rosewood and oxblood sit near ember, so they go to ARP and rarer protocols, and error rows carry ember text as well.

### Preferences (`preferences`)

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

- Wireshark has no UI theme in 4.x: menus, panes, the details tree, the bytes view and their selection follow the system (the Qt platform theme). Tier 2 for that reason.
- The filter entry's text is chosen by Wireshark (`ColorUtils::contrastingTextColor`), plain black or white.
- The packet list's hover tint is a system-derived color (`ColorUtils::hoverBackground`).
- Uncolored rows keep the system list background. Every default rule is colored, so few rows are.
- The washes are close together by design (wash strength 0.16 Day, 0.2 Night); protocol rows read as soft tints, and the Protocol column is the second signal.
- Wireshark 5.0 replaced the `gui.*` color preferences with JSONC themes (`ui/qt/utils/themes/`). It still reads a profile's legacy `colorfilters` and converts it to `coloring_rules.jsonc`, but migrates the color preferences only from the Default profile's `preferences`. A 5.0 theme file would be a separate port target.
- The scene cannot show: marked and ignored packets (no command-line switch for them), the invalid and deprecated filter states, Follow Stream, Colorize Conversation, the inactive selection, and the routing, SMB/DCERPC, RST, TTL and System Event rules.

## Research

- Wireshark 4.2 source: `epan/color_filters.c` (the `@name@filter@[bg][fg]` line format, 16-bit channels, `#` lines skipped), `epan/prefs.c` (every `gui.*` color preference, `rrggbb` values, the `DEFAULT`/`FLAT`/`GRADIENT` styles), `ui/qt/packet_list.cpp` (styles other than `DEFAULT` apply the selection colors), `ui/qt/models/packet_list_model.cpp` (ignored, then marked, then the coloring rule), `ui/qt/widgets/syntax_line_edit.cpp` (filter entry colors).
- Wireshark 5.0 source: `ui/qt/utils/themes/legacy_color_prefs_migration.cpp` and `epan/color_filters.c` (what 5.0 does with a 4.x profile).
- Dracula-inspired Wireshark profile (github.com/Anonymous-25/dracula-wireshark): ships a profile folder with its own `colorfilters` and an installer script. Learned that a copied profile folder is the practical install; their larger rule set was not taken. Catppuccin, Nord and Gruvbox have no Wireshark port.

## Screenshot recipe

- Wireshark needs no login or license (GPL-2.0, https://www.wireshark.org/about.html). Reading a capture file needs no capture rights.
- The recipe opens the profile with `-C "Inglenook Day"` (or Night) instead of picking it from the status bar: not tested by hand.
- The scene sets `QT_QPA_PLATFORMTHEME=gtk3` so Wireshark's window follows the variant's GTK mode (Adwaita or Adwaita dark), as the Photographer's frame does. It changes no theme color.
- The scene turns on TCP checksum checks (`-o tcp.check_checksum:TRUE`, off by default) so the bad checksum row gets its rule, applies a display filter that keeps every packet so the filter entry shows its valid state, selects packet 14, and sets the font with `-o gui.qt.font_name`.
- The capture is written by `build/photograph/scenes/app/wireshark/capture.py`: fixed addresses, times and payloads, the same bytes every run.
