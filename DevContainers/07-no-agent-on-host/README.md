# Start DevPod without an ssh-agent
- DevPod and `ssh` get no agent, so there is nothing to forward.

## How it works
`env -u SSH_AUTH_SOCK <command>` runs one command without the variable that points to the agent.
It protects only commands started this way. Your terminal keeps its agent, and an IDE
that is already running can still forward it.

## Before you start
- New to the ssh-agent, or none running? See [The SSH-Agent](../README-ssh-agent.md).
- On the host, `ssh-add -l` must reach an agent, best with at least one key.

## Create a devpod
- Set the context options. This also makes `devpod-lab` the active context:
  ````bash
  bash set-context.sh
  ````
- Create the devpod:
  ````bash
  env -u SSH_AUTH_SOCK devpod up --debug . --ide none
  ````

### Check
Connect in two ways and run the script each time:
````bash
# Route "devpod ssh"
env -u SSH_AUTH_SOCK devpod ssh 07-no-agent-on-host
bash verify.sh devpod-ssh
exit

# Route "ssh"
env -u SSH_AUTH_SOCK ssh 07-no-agent-on-host.devpod
cd /workspaces/07-no-agent-on-host
bash verify.sh ssh
exit
````

| Agent visible | during `devpod up` | `devpod ssh` | `ssh 07-no-agent-on-host.devpod` |
|---|---|---|---|
| Expected | no | no | no |

These values are derived from the DevPod v0.6.15 source code. `verify.sh` shows what really happens.
The record of `devpod up` is only written when the container is created.

### Counter-check
Connect once **without** the prefix: `devpod ssh 07-no-agent-on-host`.
`ssh-add -l` then shows your keys again.

If your `~/.ssh/config` sets `IdentityAgent` (for example for a password manager), `ssh` can still
find that agent without the variable.

## Clean up
````bash
# On the host:
devpod delete 07-no-agent-on-host
devpod context use default
````
