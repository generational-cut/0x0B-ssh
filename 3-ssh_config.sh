#!/usr/bin/env bash
# Configures the local SSH client to use ~/.ssh/school and refuse passwords

mkdir -p ~/.ssh
chmod 700 ~/.ssh

cat << 'EOF' >> ~/.ssh/config
Host *
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
EOF

chmod 600 ~/.ssh/config

