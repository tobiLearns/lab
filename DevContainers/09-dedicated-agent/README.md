# A devpod with its own keys: agent or mount
- `../dp-agent` gives the devpod exactly the keys listed in `devpod.env`.
- `KEY_ACCESS` decides how.

| | `agent` | `mount` |
|---|---|---|
| Private key inside the devpod | No | Yes, readable |
| Works without a connection from the host | No | Yes |
| Agent forwarded | The devpod's own agent | None |

## How it works
`dp-agent` fills `~/.ssh/devpod-keys/devpods/lab-agent/`, which is mounted as `~/.ssh/keys`.
In `agent` mode it holds the public keys, and `dp-agent` starts a separate agent with the same keys.
In `mount` mode it also holds copies of the private keys.
A key with a passphrase asks for it inside the devpod in `mount` mode, so unattended jobs cannot use it.

## Create and use the devpod
If `lab-agent` exists from an earlier version: `devpod delete lab-agent --context devpod-agent`.
The `lab` key must be a deploy key of your `lab` repo (`bash ../generate-keys.sh`).
````bash
bash ../dp-agent up        # asks you to confirm keys and mode the first time
bash ../dp-agent ssh
# Inside the devpod:
cd /workspaces/lab-agent
bash verify.sh             # Expected: all lines show PASS
````

## Change the mode or the keys
1. Edit `devpod.env`, then run `bash ../dp-agent keys`. The mounted folder changes at once.
2. Close open connections and connect again.
3. For a new key also add it to `.devcontainer/ssh_config`.

After a restart of WSL, run `bash ../dp-agent keys` before you connect with an IDE.

## Clean up
````bash
bash ../dp-agent delete    # also stops the agent and removes the key copies
````

## Limits
- A plain `devpod up` or `devpod ssh` bypasses the script and would forward your normal agent.
- Switching to `agent` removes the key files, but anything that copied them earlier keeps them.
  Replace the key on GitHub if a devpod you distrust had it mounted.
