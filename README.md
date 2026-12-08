# Agent Box

A headless Linux VM on your Mac with a resident "Boss" agent that installs and runs coding harnesses for you, isolated from the rest of your machine.

> **Status:** early work in progress. `up`, `shell`, `status`, `stop` and `destroy` work; `setup` and `boss` don't exist yet.

## How it will work

- `agent-box up` creates an Ubuntu VM with [Lima](https://lima-vm.io). This repo is mounted **read-only** inside it, so agents can run its scripts but can't change their own rules.
- The Boss (Claude Code) lives inside the VM. You talk to it from your terminal, or optionally over Discord.
- Your logins and tokens are entered once inside the VM and stay on the VM's disk. Nothing personal goes in this repo.

## Quickstart (planned)

Requires macOS with [Homebrew](https://brew.sh).

```bash
git clone https://github.com/ducvo12/Agent-Box.git
cd Agent-Box
./agent-box up      # installs Lima if missing, creates and starts the VM
./agent-box setup   # one-time: Claude login, optional Discord
./agent-box boss    # talk to the Boss
```
