# FreeCAD: color mapping

For maintainers. The install guide is [README.md](README.md).

Each variant is one preference pack, shipped as its own add-on folder (`dist/<variant>/inglenook-<variant>/`) that the reader copies into FreeCAD's `Mod` folder. FreeCAD finds a pack through the folder's `package.xml`; `<type>Theme</type>` puts it in the **Theme** list under **Preferences** > **General**. Picking it there runs `PreferencePack::apply`: FreeCAD merges `<name>/<name>.cfg` into the user settings, then runs `<name>/post.FCMacro`.

A pack has three files:

- `<name>.cfg`: the text and true/false settings. It picks FreeCAD's own stylesheet (`FreeCAD.qss`), names the theme, turns the 3D view background to a simple color, and sets the Spreadsheet colors (FreeCAD keeps those as `#rrggbb` text).
- `parameters/<name>.yaml`: the style parameters `FreeCAD.qss` reads. FreeCAD loads `qss:parameters/<Theme>.yaml`, and every pack folder is on the `qss:` search path, so the file is found by the theme's name. Every parameter the stylesheet uses is set, all to palette colors, so FreeCAD's built-in `darken()`, `lighten()` and `blend()` defaults never produce a color the palette lacks.
- `post.FCMacro`: the colors FreeCAD keeps as whole numbers (`FCUInt`, `0xRRGGBBAA` in decimal). The build has no filter for that number, so the macro holds `#rrggbb` hex from the palette and converts it when the pack is applied. FreeCAD's own FreeCAD Classic pack uses a `post.FCMacro` the same way, to set what its `.cfg` cannot.

## Color mapping

### Interface (`parameters/<name>.yaml`)

| App setting | Color | Why |
|---|---|---|
| `PrimaryColor`, `GeneralBackgroundColor` | deep | Main window, docks, Model tree and Property view: panels around the 3D view |
| `GeneralAlternateBackgroundColor` | deep | No striping in lists; calm surface |
| `DialogBackgroundColor`, `GroupboxBackgroundColor` | base | Dialogs and the Tasks panel are content |
| `3DViewBackgroundRefColor`, `ActiveTabBackgroundColor` | base | The selected tab joins the 3D view below it |
| `MenuBackgroundColor`, `TextEditFieldBackgroundColor`, `CheckBoxBackgroundColor`, `RadioButtonBackgroundColor` | raised | Lifted surfaces: menus and inputs |
| `ButtonTopBackgroundColor`, `ButtonBottomBackgroundColor`, `DefaultButton*BackgroundColor` | raised | Both ends of FreeCAD's button gradient are the same color, so buttons are solid |
| `CheckedButton*BackgroundColor`, `ToolButtonCheckedBackground`, `PrimaryColorDarken2`, `GeneralBackgroundHoverColor`, `ButtonBackgroundHooverColor`, `AccentHoverColor` | hover | Hovered, pressed and checked |
| `GeneralDisabledBackgroundColor`, `ScrollbarBackgroundColor`, `GeneralHeaderBackgroundColor`, `TabbarBackgroundColor`, `InActiveTabBackgroundColor` | deeper | The most recessed surfaces |
| `GeneralBorderColor`, `ButtonBorderColor`, `GroupboxBorderColor`, `GeneralGridLinesColor`, `ToolButtonCheckedBorderColor` | line | `FreeCAD.qss` also draws the toolbar's edges in `GeneralBorderColor` |
| `GeneralBorderHoverColor`, `ButtonBorderHooverColor`, `CheckBoxBorderColor`, `RadioButtonBorderColor` | faint | Edges that must read on a raised surface |
| `TextForegroundColor` | text | |
| `TextDisabledColor` | faint | |
| `AccentColor`, `DefaultButtonBorderColor`, `TextUrlColor` | accent | Focus, the default button, links |
| `AccentBackgroundColor`, `TextSelectBackgroundColor` | accent wash | Selected rows, menu items and text: the selection is a firelight wash |
| `SketcherFullyConstrainedColor` | success | |
| `SketcherConflictingConstraintsColor`, `SketcherMalformedConstraintsColor`, `SketcherSolverFailedColor` | error | |
| `SketcherRedundantConstraintsColor` | warning | |
| `SketcherPartiallyRedundantConstraintsColor` | info | |
| `SketcherUnderConstrainedColor`, `SketcherEmptySketchColor` | text | Normal states |
| `StylesheetIconsColor` | `darkgray` (Day), `lightgray` (Night), from `values.json` | Not a color: it names one of FreeCAD's built-in sets of checkbox, radio and arrow images (`images_classic/check-mark-<set>.svg`). Kept in `values.json` as a name |

