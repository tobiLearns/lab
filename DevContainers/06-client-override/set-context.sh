#!/usr/bin/env bash
# DevPod v0.6.15: sets EVERY context option of the lab context "devpod-lab".
# Your other contexts, including "default", keep their settings.
set -euo pipefail
CTX=devpod-lab

# Switch to the lab context, creating it on the first run
devpod context use "$CTX" 2>/dev/null || devpod context create "$CTX"
# Providers are configured per context
devpod provider use docker 2>/dev/null || devpod provider add docker

# Changed for this scenario: SSH_CONFIG_PATH
# All other values are DevPod defaults, except TELEMETRY (default: true).
# An empty value means "not set".
devpod context set-options "$CTX" \
  -o SSH_AGENT_FORWARDING=true \
  -o SSH_ADD_PRIVATE_KEYS=true \
  -o SSH_INJECT_GIT_CREDENTIALS=true \
  -o SSH_INJECT_DOCKER_CREDENTIALS=true \
  -o GIT_SSH_SIGNATURE_FORWARDING=true \
  -o GPG_AGENT_FORWARDING=false \
  -o SSH_STRICT_HOST_KEY_CHECKING=false \
  -o SSH_CONFIG_PATH="$HOME/.ssh/devpod-keys/devpod_generated_config" \
  -o DOTFILES_URL= \
  -o DOTFILES_SCRIPT= \
  -o EXIT_AFTER_TIMEOUT=true \
  -o AGENT_INJECT_TIMEOUT=20 \
  -o AGENT_URL= \
  -o REGISTRY_CACHE= \
  -o TELEMETRY=false

devpod context options
