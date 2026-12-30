#!/usr/bin/env bash
# Scenario 04-context-forwarding: can the devpod see an ssh-agent?
# Run inside the devpod and say how you connected:
#   bash verify.sh devpod-ssh     (session opened with "devpod ssh")
#   bash verify.sh ssh            (session opened with "ssh 04-context-forwarding.devpod")
#
# PASS = result is what this scenario expects. It does not always mean "blocked":
# some routes are expected to stay open, to show what the mechanism does NOT cover.

# Expected visibility of an agent in this scenario
EXPECT_UP=yes           # during "devpod up"
EXPECT_DEVPOD_SSH=no   # in a "devpod ssh" session
EXPECT_SSH=yes          # in an "ssh 04-context-forwarding.devpod" session

case "$1" in
  devpod-ssh) expect=$EXPECT_DEVPOD_SSH ;;
  ssh)        expect=$EXPECT_SSH ;;
  *) echo "Usage: bash verify.sh devpod-ssh|ssh"; exit 2 ;;
esac

fail=0
# report "label" expected(yes|no) exit-code-of-ssh-add
report() {
  local seen=no
  if [ "$3" = 0 ] || [ "$3" = 1 ]; then seen=yes; fi
  if [ "$seen" = "$2" ]; then
    echo "PASS  $1: agent visible: $seen"
  else
    echo "FAIL  $1: agent visible: $seen (expected: $2)"; fail=1
  fi
}

# --- 1. During "devpod up" ------------------------------------------------
# Recorded by .devcontainer/probe-agent.sh when the container was created.
record="$HOME/agent-during-up.txt"
if [ -r "$record" ]; then
  report "during devpod up" "$EXPECT_UP" "$(sed -n 's/^code=//p' "$record")"
  sed 's/^/      /' "$record"
else
  echo "FAIL  no record of devpod up ($record)"; fail=1
fi

# --- 2. This session ------------------------------------------------------
out="$(ssh-add -l 2>&1)"
code=$?
report "this session ($1)" "$expect" "$code"
echo "      SSH_AUTH_SOCK=${SSH_AUTH_SOCK:-}"
echo "$out" | sed 's/^/      /'

exit $fail
