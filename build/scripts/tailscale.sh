#!/usr/bin/env bash
set -xeuo pipefail

dnf install -y tailscale
systemctl enable tailscaled
