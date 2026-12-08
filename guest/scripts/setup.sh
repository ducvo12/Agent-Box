#!/usr/bin/env bash
# Connects the Boss to Discord. Safe to re-run: steps already done are skipped.
set -euo pipefail

CLAUDE="$HOME/.local/bin/claude"
PLUGIN=discord@claude-plugins-official
DIR=~/.claude/channels/discord

if ! "$CLAUDE" plugin list 2>/dev/null | grep -q "$PLUGIN"; then
  # A fresh Claude install may not have the official catalog registered or downloaded yet.
  "$CLAUDE" plugin marketplace list | grep -q claude-plugins-official ||
    "$CLAUDE" plugin marketplace add anthropics/claude-plugins-official
  "$CLAUDE" plugin marketplace update claude-plugins-official
  "$CLAUDE" plugin install "$PLUGIN"
fi
mkdir -p "$DIR"

if [[ ! -f $DIR/.env ]]; then
  read -rsp "Discord bot token (input hidden): " token; echo
  [[ -n $token ]] || { echo "No token entered." >&2; exit 1; }
  (umask 077; printf 'DISCORD_BOT_TOKEN=%s\n' "$token" > "$DIR/.env")
fi

if [[ ! -f $DIR/access.json ]]; then
  echo "Your Discord user ID: in Discord turn on Developer Mode, right-click your avatar, Copy User ID."
  read -rp "User ID: " uid
  [[ $uid =~ ^[0-9]+$ ]] || { echo "A Discord user ID is digits only." >&2; exit 1; }
  # allowlist: only you can reach the Boss, and strangers get no reply.
  printf '{"dmPolicy": "allowlist", "allowFrom": ["%s"], "groups": {}}\n' "$uid" > "$DIR/access.json"
fi

echo "Discord is set up. The Boss answers your DMs; add a server channel later by asking the Boss to run /discord:access group add <channel ID>."
if tmux has-session -t boss 2>/dev/null; then
  read -rp "Restart the Boss now so it connects? This ends its current conversation. [y/N] " answer
  if [[ $answer == [yY]* ]]; then
    tmux kill-session -t boss
  else
    echo "It connects the next time the Boss starts."
  fi
fi
