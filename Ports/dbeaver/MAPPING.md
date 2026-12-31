# DBeaver: color mapping

For maintainers. The install guide is [README.md](README.md).

The port is one preferences archive per variant, for DBeaver's own **File** > **Import** > **DBeaver** > **Preferences** wizard. The archive holds three Eclipse preference files that the wizard copies into the workspace's `.metadata/.plugins/org.eclipse.core.runtime/.settings` folder:

- `org.eclipse.ui.workbench.prefs`: DBeaver's color definitions (the entries under **Colors and Fonts**), as `id=r,g,b`.
- `org.eclipse.ui.editors.prefs`: the text editor colors every DBeaver editor reads (background, selection, current line, occurrences).
- `org.eclipse.e4.ui.css.swt.theme.prefs`: the DBeaver theme, **Light** for Day and **Dark** for Night, so the window frame matches the variant.

## Color mapping

### SQL editor (`org.jkiss.dbeaver.sql.editor.color.*`)

| App setting | Color | Why |
|---|---|---|
| `text.background` | base | |
| `text.foreground` | text | |
| `disabled.background` | deep | the editor when its connection is closed |
| `keyword.foreground` | keyword | |
| `datatype.foreground` | type | |
| `function.foreground` | info | functions |
| `string.foreground` | success | strings |
| `number.foreground` | literal | |
| `comment.foreground` | faint | |
| `delimiter.foreground` | dim | punctuation (`;`, statement delimiters) |
| `table.foreground`, `table.alias.foreground`, `schema.foreground` | reference | names that point at objects |
| `column.foreground`, `column.derived.foreground`, `composite.field.foreground` | info | the closest row is keys and properties |
| `parameter.foreground`, `sqlVariable.foreground` | tag | `:name` and `${var}` placeholders read like annotations |
| `command.foreground` | tag | DBeaver's `@set`, `@include` control commands |
| `semanticError.foreground` | error | invalid |
| `aiSuggestion.foreground`, `aiSuggestion.background` | faint, base | inline suggestions are placeholder text |
| `org.jkiss.dbeaver.ui.general.color.warning.foreground` | warning | |
| `org.jkiss.dbeaver.ui.general.color.error.foreground` | error | |

### Result grid (`org.jkiss.dbeaver.sql.resultset.color.*`)

| App setting | Color | Why |
|---|---|---|
| `selection.background`, `selection.foreground` | accent wash, text | the selection is a firelight wash |
| `cell.odd.background` | raised | alternating rows, as in qBittorrent |
| `preview.background` | raised | the value preview panel |
| `cell.modified.background` | warning wash | change |
| `cell.new.background` | success wash | addition |
| `cell.deleted.background`, `cell.error.background` | error wash | removal, failure |
| `cell.readonly.background` | deep | recessed, no meaning |
| `cell.matched.background` | steel wash | every search match |
| `lines.normal` | line | |
| `lines.selected` | accent | the frame around the selected cells is "you are here" |
| `header.background`, `header.foreground` | deep, text | |
| `header.selected.background` | hover | |
| `header.border` | line | |
| `null.foreground` | faint | `[NULL]` is a placeholder |
| `string.foreground` | text | the content; DBeaver's default keeps it plain too |
| `numeric.foreground`, `datetime.foreground` | literal | |
| `boolean.foreground` | keyword | |
| `binary.foreground` | dim | |

The data type colors show only when **Colorize data types** is on in the results grid settings.

### Other DBeaver colors

| App setting | Color | Why |
|---|---|---|
| `org.jkiss.dbeaver.ui.general.accent` | accent | |
| `org.jkiss.dbeaver.ui.general.color.blue.background` | info wash | |
| `org.jkiss.dbeaver.ui.general.color.yellow.background` | warning wash | |
| `org.jkiss.dbeaver.ui.general.color.green.background` | success wash | |
| `org.jkiss.dbeaver.color.readOnly.foreground` | warning | read-only labels are a caution |
| `org.jkiss.dbeaver.txn.color.committed.background` | success wash | transaction log |
| `org.jkiss.dbeaver.txn.color.reverted.background` | error wash | |
| `org.jkiss.dbeaver.txn.color.transaction.background` | warning wash | |

