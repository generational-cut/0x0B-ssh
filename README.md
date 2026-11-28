# 0x0B. SSH

This project covers setting up and automating secure, passwordless SSH authentication on Ubuntu servers using RSA key pairs, custom SSH client configurations, and Puppet.

## Files
* `0-create_ssh_key_pair.sh`: Generates a 4096-bit RSA key pair named `school` in `~/.ssh/` protected by a passphrase.
* `1-submit_public_key.sh`: Displays the public key (`~/.ssh/school.pub`) along with a security warning.
* `2-use_a_private_key.sh`: Connects to the remote staging server using the `school` private key.
* `3-ssh_config.sh`: Configures the local SSH client (`~/.ssh/config`) to use the `school` private key and refuse password authentication.
* `100-puppet_ssh_config.pp`: Puppet manifest that automates and enforces the local SSH client configuration.

## Usage
Ensure all Bash scripts have execution permissions (`chmod +x *.sh`) before running them with `./<script_name>.sh`. Apply the Puppet manifest using `puppet apply 100-puppet_ssh_config.pp`.

