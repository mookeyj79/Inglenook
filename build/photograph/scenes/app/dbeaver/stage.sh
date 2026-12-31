#!/usr/bin/env bash
# DBeaver's part of the app scene, run from its recipe's stage steps. It makes a small
# SQLite database, a connection to it with the SQLite driver from the image (no download),
# and a SQL script bound to that connection, and turns off first-run dialogs and update checks.
# No colors: the port under test decides every color it can.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
ws="$HOME/.local/share/DBeaverData/workspace6"
db="$HOME/dbeaver-scene/library.db"
mkdir -p "$(dirname "$db")" "$ws/.metadata/.config" "$ws/General/.dbeaver" "$ws/General/Scripts" \
  "$ws/.metadata/.plugins/org.eclipse.core.runtime/.settings"

rm -f "$db"
python3 "$here/library.py" "$db"
cp "$here/scene.sql" "$ws/General/Scripts/Fireside.sql"

# The SQLite driver's own library is a Maven download; the image has the jar, so point at it.
cat > "$ws/.metadata/.config/drivers.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<drivers>
  <provider id="sqlite">
    <driver id="sqlite_jdbc">
      <library type="jar" path="maven:/org.xerial:sqlite-jdbc:RELEASE" custom="false" disabled="true"/>
      <library type="jar" path="/opt/sqlite-jdbc/sqlite-jdbc.jar" custom="true"/>
    </driver>
  </provider>
</drivers>
EOF

cat > "$ws/General/.dbeaver/data-sources.json" <<EOF
{
  "folders": {},
  "connections": {
    "sqlite-scene": {
      "provider": "sqlite",
      "driver": "sqlite_jdbc",
      "name": "library.db",
      "save-password": true,
      "configuration": {
        "database": "$db",
        "url": "jdbc:sqlite:$db",
        "configurationType": "MANUAL",
        "type": "dev",
        "auth-model": "native"
      }
    }
  }
}
EOF

cat > "$ws/General/.dbeaver/project-metadata.json" <<'EOF'
{
  "resources": {
    "Scripts/Fireside.sql": {
      "default-datasource": "sqlite-scene"
    }
  }
}
EOF

# Fixed column widths for the Files panel. With none saved, DBeaver sizes the columns to
# their contents when the tree loads and again on the window's first resize, so where the
# divider lands depends on which comes first.
cat > "$ws/.metadata/.config/column_settings.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<items>
  <item id="projectExplorer">
    <column name="Name" visible="true" order="0" width="188"/>
    <column name="DataSource" visible="true" order="1" width="128"/>
  </item>
</items>
EOF

prefs="$ws/.metadata/.plugins/org.eclipse.core.runtime/.settings"
# The README's font step: FiraCode Nerd Font Mono as DBeaver's monospace font, the SQL editor's font.
printf 'org.jkiss.dbeaver.dbeaver.ui.fonts.monospace=1|FiraCode Nerd Font Mono|10.0|0|GTK|1|;\n' >> "$prefs/org.eclipse.ui.workbench.prefs"

# No tips, update checks, usage statistics, "what's new" or AI chat panel on start.
cat >> "$prefs/org.jkiss.dbeaver.core.prefs" <<'EOF'
ai.disabled=true
ui.auto.update.check=false
ui.show.tip=false
ShowTipOfTheDay=false
feature.tracking.enabled=false
usage.statistics.enabled=false
EOF
cat >> "$prefs/org.jkiss.dbeaver.ui.statistics.prefs" <<'EOF'
feature.tracking.enabled=false
EOF
