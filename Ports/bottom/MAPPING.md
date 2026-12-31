# bottom: color mapping

For maintainers. The install guide is [README.md](README.md).

One TOML file per variant, holding only `[styles.*]` tables, which the reader pastes into `bottom.toml`. bottom starts from its default theme and lays every style set in the config on top, so every style key it reads is set.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `widgets.bg_color` (0.15+) | base | Solid surface. Older versions skip it and keep the terminal's background |
| `widgets.border_color` | line | Borders carry no meaning |
| `widgets.selected_border_color` | accent | The widget with focus: "you are here" |
| `widgets.widget_title`, `widgets.text` | text | |
| `widgets.selected_text` | text on an accent wash | The selected table row, as btop's selected process |
| `widgets.disabled_text` | faint | |
| `widgets.thread_text` | dim | Threads are supporting rows under their process |
| `tables.headers` | info, bold | Column names, as keys are steel in the syntax mapping. Bold, as bottom's own default |
| `graphs.graph_color` (axes, scale labels) | faint | Metadata |
| `graphs.legend_text` | dim | Supporting text |
| `cpu.all_entry_color` | text | A label, not a series |
| `cpu.avg_entry_color` | info | CPU activity, in progress, as btop's CPU graph |
| `cpu.cpu_core_colors` | pine, heather, dusk, rosewood, clay | Series only tell cores apart, so they use colors with no status meaning. bottom cycles the list past five cores |
| `memory.ram_color` | rosewood | As btop's "used" |
| `memory.cache_color` | dusk | As btop's "cached" |
| `memory.swap_color` | heather | |
| `memory.arc_color` | pine | ZFS builds only |
| `memory.gpu_colors` | the core list | GPU builds only |
| `network.rx_color`, `rx_total_color` | pine | As btop's download |
| `network.tx_color`, `tx_total_color` | heather | As btop's upload |
| `temp_graph.temp_graph_colour_styles` | clay first, then the core list | A warm color for heat, as btop |
| `disk_io_graph.read_colours` | pine, dusk, clay | Read is the download side |
| `disk_io_graph.write_colours` | heather, rosewood, steel | Write is the upload side |
| `battery.high_battery_color` | success | |
| `battery.medium_battery_color` | warning | Below 50% |
| `battery.low_battery_color` | error | Below 10% |

## Gaps and trade-offs

- The style for a search that is not valid (`invalid_query_style`) has no config key. It stays ANSI red, which is ember in any terminal running an Inglenook port.
- `widget_border_type` and `bar_type` are shapes, not colors, and are left to the reader.
- Not in the shots: the battery, disk table, disk I/O and temperature graphs, ZFS and GPU colors, threads, disabled text, and network lines with traffic (the scene's machine has none, so the network graph is flat at zero).
- Every graph line in the shots is flat: the scene's machine does the same work on every update so the shot holds still (see below).

## Research

- [Catppuccin](https://github.com/catppuccin/bottom): one TOML file per flavor with only `[styles]` tables, pasted into `bottom.toml`. The same install method here. It leaves `bg_color` unset; this port sets it, since the theme is solid.
- bottom source at 0.15.0 (`src/options/config/style.rs` and `style/*.rs`): the full key list, `color` and `colour` both accepted, config styles laid over the default theme, and `widgets.bg_color` and `disk_io_graph` (not yet in the styling docs).
- `[styles]` takes hex strings, which is what the build writes.

## Screenshot recipe

- bottom needs no login or license (MIT).
- The recipe installs the 0.15.0 `.deb` from the GitHub release, checked against its SHA-256. proot comes from the pinned Ubuntu snapshot. The host is the GNOME Terminal port.
- bottom shows live data, so the scene (`build/photograph/scenes/cli/bottom/`) gives it a fixed machine: `machine.py` builds a small `/proc` and `/sys` that proot (its seccomp shortcut off: with it, 5.4 on Ubuntu 26.04 misses every file opened after the start) lays over the real ones. `/proc/stat` and each process's `stat` are FIFOs, and each read adds the same ticks as the last, so every percentage bottom works out is the same on each update and every graph line is flat. That makes the shot independent of timing: once the oldest sample leaves the 30 second window, the screen holds still. taskset holds btm to four real CPUs to match the machine's four.
- Apply appends the theme file to `bottom.toml`, as the README's step 4. Stage appends the update rate, the time window, `no_write`, and a layout (CPU; memory and network; temperatures and processes) with the process list focused: not tested by hand.
