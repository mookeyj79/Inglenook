# Inglenook for DBeaver

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** DBeaver 26.3.0 on Linux Mint 27\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

Each variant is a DBeaver preferences archive: `dist/day/inglenook-day.zip` is **Inglenook Day** and `dist/night/inglenook-night.zip` is **Inglenook Night**. It colors the SQL editor and the result grid, and switches DBeaver to its own Light theme for Day or Dark theme for Night.

This is for DBeaver Community. Keep the archive as it is: DBeaver imports the ZIP file, not the files inside it.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Switch automatically](#switch-automatically)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- DBeaver Community 23.3 or later, which has **File** > **Import** > **DBeaver** > **Preferences**. It installs from [dbeaver.io](https://dbeaver.io/download/), from Flathub (`io.dbeaver.DBeaverCommunity`), or with `winget install DBeaver.DBeaver.Community`.
- The import replaces the colors and fonts you set under **Colors and Fonts**, and your text editor settings. To keep a copy, export them first: **File** > **Export** > **DBeaver** > **Preferences**, pick a file name, and click **Finish**.

## Install

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. In DBeaver, open **File** > **Import**.
3. Open **DBeaver**, select **Preferences**, and click **Next**.
4. Next to **Preferences Archive**, pick the ZIP file of the variant you want. It is inside the `Inglenook` folder you just made. For Day:

   ```text
   Ports/dbeaver/dist/day/inglenook-day.zip
   ```

   For Night:

   ```text
   Ports/dbeaver/dist/night/inglenook-night.zip
   ```

5. Click **Finish**.
6. When DBeaver asks to restart, click **Yes**.

Files to use:

- Inglenook Day: `dist/day/inglenook-day.zip`
- Inglenook Night: `dist/night/inglenook-night.zip`

## Set the font

Inglenook uses [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads) in terminals and for code. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

1. Open **Window** > **Preferences** (on macOS, **DBeaver** > **Settings**).
2. Go to **User Interface** > **Appearance** > **Colors and Fonts**.
3. Open **DBeaver Fonts**, select **Monospace font**, and click **Edit**.
4. Pick **FiraCode Nerd Font Mono** and click **OK**, then **Apply and Close**.

The monospace font is the SQL editor's font. Set it after the import: the import resets it.

## Check that it worked

Inglenook Day is a soft, faintly green off-white; Inglenook Night is a warm, dark walnut brown. Open a SQL script: keywords are a muted purple, strings green, numbers terracotta, and comments a quiet gray. Run a query: the selected cell in the grid is a soft amber tint.

## Switch between Day and Night

1. Import the other variant's ZIP file, as in Install.
2. Set the font again.

## Switch automatically

### Windows, macOS and Linux

**Coming soon...**

## Uninstall

1. Open **Window** > **Preferences** > **User Interface** > **Appearance** > **Colors and Fonts**, and click **Restore Defaults**.
2. Open **Editors** > **Text Editors** and click **Restore Defaults**.
3. Open **User Interface** > **Appearance**, set **Theme** back to the one you had, and click **Apply and Close**.
4. Restart DBeaver.

If you exported your preferences before installing, import that file instead, as in Install.

## Troubleshooting

- **Nothing changed**: DBeaver reads the colors only when it starts. Restart it with **File** > **Restart**.
- **Some colors did not change**: a color you set yourself under **Colors and Fonts** before the import is replaced; one you set after it wins over the theme. Select it and click **Reset**.
- **The Finish button stays gray**: pick the ZIP file itself, not a folder you unpacked it into.

## Known limits

- **The window, toolbars, navigator and tabs** keep DBeaver's own Light or Dark look. DBeaver Community has no way to add a theme of its own without a plugin.
- **The current find match** is shown as a selection, the same soft amber tint.
- **The XML, hex and ER diagram editors**, charts, and connection type colors keep DBeaver's colors.
- **Data type colors in the grid** show only when **Colorize data types** is on in the grid's settings.

## Sources

- [Admin manage preferences](https://dbeaver.com/docs/dbeaver/Admin-Manage-Preferences/): preference files, **File** > **Import** and **Export** > **DBeaver** > **Preferences**
- [Accessibility Guide](https://dbeaver.com/docs/dbeaver/Accessibility-Guide/): **Colors and Fonts**, **DBeaver Fonts**, **Monospace font**
- [DBeaver source, `plugins/org.jkiss.dbeaver.ui.editors.sql/plugin.xml`](https://github.com/dbeaver/dbeaver/blob/26.3.0/plugins/org.jkiss.dbeaver.ui.editors.sql/plugin.xml): the SQL editor's color definitions
- [DBeaver source, `plugins/org.jkiss.dbeaver.ui.editors.data/plugin.xml`](https://github.com/dbeaver/dbeaver/blob/26.3.0/plugins/org.jkiss.dbeaver.ui.editors.data/plugin.xml): the result grid's color definitions
