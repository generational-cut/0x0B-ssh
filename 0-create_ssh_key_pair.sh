#!/usr/bin/env bash
# Generates a 4096-bit RSA SSH key pair named school in ~/.ssh/

mkdir -p ~/.ssh && chmod 700 ~/.ssh && ssh-keygen -t rsa -b 4096 -N "betty" -f ~/.ssh/school
