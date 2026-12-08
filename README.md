# Agent Box

A headless Linux VM on your Mac with a resident "Boss" agent that installs and runs coding harnesses for you, isolated from the rest of your machine.

> **Status:** early work in progress. All commands work. Claude asks you to log in the first time you run `agentbox boss`.

## How it will work

- `agentbox up` creates an Ubuntu VM with [Lima](https://lima-vm.io). This repo is mounted **read-only** inside it, so agents can run its scripts but can't change their own rules.
- The Boss (Claude Code) lives inside the VM. You talk to it from your terminal, or optionally over Discord.
- Your logins and tokens are entered once inside the VM and stay on the VM's disk. Nothing personal goes in this repo.

## Quickstart

Requires macOS with [Homebrew](https://brew.sh).

```bash
git clone https://github.com/ducvo12/Agent-Box.git
cd Agent-Box
./agentbox up      # installs Lima if missing, creates and starts the VM
./agentbox boss    # talk to the Boss (logs in to Claude the first time)
./agentbox setup   # optional: talk to the Boss over Discord too
```

`setup` asks for your Discord bot token and user ID (or reuses a bot already set up on this Mac), then only you can message the Boss.

To type `agentbox` from any folder, link it into a folder on your `PATH`, for example `ln -s "$PWD/agentbox" ~/.local/bin/agentbox`.
