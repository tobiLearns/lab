#!/usr/bin/env bash
# Runs during "devpod up". First record whether an agent is visible at this moment.
ssh-add -l >/dev/null 2>&1
echo $? > "$HOME/agent-during-up.txt"    # 2 = no agent

set -euo pipefail
# Docker creates this folder as root when it attaches the mounts
sudo chown vscode:vscode ~/.ssh
chmod 700 ~/.ssh
ssh-keyscan github.com >> ~/.ssh/known_hosts 2>/dev/null
