# Context option SSH_AGENT_FORWARDING
- Turns off DevPod's own agent forwarding.

## How it works
`SSH_AGENT_FORWARDING=false` is checked by `devpod ssh` (and by the browser IDE).
It is not checked during `devpod up`, and not when your `ssh` client or desktop IDE connects,
because there the client itself asks for forwarding (`ForwardAgent yes` in the SSH config).

## Why do we look at `devpod up`?
`devpod up` does more than create the container. It also runs the commands of the repository
inside it, such as `postCreateCommand`. In DevPod v0.6.15 your agent is forwarded during
this step, and `SSH_AGENT_FORWARDING=false` is not checked there.

So a script of the repository, or a package it installs in `postCreateCommand`, could use your keys
to log in to any server or repository they open, without asking you. This matters most for
the first `devpod up` of a repository you do not fully trust.

Blocking only `devpod ssh` would therefore not be enough. Scenario 07 closes this route.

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
  devpod up --debug . --ide none
  ````

### Check
Connect in two ways and run the script each time:
````bash
# Route "devpod ssh"
devpod ssh 04-context-forwarding
bash verify.sh devpod-ssh
exit

# Route "ssh"
ssh 04-context-forwarding.devpod
cd /workspaces/04-context-forwarding
bash verify.sh ssh
exit
````

| Agent visible | during `devpod up` | `devpod ssh` | `ssh 04-context-forwarding.devpod` |
|---|---|---|---|
| Expected | yes | no | yes |

These values are derived from the DevPod v0.6.15 source code. `verify.sh` shows what really happens.
The record of `devpod up` is only written when the container is created.

## Clean up
````bash
# On the host:
devpod delete 04-context-forwarding
devpod context use default
````
