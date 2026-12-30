# One wrapper script for all host settings
- `../dp` replaces the direct calls of `devpod up` and `ssh`.
- The devpod gets the key of the `lab` repo only. No SSH agent, no Git credentials.

## Where is what configured?
| File | Decides |
|---|---|
| `devpod.env` | Host behavior: name, user, agent forwarding, IDE |
| `.devcontainer/devcontainer.json` | Container content: image, keys, mounts |

With `FORWARD_AGENT=no` the script
- uses the context `devpod-isolated` (`yes`: `devpod-trusted`) and sets all its options,
- runs `devpod` and `ssh` without `SSH_AUTH_SOCK`,
- runs `devpod up --configure-ssh=false`,
- writes its own SSH entry with `ForwardAgent no` to `~/.ssh/devpod-keys/hosts/lab.conf`,
- adds `Include ~/.ssh/devpod-keys/hosts/*.conf` at the top of `~/.ssh/config`, once.

## Before you start
- If you tried scenario 06: `bash ../06-client-override/setup-ssh.sh remove`
- The `lab` key must exist and be a deploy key of your `lab` repo (see scenario 02):
  `bash ../generate-keys.sh`

## Create and use the devpod
````bash
bash ../dp up
bash ../dp status        # Expected: forwardagent no
bash ../dp ssh
# Inside the devpod:
cd /workspaces/lab
bash verify.sh           # Expected: all lines show PASS
````

## Clean up
````bash
bash ../dp delete
````
The `Include` line in `~/.ssh/config` can stay. Without files in `hosts/` it does nothing.

## Limits
- Plain `devpod up`, `devpod ssh` or the DevPod desktop app bypass the script.
- Do not mix: `devpod up` without `--configure-ssh=false` writes a second entry with `ForwardAgent yes`.
  The script's entry still wins, because its `Include` is at the top.
- `dp` protects the host side. The repository's `devcontainer.json` decides what is mounted,
  so read it before the first `dp up` of a repository you do not trust.
- A repository could ship `FORWARD_AGENT=yes`. That is why `dp up` asks before it forwards.
- Dotfiles are not covered yet. Without DevPod's own SSH entry they would probably be set up as `root`.