### 3D view and the rest (`post.FCMacro`)

| App setting | Color | Why |
|---|---|---|
| `View/BackgroundColor` (and `2` to `4`) | base | The 3D view is where content lives; all four are set so a gradient, if turned back on, stays one color |
| `View/SelectionColor`, `View/HighlightColor` (preselection) | accent | "You are here": what is picked and what the pointer is on |
| `View/DefaultShapeColor` | faint | New shapes: a quiet neutral that the 3D view's lighting shades |
| `View/DefaultShapeLineColor`, `DefaultShapeVertexColor` | text | Edges and vertices read on faint faces in both variants |
| `View/BoundingBoxColor`, `CursorTextColor` | dim | |
| `View/AnnotationTextColor`, `CbLabelColor`, `AxisLetterColor` | text | |
| `View/AxisXColor`, `AxisYColor`, `AxisZColor` | ANSI red, green, blue | The usual X red, Y green, Z blue, through the terminal mapping (ember, moss, steel) |
| `View/SketchEdgeColor`, `SketchVertexColor`, `EditedEdgeColor`, `EditedVertexColor` | text | Sketch geometry is content |
| `View/ConstructionColor`, `Draft/constructioncolor` | info | Construction lines are helpers, not content |
| `View/ExternalColor`, `NonDrivingConstrDimColor`, `PartDesign/DefaultDatumLineColor` | reference | External geometry, reference dimensions and datums are references |
| `View/InternalAlignedGeoColor` | type | |
| `View/InvalidSketchColor` | error | |
| `View/FullyConstrained*` | success | A fully constrained sketch is done |
| `View/ConstrainedDimColor`, `ConstrainedIcoColor` | literal | Dimensions are numbers |
| `View/ExprBasedConstrDimColor` | keyword | Driven by an expression |
| `View/DeactivatedConstrDimColor` | faint | Switched off |
| `View/CursorCrosshairColor`, `CreateLineColor`, `Draft/snapcolor` | accent | Where the pointer is |
| `NaviCube/BaseColor`, `EmphaseColor`, `HiliteColor` | raised, text, accent | A lifted cube, its labels, the face under the pointer |
| `TreeView/TreeActiveColor` | accent wash | The active body is "you are here" |
| `TreeView/TreeEditColor` | warning wash | The object being edited is a change in progress |
| `Themes/ThemeAccentColor1` to `3` | accent | The overlay stylesheet reads them |
| `OutputWindow/colorText`, `colorLogging`, `colorWarning`, `colorError`, `colorCriticalText` | text, dim, warning, error, error | Report view |
| `Editor/Text`, `Operator`, `Python output` | text, dim, dim | Python console and macro editor; FreeCAD keeps `00` in the alpha byte here |
| `Editor/Keyword`, `Number`, `String`, `Character`, `Class name`, `Define name` | keyword, literal, success, success, type, info | Syntax mapping |
| `Editor/Comment`, `Block comment` | faint | |
| `Editor/Python error`, `Breakpoint` | error | |
| `Editor/Bookmark` | info | |
| `Editor/Current line highlight` | hover | |
| `Sketcher/General/GridLineColor`, `GridDivLineColor`, `Draft/gridColor` | line | |
| `Measure/Appearance/DefaultLineColor`, `DefaultTextColor`, `DefaultTextBackgroundColor` | text, text, raised | A measurement is a label on a lifted chip |
| `TechDraw/Colors/Background` | deep | Behind the drawing page |
| `TechDraw/Colors/SelectColor`, `PreSelectColor` | accent | |
| `TechDraw/Colors/NormalColor`, `HiddenColor`, `Hatch`, `GeomHatch` | text, dim, dim, dim | |
| `TechDraw/Colors/FaceColor`, `CutSurfaceColor`, `LightTextColor` | raised | |
| `TechDraw/Decorations/*` | text, dim for center lines | |

