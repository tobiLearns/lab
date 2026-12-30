# Context option SSH_ADD_PRIVATE_KEYS
- Stops DevPod from loading your keys into the host's agent. The agent is still forwarded.

## How it works
By default DevPod runs `ssh-add` for keys without passphrase directly in the host's `~/.ssh/`.
With this option `false` it leaves the agent's content as it is.

## Before you start
- New to the ssh-agent, or none running? See [The SSH-Agent](../README-ssh-agent.md).
- On the host, `ssh-add -l` must reach an agent, best with at least one key.
- The difference is visible **on the host**, so start with a fresh, empty agent.
  You need at least one key without passphrase directly in `~/.ssh/`.
  ````bash
  eval "$(ssh-agent -s)"
  ssh-add -l      # Expected: The agent has no identities.
  ````
  Use this same terminal for all following steps.

## Create a devpod
- Set the context options. This also makes `devpod-lab` the active context:
  ````bash
  bash set-context.sh
  ````
- Create the devpod:
  ````bash
  devpod up --debug . --ide none
  ````

### Check
Connect in two ways and run the script each time:
````bash
# Route "devpod ssh"
devpod ssh 05-no-key-loading
bash verify.sh devpod-ssh
exit

# Route "ssh"
ssh 05-no-key-loading.devpod
cd /workspaces/05-no-key-loading
bash verify.sh ssh
exit
````

| Agent visible | during `devpod up` | `devpod ssh` | `ssh 05-no-key-loading.devpod` |
|---|---|---|---|
| Expected | yes | yes | yes |

These values are derived from the DevPod v0.6.15 source code. `verify.sh` shows what really happens.
The record of `devpod up` is only written when the container is created.

### Check on the host
````bash
ssh-add -l
# Expected: still no identities.
# For comparison, the same steps with 01-defaults add your keys.
````
Some desktop keyrings load keys by themselves. Then this test is not meaningful.

## Clean up
````bash
# On the host:
devpod delete 05-no-key-loading
devpod context use default
````
````bash
# Stop the temporary agent (in the terminal where you started it)
ssh-agent -k
````
