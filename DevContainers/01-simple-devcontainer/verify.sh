#!/usr/bin/env bash
# Scenario 01: what does DevPod provide without any SSH configuration?
# Run inside the devpod, in a "devpod ssh" session:  bash verify.sh
#
# PASS = as expected for this scenario, FAIL = differs from it,
# INFO = shown for you to compare, not judged.
# "PASS" does not mean "secure": this scenario is deliberately open.

fail=0
pass() { echo "PASS  $1"; }
failed() { echo "FAIL  $1"; fail=1; }

# --- 1. User --------------------------------------------------------------
# No "remoteUser" is set, so the image decides.
# Expected: vscode
echo "INFO  user: $(whoami)"

# --- 2. SSH agent socket --------------------------------------------------
# SSH_AUTH_SOCK tells ssh where to find an agent.
# Expected: a path under /tmp (the agent forwarded from your host)
if [ -S "${SSH_AUTH_SOCK:-}" ]; then
  pass "agent socket: $SSH_AUTH_SOCK"
else
  failed "no agent socket (is an ssh-agent running on the host?)"
fi

# --- 3. Keys in the agent -------------------------------------------------
# Expected: the same list as "ssh-add -l" on the host.
# Exit code of ssh-add: 0 = keys listed, 1 = agent is empty, 2 = no agent
keys="$(ssh-add -l 2>&1)"
case $? in
  0) pass "the agent offers these keys:" ;;
  1) failed "the agent is reachable but has no keys" ;;
  *) failed "no agent reachable" ;;
esac
echo "$keys" | sed 's/^/      /'

# --- 4. Private key files -------------------------------------------------
# The agent can use your keys, but the key files stay on the host.
# Expected: no private key files in ~/.ssh
found="$(grep -sl 'PRIVATE KEY-----' "$HOME"/.ssh/*)"
if [ -z "$found" ]; then
  pass "no private key files in ~/.ssh"
else
  failed "private key files found:"
  echo "$found" | sed 's/^/      /'
fi

# --- 5. Git credentials for HTTPS -----------------------------------------
# DevPod can pass on the host's Git credentials through a "credential helper".
# Expected: usually an entry that mentions devpod
echo "INFO  Git credential helpers:"
{ git config --show-origin --get-all credential.helper || echo "none"; } | sed 's/^/      /'

exit $fail
