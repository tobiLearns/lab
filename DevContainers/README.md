# DevPod SSH key lab

This repo shows example scenarios for configuring a devpod, with the focus on SSH keys:
which keys a devcontainer can use, how they get there, and what stays on the host.  
Devpod version v0.6.15 was used on Linux with Docker provider.

The scenarios cover:
- mounting keys and SSH configuration into the container
- preparing the container with `postCreateCommand` or an own Dockerfile
- forwarding the SSH agent, and the ways to prevent it
- wrapper scripts which keep the settings of a devpod in one place
- a separate SSH agent per devpod, holding only the keys it needs
- private dotfiles with their own deploy key

Start with 01 to see the default behaviour. For your own project, use
[10-dotfiles](10-dotfiles), the complete example (without dotfiles: [09-dedicated-agent](09-dedicated-agent)).

The examples are made for learning. Each scenario has its own README with the steps and limits.

## Scenarios

| Folder | Shows |
|---|---|
| 01-defaults | What DevPod provides without any SSH configuration |
| 02-mounts-postcreate | Keys and SSH config via mounts, folders prepared by postCreateCommand |
| 03-mounts-dockerfile | Same mounts, folders prepared by a Dockerfile |
| 04-context-forwarding | Block forwarding with `SSH_AGENT_FORWARDING=false` |
| 05-no-key-loading | Stop DevPod loading keys into the host agent |
| 06-client-override | Block forwarding in the SSH client |
| 07-no-agent-on-host | Start DevPod without an agent |
| 08-wrapper-script | All host settings in one place, using the `dp` script |
| 09-dedicated-agent | Own keys per devpod, forwarded or mounted, using `dp-agent` |
| 10-dotfiles | The complete example: 09 plus private dotfiles |

01 to 03 do not isolate the container from the host SSH agent. 04 to 07 show ways to do that.

## Once, for 02, 03 and 10

    bash generate-keys.sh

Add the two public keys to GitHub as deploy keys.

## SSH-Agent

See [The SSH-Agent](README-ssh-agent.md): what it is, how to start it, how to add and remove keys.

## Examples

Each folder has its own README.md with the steps.
01 to 07 use the DevPod context `devpod-lab`, which `set-context.sh` creates on the first run.
08 to 10 use their own contexts, which `dp` and `dp-agent` create.
