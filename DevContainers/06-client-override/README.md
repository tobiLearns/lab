# SSH client override ForwardAgent no
- Your SSH client on the host refuses to forward the agent to this devpod.

## How it works
DevPod writes `ForwardAgent yes` for each devpod. `ssh` uses the **first** value it finds,
so our `ForwardAgent no` has to be read first:

````
~/.ssh/config                                   (you)
└─ Include devpod-keys/devpod_generated_config  (DevPod writes here)
   ├─ Include devpod-keys/devpod-lab-override.conf   -> ForwardAgent no
   └─ Host <workspace>.devpod ...                    -> ForwardAgent yes (ignored)
````
It affects `ssh` and desktop IDEs that use this config. `devpod up` and `devpod ssh` don't read it.

**Warning:** as long as the line is in `~/.ssh/config`, no `*.devpod` host gets your agent
through `ssh`, also in other scenarios and contexts.

## Before you start
- New to the ssh-agent, or none running? See [The SSH-Agent](../README-ssh-agent.md).
- On the host, `ssh-add -l` must reach an agent, best with at least one key.
- If `06-client-override` already exists, delete it first: `devpod delete 06-client-override`
- Set up the SSH files. This adds one `Include` line at the top of `~/.ssh/config`:
  ````bash
  bash setup-ssh.sh
  ````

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
devpod ssh 06-client-override
bash verify.sh devpod-ssh
exit

# Route "ssh"
ssh 06-client-override.devpod
cd /workspaces/06-client-override
bash verify.sh ssh
exit
````

| Agent visible | during `devpod up` | `devpod ssh` | `ssh 06-client-override.devpod` |
|---|---|---|---|
| Expected | yes | yes | no |

These values are derived from the DevPod v0.6.15 source code. `verify.sh` shows what really happens.
The record of `devpod up` is only written when the container is created.

### Check on the host (after `devpod up`)
````bash
ssh -G 06-client-override.devpod | grep -i '^forwardagent'
# Expected: forwardagent no

# Run "devpod up . --ide none" a second time, then:
cat ~/.ssh/devpod-keys/devpod_generated_config
# Expected: the Include is still at the top, and there is one block for this devpod
````

## Clean up
````bash
# On the host, in this order:
devpod delete 06-client-override
bash setup-ssh.sh remove
devpod context use default
````
The other scenarios set `SSH_CONFIG_PATH` back to the default with their `set-context.sh`.
