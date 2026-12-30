#!/usr/bin/env bash
# Run once on the host, before examples 02 and 03. Existing files are kept.
set -euo pipefail
KEYDIR="$HOME/.ssh/devpod-keys"
LAB="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$KEYDIR"
chmod 700 "$HOME/.ssh" "$KEYDIR"

[ -f "$KEYDIR/dotfiles_deploy_key" ] || ssh-keygen -t ed25519 -f "$KEYDIR/dotfiles_deploy_key" -N "" -C "devpod-dotfiles"
# Key for one repository: "lab". This is a placeholder for any key you want in a devpod.
# To add another key, copy this line and change the file name and the comment (-C).
[ -f "$KEYDIR/lab_repo_key" ] || ssh-keygen -t ed25519 -f "$KEYDIR/lab_repo_key" -N "" -C "devpod-lab-repo"

if [ ! -f "$KEYDIR/base_config" ]; then
  cat > "$KEYDIR/base_config" <<'CONF'
# Load project-specific SSH rules mounted into ~/.ssh/config.d/
Include ~/.ssh/config.d/*

# Shared dotfiles alias
Host github-dotfiles
  HostName github.com
  IdentityFile ~/.ssh/dotfiles_deploy_key
  IdentitiesOnly yes
CONF
fi
chmod 600 "$KEYDIR/base_config"

# An existing base_config is kept, so make sure ssh can read it
if ! ssh -G -F "$KEYDIR/base_config" github.com >/dev/null; then
  echo "Please fix $KEYDIR/base_config (see the message above)." >&2
  exit 1
fi

# ssh rejects config files that others can write to
for f in "$LAB"/0*/.devcontainer/ssh_config; do
  [ ! -f "$f" ] || chmod 644 "$f"
done

echo
echo "Add these public keys on GitHub (repository > Settings > Deploy keys):"
echo "Dotfiles repository (read-only):"; cat "$KEYDIR/dotfiles_deploy_key.pub"
echo "Repository 'lab' (tick 'Allow write access' only if you want to push):"; cat "$KEYDIR/lab_repo_key.pub"
