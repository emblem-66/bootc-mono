#!/bin/bash
set -euo pipefail


dnf install -y docker
systemctl enable docker

dnf install -y cockpit
systemctl enable cockpit #.service cockpit.socket


# RXTX4816 Cockpit compose
dnf install -y "$(curl -s https://api.github.com/repos/RXTX4816/cockpit-compose/releases/latest | grep -o 'https://[^"]*\latest.rpm' | head -n1)"
# Manual
#curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz
#curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz.sha256
#sha256sum -c cockpit-compose-latest.tar.gz.sha256
#tar -xzf cockpit-compose-latest.tar.gz
#mkdir -p /usr/share/cockpit/cockpit-compose
#cp -r cockpit-compose/* /usr/share/cockpit/cockpit-compose/

# 45Drives - Cockpit File Sharing
dnf install -y "$(curl -s https://api.github.com/repos/45Drives/cockpit-file-sharing/releases/latest | grep -o 'https://[^"]*el9\.noarch\.rpm' | head -n1)"






# BTRFS
btrbk
btrfsmaintanence

# DRIVES
hdparm
udisks
smartd

# UPS
nut
