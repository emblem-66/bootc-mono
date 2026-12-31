#!/usr/bin/env bash
set -xeuo pipefail

### DXP 4800 Plus
dnf install intel-gpu-firmware

# Docker
dnf remove '*docker*'
curl -fsSL -o /etc/yum.repos.d/docker-ce.repo https://download.docker.com/linux/fedora/docker-ce.repo
dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
systemctl enable docker

# Cockpit
dnf install cockpit
systemctl enable cockpit.socket #.service cockpit.socket

# RXTX4816 Cockpit compose
# https://github.com/RXTX4816/cockpit-compose
#dnf install -y "$(curl -s https://api.github.com/repos/RXTX4816/cockpit-compose/releases/latest | grep -o 'https://[^"]*\latest.rpm' | head -n1)"
# Manual
#curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz
#curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz.sha256
#sha256sum -c cockpit-compose-latest.tar.gz.sha256
#tar -xzf cockpit-compose-latest.tar.gz
#mkdir -p /usr/share/cockpit/cockpit-compose
#cp -r cockpit-compose/* /usr/share/cockpit/cockpit-compose/

# 45Drives - Cockpit File Sharing
# https://github.com/45Drives/cockpit-file-sharing
# dnf install -y "$(curl -s https://api.github.com/repos/45Drives/cockpit-file-sharing/releases/latest | grep -o 'https://[^"]*el9\.noarch\.rpm' | head -n1)"


chmod 0755 /usr/libexec/ensure-groups
systemctl enable firewalld.service ensure-groups.service
