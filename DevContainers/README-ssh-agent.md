# The SSH-Agent

## What is it?
`ssh-agent` is a small program that runs on your computer and holds your private keys in memory.
When `ssh` or `git` has to log in, it asks the agent to sign the login request.
The private key itself is never handed out.

Programs find the agent through the environment variable `SSH_AUTH_SOCK`,
which contains the path of a socket file.

**Agent forwarding** makes this socket usable on a remote machine, here: inside the devpod.
Processes there cannot read your keys, but they can **use** all of them as long as
the connection is open.

## Is an agent running?
````bash
ssh-add -l
````
| Output | Meaning |
|---|---|
| A list of keys | Agent is running and has keys |
| `The agent has no identities.` | Agent is running but empty |
| `Could not open a connection to your authentication agent.` | No agent reachable |

## Start the agent (for example in WSL)
````bash
eval "$(ssh-agent -s)"
````
This agent is only known to **this terminal** and programs started from it.
Run the `devpod` and `ssh` commands of the lab in the same terminal.
Do not run the command again while an agent is reachable, or you get a second one.

If you use WSL: the agent inside WSL and the agent of Windows are two different agents.
Windows programs also read the Windows SSH config, not the one in WSL.

### Optional: start it automatically
The tool `keychain` reuses one agent for all your terminals.
````bash
sudo apt install keychain
# then add this line to ~/.bashrc (adjust the key name):
eval "$(keychain --eval --quiet id_ed25519)"
````
The agent then stays available until WSL shuts down.
Do not use this while working on scenario 05, which needs a fresh, empty agent.

## Add and remove keys
````bash
ssh-add ~/.ssh/id_ed25519          # add a key (asks for the passphrase, if it has one)
ssh-add -t 1h ~/.ssh/id_ed25519    # add it for one hour only
ssh-add -l                         # list the keys in the agent
ssh-add -d ~/.ssh/id_ed25519       # remove this key
ssh-add -D                         # remove all keys
ssh-agent -k                       # stop the agent started with "eval" above
````
Removing a key from the agent does not delete the key file.

## No key yet?
For the lab you can create a test key. It does not need to be registered anywhere.
````bash
ssh-keygen -t ed25519 -f ~/.ssh/lab_agent_key -N "" -C "lab-agent-test"
ssh-add ~/.ssh/lab_agent_key
````
It has no passphrase, so delete it after the lab:
````bash
ssh-add -d ~/.ssh/lab_agent_key
rm ~/.ssh/lab_agent_key ~/.ssh/lab_agent_key.pub
````

## Note on DevPod
With the default settings, `devpod ssh` adds the keys without passphrase from `~/.ssh/`
to your agent by itself (see scenario 05).
