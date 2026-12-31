#!/usr/bin/env bash
# Runs during "devpod up". First record the mode and the keys visible at this moment.
{ echo "mode=$(cat ~/.ssh/keys/mode)"; ssh-add -l; } > "$HOME/agent-during-up.txt" 2>&1 || true

set -euo pipefail
# Docker creates this folder as root when it attaches the mounts
sudo chown vscode:vscode ~/.ssh
chmod 700 ~/.ssh
ssh-keyscan github.com >> ~/.ssh/known_hosts 2>/dev/null
