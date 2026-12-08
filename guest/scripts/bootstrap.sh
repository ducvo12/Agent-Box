#!/usr/bin/env bash
# Installs what the Boss needs. `agentbox up` runs this every time, so each step skips work already done.
set -euo pipefail

# git and tmux ship with Ubuntu; unzip is needed by Bun's installer.
missing="$(for t in git tmux unzip; do command -v "$t" >/dev/null || echo "$t"; done)"
if [[ -n $missing ]]; then
  sudo apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq $missing
fi

# System-wide so `bun` is on PATH for every shell, including the Discord plugin's.
if [[ ! -x /usr/local/bin/bun ]]; then
  curl -fsSL https://bun.sh/install | sudo BUN_INSTALL=/usr/local bash
fi

# Per-user (~/.local/bin) so Claude Code can update itself without sudo.
if [[ ! -x ~/.local/bin/claude ]]; then
  curl -fsSL https://claude.ai/install.sh | bash
fi
