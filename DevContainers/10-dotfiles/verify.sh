#!/usr/bin/env bash
# Scenario 10: like 09, plus dotfiles from a private repository.
# Run inside the devpod:  bash verify.sh      Expected: every check shows PASS.
LAB_REPO="${LAB_REPO:-lab}"
fail=0
pass()   { echo "PASS  $1"; }
failed() { echo "FAIL  $1"; fail=1; }

MODE="$(cat "$HOME/.ssh/keys/mode")"    # written by dp-agent: agent or mount
echo "INFO  key access: $MODE"

# Fingerprints of the public keys in ~/.ssh/keys
expected="$(for f in "$HOME"/.ssh/keys/*.pub; do ssh-keygen -lf "$f" | awk '{print $2}'; done | sort)"
# Fingerprints in an "ssh-add -l" listing
prints() { awk '/SHA256:/{print $2}' | sort; }
if [ "$MODE" = agent ]; then in_agent="$expected"; else in_agent=""; fi

# --- 1. Agent during "devpod up" (recorded by post-create.sh) -------------
record="$HOME/agent-during-up.txt"
if ! grep -qx "mode=$MODE" "$record" 2>/dev/null; then
  echo "INFO  mode changed since the devpod was created, record not checked"
elif [ "$(prints < "$record")" = "$in_agent" ]; then
  pass "during devpod up: agent content as expected"
else
  failed "during devpod up: unexpected agent content"
fi

# --- 2. Agent in this session ---------------------------------------------
if [ "$(ssh-add -l 2>/dev/null | prints)" = "$in_agent" ]; then
  pass "this session: agent content as expected"
else
  failed "this session: unexpected agent content, see: ssh-add -l"
fi

# --- 3. Private key files -------------------------------------------------
# agent: none. mount: one for each public key.
count="$(grep -sl 'PRIVATE KEY-----' "$HOME"/.ssh/keys/* | wc -l)"
if [ "$MODE" = agent ]; then want=0; else want="$(echo "$expected" | wc -l)"; fi
if [ "$count" = "$want" ]; then
  pass "private key files: $count"
else
  failed "private key files: $count (expected: $want)"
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
# --- 6. Dotfiles -----------------------------------------------------------
# Cloned by DevPod into the home folder of the container user.
url="$(git -C "$HOME/dotfiles" remote get-url origin 2>/dev/null)"
if [[ "$url" == git@github-dotfiles:* ]] && [ -O "$HOME/dotfiles" ]; then
  pass "dotfiles cloned to $HOME/dotfiles for $(id -un)"
else
  failed "no dotfiles in $HOME/dotfiles (origin: ${url:-none})"
fi
greeting="$(ssh -o BatchMode=yes -T git@github-dotfiles 2>&1)"
echo "      $greeting    (compare the repository name yourself)"
if [[ "$greeting" == *"successfully authenticated"* ]]; then
  pass "github-dotfiles logs in with a deploy key"
else
  failed "github-dotfiles does not log in"
fi
exit $fail
