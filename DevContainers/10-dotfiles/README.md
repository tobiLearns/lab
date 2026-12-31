# The complete example: own keys and private dotfiles
Scenario 09 plus dotfiles. See its README for the two modes and how to change settings.

| Key | Repository | Access |
|---|---|---|
| `lab_repo_key` | `lab` | write, if you want to push |
| `dotfiles_deploy_key` | your dotfiles | read-only |

## Prepare (on the host)
1. `bash ../generate-keys.sh`
2. Add each public key to its repository as a deploy key.
3. Replace `YOUR_USER` in `devpod.env`.

## Create and use the devpod
````bash
bash ../dp-agent up        # asks you to confirm keys and dotfiles
bash ../dp-agent ssh
# Inside the devpod:
cd /workspaces/lab-dot
bash verify.sh             # Expected: all lines show PASS
````

## How the dotfiles get in
`dp-agent` passes `DOTFILES` to `devpod up --dotfiles`. DevPod clones the repository to
`~/dotfiles` and runs its install script (for example `install.sh`).

DevPod reads the user for this step from its own SSH entry. Therefore `dp-agent` lets DevPod
write that entry to `~/.ssh/devpod-keys/agents/lab-dot.devpod-ssh`, which `ssh` never reads.
Without it, the dotfiles would go to `root`.

The context option `DOTFILES_URL` does the same job. It isn't used here, because all
devpods of `dp-agent` share one context.

## Limits
- The install script can use every key of the devpod. Only use dotfiles you trust.
- After installation the dotfiles key stays usable inside the devpod.
- An existing `~/dotfiles` is not updated by `up`: run `git -C ~/dotfiles pull`.