### Spreadsheet (`<name>.cfg`)

| App setting | Color | Why |
|---|---|---|
| `TextColor`, `PositiveNumberColor`, `NegativeNumberColor` | text | Numbers are content; a minus sign already marks a negative number |
| `AliasedCellBackgroundColor` | reference wash | An alias is a name other cells refer to |

## Gaps and trade-offs

- `FreeCAD.qss` sets a few colors directly, with no parameter: links in labels (`QLabel[haslink="true"]`), the red frame of an input with a wrong value, the `QLCDNumber` background, and the hover of the overlay buttons. Shipping a copy of the 2800-line stylesheet to change them would tie the port to one FreeCAD release, so they keep FreeCAD's colors.
- The overlay stylesheet (`Freecad Overlay.qss`, used only when **Activate overlay panels** is on) has one fixed hint color.
- BIM, CAM and FEM object colors are not set: they are object colors, not interface colors, and stay as the reader or an earlier theme set them.
- Shape colors are saved in each document, so `DefaultShapeColor` shows only on new shapes. The scene builds its part when it starts, so the shot shows it.
- The checkbox and arrow images are FreeCAD's own gray sets, not palette colors.
- `post.FCMacro` runs only when the theme is picked in the list. Copying a newer version over an applied pack changes the stylesheet parameters at once but not the macro's colors until the theme is picked again; the README says so under Troubleshooting.
- The scene cannot show the Sketcher, TechDraw, Spreadsheet, NaviCube hover, preselection, or the macro editor; their mappings follow the same roles as what it shows.

## Research

- FreeCAD's own themes are the reference: `src/Gui/PreferencePacks/FreeCAD Dark/FreeCAD Dark.cfg` and `FreeCAD Light.cfg` pick `FreeCAD.qss` and name a theme, whose style parameters live in `src/Gui/Stylesheets/parameters/<Theme>.yaml`. `Gui::Application::initStyleParameterManager` loads `qss:parameters/<Theme>.yaml`; `PreferencePack`'s constructor puts each pack folder on the `qss:` search path (FreeCAD 1.1 and 26.3 alike). `FreeCAD Classic` shows `post.FCMacro`.
- `ParameterGrp::GetUnsigned` reads `FCUInt` values with `strtoul` in base 10 only, so hex cannot go in the `.cfg`.
- Catppuccin's FreeCAD port (catppuccin/freecad, by scarcekoi) ships a full custom `.qss` per flavor plus a `.cfg`, installed through the Addon Manager. FreeCAD's first-party theme repo (FreeCAD/FreeCAD-themes) does the same, and its newer themes add a `parameters/<name>.yaml`. Method taken: one preference pack per variant, `<type>Theme</type>` so it shows in the Theme list, and covering the View, Editor, OutputWindow and workbench color groups. Not taken: a forked stylesheet, since FreeCAD's own `FreeCAD.qss` reads every color it needs from parameters.
- FreeCAD 1.1 and later keep user data in a versioned folder (`v1-1`, `v26-3`); `App.getUserAppDataDir()` prints the one in use, so the README asks the reader to run it rather than listing every path.

## Screenshot recipe

- FreeCAD needs no login or license (LGPL, [freecad.org](https://www.freecad.org/)).
- The recipe uses the official AppImage from FreeCAD's GitHub release, extracted, since the Flatpak cannot run in the Photographer's container.
- `apply` copies the pack into `Mod` as the README does, then runs `scenes/app/freecad/apply.py` in place of picking the theme in **Preferences** > **General** > **Theme**: it merges the `.cfg` and runs `post.FCMacro`, as `PreferencePack::apply` does. Not tested by hand.
- `stage` turns off the Start page, update checks and navigation animations, shows log lines in the Report view, and sets the editor font.
