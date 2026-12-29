#!/usr/bin/env bash
set -xeuo pipefail

# ─── Debloat ─────────────────────────────────────────────────────────────────
unwanted_packages=(
  "sssd*"
  "python3*"
  "nvidia-gpu-firmware"
  "atheros-firmware"
  "mt7xxx-firmware"
  "brcmfmac-firmware"
  "tiwilink-firmware"
  "intel-audio-firmware"
  "cirrus-audio-firmware"
  "nxpwireless-firmware"
  "intel-npu-firmware"
  "qcom-wwan-firmware"
)

for pkg in "${unwanted_packages[@]}"; do
  dnf remove "$pkg"
done

# ─── Base packages ───────────────────────────────────────────────────────────
wanted_packages=(
  "tailscale"
	"firewalld"
	"zram-generator-defaults"
  "smartmontools"
	"lm_sensors"
	"btop"
	"rsync"
  "fzf"
  "nvme-cli"
  "pciutils"
  "usbutils"
  "ethtool"
)

for pkg in "${wanted_packages[@]}"; do
  dnf remove "$pkg"
done

# ─── Passwordless sudo ────────────────────────────────────────────────────────
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo
visudo -cf /etc/sudoers.d/90-passwordless-sudo

# ─── Tailscale ────────────────────────────────────────────────────────────────
dnf install -y tailscale
systemctl enable tailscaled

# ─── Auto updates ─────────────────────────────────────────────────────────────
cat /usr/lib/systemd/system/bootc-fetch-apply-updates.service
sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
systemctl enable bootc-fetch-apply-updates.timer

# ─── Services ─────────────────────────────────────────────────────────────────




# ──────────────────────────────────────────────────────────────────────────────
