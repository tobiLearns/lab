# Simple DevContainer
- This devcontainer uses the lab context `devpod-lab` with DevPod's default settings (telemetry is off).

## Create a devpod
- Set the context options. This also makes `devpod-lab` the active context:
  ````bash
  bash set-context.sh
  ````
- Create a devpod from `.devcontainer/devcontainer.json` by running:
  ````bash
  # Create the devpod:
  devpod up --debug . --ide none
  # Connect to the devpod:
  devpod ssh 01-defaults
  ````

## What is available inside the devpod?
- The setup of this scenario forwards the host's ssh-agent into the devpod.
- Thus the devpod can use all keys which are loaded in the host's ssh-agent.
- On `devpod ssh`, DevPod also runs `ssh-add` for the keys without passphrase directly in the host's `~/.ssh/`.
  Subfolders are not searched. These keys stay loaded in the host's agent.
- The key files themselves are not copied into the devpod.

### Check
````bash
# run all checks:
bash verify.sh
````

## Clean up
````bash
# On the host:
devpod delete 01-defaults
devpod context use default
````
