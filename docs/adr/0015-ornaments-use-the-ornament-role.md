# Ornaments use the ornament role: ivy by day, firelight by night

Amends the color rule in [ADR 0014](0014-ornaments-where-they-add-no-install-step.md) and the "not decoration" line of [ADR 0004](0004-one-accent-firelight.md).

ADR 0014 drew every ornament in a color with no role, and the preview site used oxblood. On the preview, oxblood became the first color a visitor sees, so the site read as oxblood rather than firelight. On Day it also got lost where the frame corners reached over the wood wallpaper.

Ornaments now use a role of their own, `ornament`, which points at ivy in Day and firelight in Night. Night is a library by the fire, and firelight filigree is the look the theme started with. Day is a cabin with plants on the sill, and ivy stands out against the warm wallpaper instead of blending into it. Frame corners sit inside their panel, on its solid surface, and the panel pads its content clear of them.

## Considered options

- **Keep oxblood.** Turned down: it took over the look of the preview site.
- **Firelight in both variants.** Turned down: on Day it blends into the wood, as oxblood does.
- **A lighter green on Day (the ivy wash).** Turned down: it all but disappears on a light panel.
- **Pine or a neutral on Day.** Turned down: pine already means a reference, and a neutral reads as an engraving rather than something cozy.

## Consequences

- An ornament is drawn in `{{ornament}}`. A large ornament behind content, such as Telegram's tiled backdrop, keeps an oxblood or ivy wash, never `{{ornament|wash}}`: on Night that is a firelight wash, which is the selection.
- Firelight on Night now also draws ornaments. An ornament is never interactive and never has text on it, so it cannot be mistaken for "you are here". Everything else in ADR 0004 stands.
- An ornament never goes over a wallpaper. It sits on a solid surface.
- Adding the role is a minor palette change: 1.1.0.
