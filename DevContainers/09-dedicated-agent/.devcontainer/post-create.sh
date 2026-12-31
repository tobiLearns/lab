#!/usr/bin/env bash
# Runs during "devpod up" in the project folder.
set -euo pipefail

# Docker may have created ~/.ssh as root, when it attached the key mount
sudo mkdir -p ~/.ssh
sudo chown "$(id -un):$(id -gn)" ~/.ssh
chmod 700 ~/.ssh

# Without a mount (agent mode), copy the public keys and the mode
if [ "$(cat .devcontainer/keys/mode)" = agent ]; then
  mkdir -p ~/.ssh/keys
  cp .devcontainer/keys/* ~/.ssh/keys/
fi
install -m 600 .devcontainer/ssh_config ~/.ssh/config
ssh-keyscan github.com >> ~/.ssh/known_hosts 2>/dev/null

# Record the mode and the keys visible at this moment, for verify.sh
{ echo "mode=$(cat ~/.ssh/keys/mode)"; ssh-add -l; } > "$HOME/agent-during-up.txt" 2>&1 || true
