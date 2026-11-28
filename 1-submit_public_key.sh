#!/usr/bin/env bash
# Displays the public key and prints a security reminder

if [ -f ~/.ssh/school.pub ]; then
    cat ~/.ssh/school.pub
    echo "REMINDER: Send ONLY this public key. Never share your private key."
else
    echo "Error: Public key ~/.ssh/school.pub not found." >&2
    exit 1
fi

