# 0x0B-ssh

This project demonstrates secure SSH access to a Linux staging server using RSA keys, client configuration and Puppet automation.

## Requirements

Ubuntu, Bash, OpenSSH and Puppet. Run the client scripts on your local workstation using your assigned server username.

## Usage

Make the scripts executable:

```bash
chmod +x *.sh
```

| File | Purpose |
| --- | --- |
| `0-create_ssh_key_pair.sh` | Generates a passphrase-protected 4096-bit RSA key pair named `school`. |
| `1-submit_public_key.sh` | Displays the public key for registration by the administrator. |
| `2-use_a_private_key.sh` | Connects to the server using the private key. |
| `3-ssh_config.sh` | Configures SSH to use the school key and disable password authentication. |
| `100-puppet_ssh_config.pp` | Enforces the required SSH client settings. |

Run the scripts in order, waiting for the administrator to register your public key before Task 2:

```bash
./0-create_ssh_key_pair.sh
./1-submit_public_key.sh
./2-use_a_private_key.sh
# Exit the remote session before continuing locally.
./3-ssh_config.sh
```

## Deployment access

Ensure `school.pub` is registered in your remote user's `~/.ssh/authorized_keys`. On the remote server, set:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

## Puppet and verification

Run locally:

```bash
puppet parser validate 100-puppet_ssh_config.pp
puppet apply 100-puppet_ssh_config.pp
ssh-keygen -lf ~/.ssh/school.pub
ssh -G username@server-ip | grep -E 'identityfile|passwordauthentication'
ssh -v username@server-ip
```

Replace the username and IP with your assigned server details. Verify a 4096-bit RSA key, `IdentityFile ~/.ssh/school`, `PasswordAuthentication no` and successful public-key authentication. Reapplying Puppet should correct changes to the managed settings.

## Security

Share only `school.pub` with the administrator. Never print, share or commit the private key `school`. The private key proves your identity to the server; its local passphrase is different from the server account password. Use `git ls-files` before submission to confirm that no private key is tracked.
