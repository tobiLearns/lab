#!/usr/bin/env bash
# Scenarios 02 and 03: are the mounted keys and SSH config usable?
# Run inside the devpod:  bash verify.sh
# Expected: every check shows PASS.

fail=0

# check "description" command...   -> PASS if the command succeeds
check() {
  if "${@:2}" >/dev/null 2>&1; then echo "PASS  $1"; else echo "FAIL  $1"; fail=1; fi
}

# Name of the repository the lab key belongs to. Override: LAB_REPO=name bash verify.sh
LAB_REPO="${LAB_REPO:-lab}"

# Logs in to GitHub with the given host name and checks the greeting.
# Deploy key:    "Hi owner/repo!"  -> accepted
# Personal key:  "Hi owner!"       -> rejected, the wrong key was used
# No valid key:  "Permission denied (publickey)"
# BatchMode=yes makes ssh fail instead of asking questions.
github() {
  greeting="$(ssh -o BatchMode=yes -T "git@$1" 2>&1)"
  echo "      $greeting"
  [[ "$greeting" =~ Hi\ [^/[:space:]]+/[^!]+! ]]
}

# --- 1. User --------------------------------------------------------------
# The mounts point to /home/vscode, so we must be this user.
check "user is vscode" test "$(whoami)" = vscode

# --- 2. Mounted files -----------------------------------------------------
# These come from "mounts" in devcontainer.json.
check "dotfiles key is readable"     test -r "$HOME/.ssh/dotfiles_deploy_key"
check "lab repo key is readable"     test -r "$HOME/.ssh/lab_repo_key"
check "base SSH config is readable"  test -r "$HOME/.ssh/config"
check "project SSH config is readable" test -r "$HOME/.ssh/config.d/project.conf"

# --- 3. Known hosts -------------------------------------------------------
# Added by postCreateCommand (02) or the Dockerfile (03).
check "known_hosts has github.com" ssh-keygen -F github.com

# --- 4. Login to GitHub ---------------------------------------------------
# Expected:
#   github-dotfiles -> Hi <user>/<dotfiles-repo>!   (compare the name yourself)
#   github-lab      -> Hi <user>/lab!
# If you add a key, add a check for its host name here.
echo "      Testing github-dotfiles ..."
if github github-dotfiles; then
  echo "PASS  github-dotfiles logs in with a deploy key"
else
  echo "FAIL  github-dotfiles logs in with a deploy key"; fail=1
fi

echo "      Testing github-lab ..."
if github github-lab && [[ "${greeting,,}" == *"/${LAB_REPO,,}!"* ]]; then
  echo "PASS  github-lab logs in with the key of repo '$LAB_REPO'"
else
  echo "FAIL  github-lab logs in with the key of repo '$LAB_REPO'"; fail=1
fi

# --- Reminder -------------------------------------------------------------
# These checks say nothing about isolation.
echo "INFO  A forwarded host agent is still visible here, see: ssh-add -l"

exit $fail
