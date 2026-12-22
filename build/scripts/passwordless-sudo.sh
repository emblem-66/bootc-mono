#!/usr/bin/env bash
set -xeuo pipefail

# Passwordless sudo
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo
