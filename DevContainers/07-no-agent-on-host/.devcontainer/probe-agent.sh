#!/usr/bin/env bash
# Runs as postCreateCommand, so during "devpod up".
# Records whether an ssh-agent is visible at that moment. verify.sh reads the file.
out="$(ssh-add -l 2>&1)"
code=$?   # 0 = keys listed, 1 = agent is empty, 2 = no agent
{
  echo "code=$code"
  echo "SSH_AUTH_SOCK=${SSH_AUTH_SOCK:-}"
  echo "$out"
} > "$HOME/agent-during-up.txt"
exit 0    # never let the probe break "devpod up"
