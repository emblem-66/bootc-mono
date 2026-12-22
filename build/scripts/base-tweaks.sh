#!/usr/bin/env bash
set -xeuo pipefail

# ─── Debloat ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
rpm -qa --qf '%{NAME}\n' | sort
dnf remove -y \
  'qemu-user-static*' \
  'sssd*'

# ─── Passwordless sudo ────────────────────────────────────────────────────────
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo

# ─── Tailscale ────────────────────────────────────────────────────────────────
dnf install -y tailscale
systemctl enable tailscaled

# ─── Auto updates ─────────────────────────────────────────────────────────────
cat /usr/lib/systemd/system/bootc-fetch-apply-updates.service
sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
systemctl enable bootc-fetch-apply-updates.timer

# ─── Services ─────────────────────────────────────────────────────────────────




# ──────────────────────────────────────────────────────────────────────────────
