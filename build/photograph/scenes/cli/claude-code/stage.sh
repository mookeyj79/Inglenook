#!/usr/bin/env bash
# Claude Code's part of the CLI/TUI scene, run from its recipe's stage steps. No key
# and no login: first-run questions are answered ahead, updates and other
# non-essential traffic are off, and `claude --resume` replays the saved session in
# session.jsonl without a model call. The footer shows only the mode: Claude Code drops
# its effort and agents hints after 10 seconds, then says "Not logged in", so a shot
# caught whichever was up. The settings below leave all three out.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo="$HOME/Inglenook"
id=6c1e5a0d-2b4f-4a8e-9d3c-7f1b2e4a6c80

# Keep the theme the apply steps set; add only staging to settings.json. A cloud
# provider has no Claude login to ask for (the scene sends no prompt), and a model
# listed without "effort" has no effort hint.
python3 - "$HOME/.claude/settings.json" <<'PY'
import json, sys
path = sys.argv[1]
with open(path) as f:
    s = json.load(f)
s.setdefault("env", {}).update({
    "DISABLE_AUTOUPDATER": "1",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1",
    "CLAUDE_CODE_USE_BEDROCK": "1",
    "CLAUDE_CODE_SKIP_BEDROCK_AUTH": "1",
    "CLAUDE_CODE_DISABLE_AGENT_VIEW": "1",
    "ANTHROPIC_MODEL": "opus",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "us.anthropic.claude-opus-5-5",
    "ANTHROPIC_DEFAULT_OPUS_MODEL_SUPPORTED_CAPABILITIES": "thinking",
})
with open(path, "w") as f:
    json.dump(s, f, indent=2)
PY

python3 - "$HOME/.claude.json" "$repo" <<'PY'
import json, sys
path, repo = sys.argv[1:]
config = {
    "hasCompletedOnboarding": True,
    "autoUpdates": False,
    "projects": {repo: {"hasTrustDialogAccepted": True, "hasCompletedProjectOnboarding": True}},
}
with open(path, "w") as f:
    json.dump(config, f, indent=2)
PY

sessions="$HOME/.claude/projects/${repo//\//-}"
mkdir -p "$sessions"
sed "s#@REPO@#$repo#g" "$here/session.jsonl" > "$sessions/$id.jsonl"
printf 'claude --resume %s\n' "$id" > ~/.inglenook-cli