### Text editor (`org.eclipse.ui.editors.prefs`)

| App setting | Color | Why |
|---|---|---|
| `AbstractTextEditor.Color.Background`, `Foreground` | base, text | the grid's background and text come from these too |
| `AbstractTextEditor.Color.SelectionBackground`, `SelectionForeground` | accent wash, text | |
| `AbstractTextEditor.Color.FindScope` | steel wash | |
| `currentLineColor` | raised | as VS Code's line highlight |
| `lineNumberColor` | faint | |
| `printMarginColor`, `stickyLinesSeparatorColor` | line | |
| `hyperlinkColor` | accent | |
| `matchingTagIndicationColor` | accent wash | matching bracket, as VS Code |
| `occurrenceIndicationColor` | reference wash | as VS Code's word highlight |
| `writeOccurrenceIndicationColor` | warning wash | as VS Code's strong word highlight |
| `searchResultIndicationColor`, `filteredSearchResultIndicationColor` | steel wash | every match |
| `errorIndicationColor`, `warningIndicationColor`, `infoIndicationColor` | error, warning, info | squiggles |

## Gaps and trade-offs

- The window frame, toolbars, navigator, tabs and dialogs are drawn by DBeaver's own Light or Dark theme. DBeaver Community cannot load another theme without a plugin, so the port picks the matching built-in theme and colors what the preferences reach. That makes it Tier 2.
- The current find match is the editor's selection, so it is a firelight wash, not a firelight fill. Eclipse's find has no separate color for it.
- The import wizard replaces each of the three files whole. Other settings in them (fonts set under **Colors and Fonts**, other text editor settings) go back to their defaults, so the README sets the font after the import and suggests exporting the old preferences first.
- Not themed: the XML, hex and ERD editors, the navigator's node colors, charts, and connection type colors (those are the user's own choice per connection).
- The scene cannot show: the result grid (see Screenshot recipe), the transaction log, occurrences and squiggles.

## Research

- Catppuccin for DBeaver (github.com/jeremiealvin/dbeaver-catppuccin): an Eclipse plugin installed from a P2 update site, adding CSS themes that set the color definitions and restyle the whole window. Learned which color ids matter (SQL editor, result grid, transaction log) and that grid values are best left neutral. A plugin needs a jar build and an update site, and DBeaver removes extensions on every update, so this port uses the import wizard instead.
- DBeaver 26.3.0 source: `plugins/org.jkiss.dbeaver.ui.editors.sql/plugin.xml` and `ui.editors.data/plugin.xml` list every color definition id; `css/e4-dark-sql-editor.css` and `core/css/e4-dark_dbeaver_prefstyle.css` show what the Dark theme sets, including the `org.eclipse.ui.editors` preferences; `core/.../tools/configuration/ConfigurationImportWizard.java` shows the wizard unpacking a ZIP of `.prefs` files into the settings folder and asking to restart; `UIStyles.getDefaultTextColor` shows the grid reading the text editor colors.

## Screenshot recipe

- DBeaver Community needs no login or license (Apache 2.0). From 26.3 it opens a first-run Product Configuration wizard over the main window; the launch turns it off with `-Dproduct.config.disable=true`, and stage turns off the AI chat panel (`ai.disabled`).
- Apply unzips the archive into the settings folder instead of running the import wizard. That is what the wizard does (`ConfigurationImportWizard`): not tested by hand.
- The scene (`build/photograph/scenes/app/dbeaver/`) makes a small SQLite database and a connection to it, points the SQLite driver at a jar in the image so nothing is downloaded, and opens a script bound to that connection. It does not run the query: the result's status line shows how long the query took ("0.002s"), which differs on every take, and DBeaver has no setting to hide it, so no two takes would match. Freezing the clock with libfaketime stalls DBeaver's jobs. So the shots show the SQL editor, not the result grid.
- The stage step writes `column_settings.xml` with fixed widths for the **Files** panel. With no saved widths, `ViewerColumnController` sizes the columns to their contents when the tree loads and again on the panel's first resize, unless every column already has a width, so the divider landed in one of two places 12 px apart.
