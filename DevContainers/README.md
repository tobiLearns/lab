# DevPod SSH key lab (DevPod v0.6.15, Linux, Docker provider)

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

01 to 03 do not isolate the container from the host SSH agent. 04 to 07 show ways to do that.

## Once, for 02 and 03

    bash generate-keys.sh

Add the two public keys to GitHub as deploy keys.

## SSH-Agent

See [The SSH-Agent](README-ssh-agent.md): what it is, how to start it, how to add and remove keys.

## Examples

Each folder has its own README.md with the steps.
All of them use the DevPod context `devpod-lab`, which `set-context.sh` creates on the first run.
