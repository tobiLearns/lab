#!/usr/bin/env bash
set -euo pipefail
# Docker creates these folders as root when it attaches the mounts.
# The owner of the folders needs to be changed to the vscode user so that it can write to them:
sudo chown vscode:vscode ~/.ssh ~/.ssh/config.d
chmod 700 ~/.ssh ~/.ssh/config.d
# Add github.com to known_hosts so that git can clone repos from github without prompting for confirmation:
ssh-keyscan github.com >> ~/.ssh/known_hosts 2>/dev/null
