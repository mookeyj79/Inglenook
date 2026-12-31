# Flameshot: color mapping

For maintainers. The install guide is [README.md](README.md).

One template, `template/flameshot.ini`, builds the `[General]` color keys of `flameshot.ini` for each variant. Flameshot has four color settings and no theme file, so the port is Tier 3: the accent, a neutral for the active tool, and the palette as pen colors.

## Color mapping

| App setting | Color | Why |
|---|---|---|
| `uiColor` (selection frame and handles, every tool button, the side panel button) | accent | The selection is "you are here"; the buttons are drawn in the same color and Flameshot gives no way to split them |
| `contrastUiColor` (the button of the tool in use) | on_accent | The inverse of an accent fill: the active tool reads as a pressed button, and Flameshot picks a dark or light icon to suit it |
| `drawColor` (the pen color at first use) | ember | The color itself, not the error role: Flameshot's own pen starts as a red, and ember is the palette's closest |
| `userColors` (the color wheel) | picker, then ember, clay, brass, moss, ivy, pine, steel, dusk, heather, rosewood, oxblood, text, base | Pen colors are about the colors themselves, so the named colors in hue order. Firelight is left out: it is the accent and never decoration. `text` and `base` give a dark and a light pen in both variants |
| Button hover | computed by Flameshot from `uiColor` | Not a setting |
| Tool button icons | pure black or white, picked by Flameshot | Not a setting |
| Area outside the selection | black at `contrastOpacity` | Not a color setting; left at the user's value |

## Gaps and trade-offs

- `uiColor` colors both the selection frame and every tool button, so the accent covers more than focus here. Flameshot offers no split; the alternative, a neutral frame, would lose the one "you are here" mark the capture screen has.
- Button icons are `Qt::white` or `Qt::black` (`capturebutton.cpp`, chosen by `ColorUtils::colorIsDark`). Day's firelight is dark enough to get white icons; Night's gets black ones. Neither can be a palette neutral.
- Button hover is `ColorUtils::contrastColor(uiColor)`: the button color shifted 30 lighter or 45 darker per channel. It is computed, not a palette color, and no setting changes it.
- The darkened area outside the selection is a translucent black overlay (`drawInactiveRegion`). Its opacity is a setting, not a color, and the theme stays out of it.
- `drawColor` is rewritten by Flameshot every time the user picks a pen color. The theme sets the first one only.
- The configuration window, dialogs and tray menu are Qt widgets in the system style.
- `userColors` accepts 3 to 17 entries (`UserColors(3, 17)` in `confighandler.cpp`); the port uses 14, `picker` included.
- **Colors the screenshots cannot show:** button hover (the pointer stays off every button), and the color wheel (it opens only while the right button is held).

## Research

- [Flameshot README, "Config file"](https://github.com/flameshot-org/flameshot#config-file): the file's path on Linux and Windows.
- [`flameshot.example.ini` at v12.1.0](https://github.com/flameshot-org/flameshot/blob/v12.1.0/flameshot.example.ini): the key names, `[General]`, and that colors are hex codes or W3C names; `userColors` takes `picker` for a custom color picker.
- Flameshot source at v12.1.0: `src/utils/confighandler.cpp` (the defaults and the `userColors` bounds), `src/widgets/capture/capturewidget.cpp` (where `uiColor` and `contrastUiColor` are used: buttons, the selection, the active tool), `src/widgets/capture/capturebutton.cpp` and `src/utils/colorutils.cpp` (icon color and hover), `src/main.cpp` (`flameshot config --maincolor` and `--contrastcolor` set the same two keys).
- [Qt `QSettings` platform notes](https://doc.qt.io/qt-6/qsettings.html#platform-specific-notes): an INI settings file sits in `$HOME/.config/` on macOS as on Linux.
- Catppuccin has no Flameshot port. [Nord for Flameshot](https://github.com/amayer5125/nord-flameshot) (MIT) is a `flameshot.ini` with `uiColor`, `contrastUiColor`, `userColors` and `drawColor`, merged into the user's file. Taken: the same four keys and the merge install. Its colors are not used.

## Screenshot recipe

- Flameshot is free software (GPL-3.0) and needs no login or license.
- `screenshot.json` installs Ubuntu resolute's `flameshot` package, pinned by the snapshot in `build/photograph/pins.json`.
- **apply** copies the variant's file to `~/.config/flameshot/flameshot.ini` (Install step 4, a fresh install). The merge in steps 5 to 8 is not tested by hand.
- **stage** runs `build/photograph/scenes/app/flameshot/stage.sh`: it adds settings to `[General]` that turn off the help text, tray icon and notifications, and sets the pen width. No color changes. It leaves out `checkForUpdates`: Ubuntu resolute's 13.3.0 does not know that key, and opens **Resolve configuration errors** instead of the capture screen.
- **launch** runs `run.sh`: `flameshot gui --region` opens the capture screen with a fixed area selected over the wallpaper, then `r` picks the rectangle tool and xdotool drags one rectangle in the pen color. The capture screen covers the whole screen, so the shot is the full screen.
