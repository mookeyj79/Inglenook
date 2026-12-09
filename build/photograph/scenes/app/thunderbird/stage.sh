#!/usr/bin/env bash
# The Thunderbird scene: one profile with Local Folders only (no account, no sign-in),
# an Inbox of sample messages, and no first-run tabs, dialogs or update checks.
# Changes no color: the theme was installed by the recipe's apply steps.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
profile="$HOME/.thunderbird/inglenook"
local="$profile/Mail/Local Folders"
mkdir -p "$local"

cat > "$HOME/.thunderbird/profiles.ini" <<'EOF'
[Profile0]
Name=inglenook
IsRelative=1
Path=inglenook
Default=1

[General]
StartWithLastProfile=1
Version=2
EOF

cat >> "$profile/user.js" <<'EOF'
// Local Folders as the only account, so no setup wizard appears.
user_pref("mail.accountmanager.accounts", "account1");
user_pref("mail.accountmanager.localfoldersserver", "server1");
user_pref("mail.accountmanager.defaultaccount", "account1");
user_pref("mail.account.account1.server", "server1");
user_pref("mail.server.server1.directory-rel", "[ProfD]Mail/Local Folders");
user_pref("mail.server.server1.hostname", "Local Folders");
user_pref("mail.server.server1.name", "Local Folders");
user_pref("mail.server.server1.type", "none");
user_pref("mail.server.server1.userName", "nobody");
user_pref("mail.provider.suppress_dialog_on_startup", true);
user_pref("mail.provider.enabled", false);
// No first-run tabs, dialogs, or network.
user_pref("mail.shell.checkDefaultClient", false);
user_pref("mailnews.start_page.enabled", false);
user_pref("mailnews.start_page_override.mstone", "ignore");
user_pref("app.update.enabled", false);
user_pref("app.update.auto", false);
user_pref("extensions.update.enabled", false);
user_pref("extensions.getAddons.cache.enabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("datareporting.policy.dataSubmissionPolicyBypassNotification", true);
user_pref("toolkit.telemetry.enabled", false);
user_pref("app.donation.eoy.version.viewed", 999);
user_pref("mail.rights.version", 1);
user_pref("mail.spotlight.firstRunDone", true);
user_pref("mail.winsearch.firstRunDone", true);
user_pref("mailnews.auto_config.fetchFromISP.enabled", false);
// Every date in the message list in full, so no "today" or weekday depends on the clock.
user_pref("mail.ui.display.dateformat.default", 2);
user_pref("mail.ui.display.dateformat.thisweek", 2);
user_pref("mail.ui.display.dateformat.today", 2);
user_pref("calendar.timezone.local", "UTC");
user_pref("calendar.timezone.useSystemTimezone", false);
user_pref("layout.spellcheckDefault", 0);
user_pref("ui.caretBlinkTime", 0);
user_pref("toolkit.cosmeticAnimations.enabled", false);
user_pref("ui.prefersReducedMotion", 1);
EOF

python3 -I "$here/mailbox.py" "$local"
