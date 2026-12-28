# server-motd: color mapping

For maintainers. The install guide is [README.md](README.md).

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `border` | line | The box lines are borders and carry no meaning |
| `title` | accent (firelight) | The banner is the host name: which machine you just logged into, a literal "you are here". server-motd forces bold |
| `heading` | text | Module titles are content; server-motd forces bold, which sets them apart from rows |
| `label` | dim | Row labels (`Updates`, `Sessions`) are supporting text |
| `info` | text | Values with no status are content |
| `ok` | success (moss) | |
| `warn` | warning (brass) | |
| `crit` | error (ember) | |
| `unavailable` | error (ember) | A module that failed. The `UNAVAILABLE:` text is the second signal beside color |

## Gaps and trade-offs

- Tier 1: the `[colors]` table has nine parts and the port sets all nine. The background and the padding between columns are the terminal's, as with eza.
- `crit` and `unavailable` share ember: both are failures. They differ in text (a value versus `UNAVAILABLE: ...`).
- `border` in `line` is quiet by design and has no contrast floor. On a terminal that is not Inglenook's, the box may read faint.
- The login hook the Ansible role installs (`50-server-motd`) runs `--config` only, so `--colors` reaches a manual run or a theme manager, not the login banner. The README leads with pasting into `config.toml` for that reason.
- The screenshots show the stock terminal theme behind server-motd (Adwaita light and dark), since the Photographer's GNOME Terminal is not themed for a cli port.

## Research

- No Catppuccin, Nord, Dracula, Gruvbox or Rose Pine port exists: `[colors]` is new in server-motd (PR mookeyj79/Server-MOTD#53, its ADR 0003 explains why colors live in the config, not the environment: `update-motd.d` runs before the user's profile).
- The table's keys, the `#rrggbb` format and the `--colors` overlay are from `docs/configuration.md` on that branch. `title` and `heading` are always bold (`_BOLD_KEYS` in `render.py`). An unknown key or a bad value is a warning, and `check` fails on it; the dist files pass `server-motd check --no-probe --colors`.
- The dist file holds only the table, so one file serves both `--colors` and a paste into `config.toml`.

## Screenshot recipe

- server-motd needs no login or license (MIT, [LICENSE](https://github.com/mookeyj79/Server-MOTD/blob/master/LICENSE)).
- The recipe installs server-motd from Git at the PR #53 head commit, with its dependencies from the role's hash-pinned lockfile, until the first release with `[colors]` is out. The lockfile also installs the released server-motd, which has the same version number, so the Git install is forced: without that, pip keeps the release, which has no `--colors`. Move the pin to that release then.
- The scene uses `--colors`, not a paste into `config.toml`: the Photographer's user cannot write `/etc/server-motd/`. Both read the same table. The paste path is not tested by hand.
- Every row is fixed: `updates` reads a staged update-notifier summary with no reboot file (warn, crit, ok), `logins` finds no sessions in the container (info), and a Sonarr module points at a closed local port (unavailable, `Connection refused`). Live modules (uptime, load, memory, disks, ips) are left out, since the container's values change between takes. `--width 66` keeps one column, so the unavailable reason is cut with an ellipsis, as server-motd does on a narrow terminal.
