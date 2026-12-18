#!/usr/bin/env bash
set -xeuo pipefail

dnf config-manager setopt fedora-cisco-openh264.enabled=0

remove_packages=(
  'qemu-user-static*'
  'sssd*'
)
mapfile -t remove_packages < <(grep -hv '^\s*#\|^\s*$' /ctx/packages/common/debloat)
[[ ${#remove_packages[@]} -gt 0 ]] && dnf remove -y "${remove_packages[@]}"

# Update policies
sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
sed -i 's|#AutomaticUpdatePolicy.*|AutomaticUpdatePolicy=stage|' /etc/rpm-ostreed.conf

# Disable layering
sed -i 's|#LockLayering.*|LockLayering=true|' /etc/rpm-ostreed.conf

# Passwordless sudo
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo



