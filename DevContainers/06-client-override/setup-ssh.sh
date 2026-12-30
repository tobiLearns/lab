#!/usr/bin/env bash
# Run on the HOST.
#   bash setup-ssh.sh           install
#   bash setup-ssh.sh remove    undo the change to ~/.ssh/config
#
# Result:
#   ~/.ssh/config                            includes
#     devpod-keys/devpod_generated_config    DevPod's entries, which first include
#       devpod-keys/devpod-lab-override.conf the manual "ForwardAgent no"
#
# Never use "Include ~/.ssh/devpod-keys/*": the folder holds private keys.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DIR="$HOME/.ssh/devpod-keys"
MAIN="$HOME/.ssh/config"
GENERATED="$DIR/devpod_generated_config"
OVERRIDE="$DIR/devpod-lab-override.conf"
# The one line that goes into the main config (ssh expands the "~")
LINE='Include ~/.ssh/devpod-keys/devpod_generated_config'

# Print the main config without that line
without_line() { [ -f "$MAIN" ] && grep -vxF "$LINE" "$MAIN" || true; }

if [ "${1:-}" = remove ]; then
  rest="$(without_line)"
  printf '%s\n' "$rest" > "$MAIN"
  echo "Removed the Include line from $MAIN. Files in $DIR are kept."
  exit 0
fi

mkdir -p "$DIR"
chmod 700 "$HOME/.ssh" "$DIR"
install -m 600 "$HERE/ssh_override.conf" "$OVERRIDE"

# Create DevPod's file with the Include at the top. DevPod adds its entries below.
INCLUDE_OVERRIDE='Include ~/.ssh/devpod-keys/devpod-lab-override.conf'
if ! grep -qsxF "$INCLUDE_OVERRIDE" "$GENERATED"; then
  old="$(cat "$GENERATED" 2>/dev/null || true)"
  cat > "$GENERATED" <<HEAD
# DevPod writes its SSH entries into this file (context option SSH_CONFIG_PATH).
# Do not edit the blocks between "DevPod Start" and "DevPod End": they are rewritten.
#
# WARNING: keep the next Include ABOVE all entries. It blocks agent forwarding.
$INCLUDE_OVERRIDE

$old
HEAD
fi
chmod 600 "$GENERATED"

# Put the line at the very top: ssh uses the first value it finds
rest="$(without_line)"
printf '%s\n%s\n' "$LINE" "$rest" > "$MAIN.tmp"
cat "$MAIN.tmp" > "$MAIN"      # keeps permissions and a symlink, if there is one
rm "$MAIN.tmp"
chmod 600 "$MAIN"
echo "Done. Now run: bash set-context.sh"
