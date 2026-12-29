# Mounts and Dockerfile
- Same mounts as scenario 02. A `Dockerfile` prepares the folders and `known_hosts` instead of `postCreateCommand`.

## Create a devpod
- Once on the host: create the keys and add the public keys on GitHub as deploy keys:
  ````bash
  bash ../generate-keys.sh
  ````
- Set the context options. This also makes `devpod-lab` the active context:
  ````bash
  bash set-context.sh
  ````
- Create a devpod from `.devcontainer/devcontainer.json` and `.devcontainer/Dockerfile` by running:
  ````bash
  # Create the devpod:
  devpod up --debug . --ide none
  # Connect to the devpod:
  devpod ssh 03-mounts-dockerfile
  ````

## The key for the `lab` repo
`lab_repo_key` gives access to one repository only. It is a placeholder for any key you want in a devpod.

### Add it to GitHub
1. Show the public key on the host: `cat ~/.ssh/devpod-keys/lab_repo_key.pub`
2. On GitHub, open the repository `lab` > **Settings** > **Deploy keys** > **Add deploy key**.
3. Enter a title, for example `devpod-lab-repo`, and paste the public key.
4. Tick **Allow write access** only if the devpod has to push. Click **Add key**.

Inside the devpod, use the host name `github-lab` instead of `github.com`:
````bash
git clone git@github-lab:<user>/lab.git
````

A more general key is possible too: add the public key to your GitHub account
(**Settings** > **SSH and GPG keys**). It then reaches everything your account can reach,
and `verify.sh` reports FAIL for it, because it is not limited to `lab`.

### Add more keys
A deploy key works for one repository only, so create one key per repository:
1. `ssh-keygen -t ed25519 -f ~/.ssh/devpod-keys/other_repo_key -N "" -C "devpod-other"`
2. Add `other_repo_key.pub` as a deploy key of that repository.
3. Add a mount for it in `.devcontainer/devcontainer.json`.
4. Add a `Host github-other` block in `.devcontainer/ssh_config`.
5. Recreate the devpod: `devpod up . --recreate --ide none`

## What is available inside the devpod?
- The dotfiles key, the `lab` repo key and the SSH config are mounted read-only into `~/.ssh/`.
- `git@github-lab` uses the key of the `lab` repo, `git@github-dotfiles` uses the dotfiles key.
- The host's ssh-agent is still forwarded, so this setup does not isolate the devpod.

### Check
````bash
# Inside the devpod:
bash verify.sh
# Expected: all lines show PASS
````

## Clean up
````bash
# On the host:
devpod delete 03-mounts-dockerfile
devpod context use default
````
