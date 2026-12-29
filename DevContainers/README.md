# DevPod SSH key lab (DevPod v0.6.15, Linux, Docker provider)

| Folder | Shows |
|---|---|
| 01-defaults | What DevPod provides without any SSH configuration |
| 02-mounts-postcreate | Keys and SSH config via mounts, folders prepared by postCreateCommand |
| 03-mounts-dockerfile | Same mounts, folders prepared by a Dockerfile |

None of these isolates the container from the host SSH agent.

## Once, for 02 and 03

    bash generate-keys.sh

Add the two public keys to GitHub as deploy keys.

## Examples

Each folder has its own README.md with the steps.
All of them use the DevPod context `devpod-lab`, which `set-context.sh` creates on the first run.
