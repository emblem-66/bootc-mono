#!/usr/bin/env bash
set -xeuo pipefail

#dnf config-manager setopt fedora-cisco-openh264.enabled=0

rpm -qa --qf '%{NAME}\n' | sort


install_packages=(
  'tailscale*'
)

remove_packages=(
  'qemu-user-static*'
  'sssd*'
)

dnf remove -y "${remove_packages[@]}"
dnf install -y "${install_packages[@]}"

rpm -qa --qf '%{NAME}\n' | sort

service_enable=(
  'tailscaled'
)

service_disable=(
  'bootc-fetch-apply-updates.service'
)

systemctl disable "${service_disable[@]}"
systemctl enable "${service_enable[@]}"

cat /usr/lib/systemd/system/bootc-fetch-apply-updates.service

cat /etc/rpm-ostreed.conf

# Update policies
# sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
# sed -i 's|#AutomaticUpdatePolicy.*|AutomaticUpdatePolicy=stage|' /etc/rpm-ostreed.conf

# Disable layering
# sed -i 's|#LockLayering.*|LockLayering=true|' /etc/rpm-ostreed.conf

# Passwordless sudo
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo
