# A devpod with its own keys: agent or mount
- `../dp-agent` gives the devpod exactly the keys listed in `devpod.env`.
- `KEY_ACCESS` decides how.

| | `agent` | `mount` |
|---|---|---|
| Private key inside the devpod | No | Yes, readable |
| Works without a connection from the host | No | Yes |
| Agent forwarded | The devpod's own agent | None |

## How it works
`dp-agent` writes `.devcontainer/devcontainer.json` from `devcontainer.json.tmpl`. Edit only the template.

| Placeholder | Replaced with |
|---|---|
| `{{user}}` | `USER_IN_CONTAINER`, in quotes |
| `{{mounts}}` | the key mount in `mount` mode, nothing in `agent` mode |

Own mounts go before the placeholder: `"mounts": ["source=...", {{mounts}}]`.

- `agent`: no mounts. A separate agent holds the keys, and the public keys are copied into the devpod.
- `mount`: one mount, a host folder with copies of the private and public keys. No agent.

The user must exist in the image. The base image has `vscode`.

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

## Change the mode, user or keys
These are built into the container:
1. Edit `devpod.env`. For a new key also add it to `.devcontainer/ssh_config`.
2. Run `bash ../dp-agent up . --recreate`. Files in the project folder stay,
   other changes inside the container are lost.

After a restart of WSL, run `bash ../dp-agent keys` before you connect with an IDE.

## Clean up
````bash
bash ../dp-agent delete    # also stops the agent and removes the key copies
````

## Limits
- A plain `devpod up` or `devpod ssh` bypasses the script and would forward your normal agent.
- Switching to `agent` removes the key files, but anything that copied them earlier keeps them.
  Replace the key on GitHub if a devpod you distrust had it mounted.
