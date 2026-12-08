#!/usr/bin/env bash
# Opens the Boss: starts its tmux session if it isn't running, otherwise reconnects to it.
set -euo pipefail

BOSS_HOME=~/vm-ops
SRC=/opt/agentbox/guest/boss

# Links, not copies, so the Boss's instructions and rules stay read-only and follow the repo.
mkdir -p "$BOSS_HOME/.claude" ~/workspaces
ln -sfn "$SRC/CLAUDE.md" "$BOSS_HOME/CLAUDE.md"
ln -sfn "$SRC/settings.json" "$BOSS_HOME/.claude/settings.json"

# Discord is optional: connect only once `agentbox setup` has saved a token.
args=()
[[ -f ~/.claude/channels/discord/.env ]] && args+=(--channels plugin:discord@claude-plugins-official)

# The harness that runs as the Boss. Change this line to swap it.
exec tmux new-session -A -s boss -c "$BOSS_HOME" "$HOME/.local/bin/claude" "${args[@]}"
