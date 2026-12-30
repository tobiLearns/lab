#!/usr/bin/env bash
# Scenario 08: an isolated devpod with access to the "lab" repository only.
# Run inside the devpod:  bash verify.sh      Expected: every check shows PASS.
LAB_REPO="${LAB_REPO:-lab}"
fail=0
pass()   { echo "PASS  $1"; }
failed() { echo "FAIL  $1"; fail=1; }

# --- 1. No agent during "devpod up" (recorded by post-create.sh) ----------
if [ "$(cat "$HOME/agent-during-up.txt" 2>/dev/null)" = 2 ]; then
  pass "no agent during devpod up"
else
  failed "an agent was visible during devpod up (or there is no record)"
fi

# --- 2. No agent in this session ------------------------------------------
ssh-add -l >/dev/null 2>&1
if [ $? = 2 ]; then pass "no agent in this session"; else failed "an agent is reachable: ssh-add -l"; fi

# --- 3. Only the lab key is present ---------------------------------------
keys="$(grep -sl 'PRIVATE KEY-----' "$HOME"/.ssh/*)"
if [ "$keys" = "$HOME/.ssh/lab_repo_key" ]; then
  pass "lab_repo_key is the only private key in ~/.ssh"
else
  failed "private keys in ~/.ssh: ${keys:-none}"
fi

# --- 4. No HTTPS credentials for GitHub -----------------------------------
# The answer is only searched for a password, never printed.
if printf 'protocol=https\nhost=github.com\n\n' |
   GIT_TERMINAL_PROMPT=0 GIT_ASKPASS=/bin/false git credential fill 2>/dev/null |
   grep -q '^password='; then
  failed "git can get an HTTPS password or token for github.com"
else
  pass "no HTTPS credentials for github.com"
fi

# --- 5. The lab key works -------------------------------------------------
greeting="$(ssh -o BatchMode=yes -T git@github-lab 2>&1)"
echo "      $greeting"
if [[ "${greeting,,}" == *"/${LAB_REPO,,}!"* ]]; then
  pass "github-lab logs in with the key of repo '$LAB_REPO'"
else
  failed "github-lab does not log in as the key of repo '$LAB_REPO'"
fi
exit $fail
