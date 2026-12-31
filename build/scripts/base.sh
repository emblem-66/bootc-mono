#!/usr/bin/env bash
set -xeuo pipefail

# ─── Terra ────────────────────────────────────────────────────────────────────
#dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys

# ─── Debloat ──────────────────────────────────────────────────────────────────
unwanted_packages=(
	"qemu-user-static*"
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

rm -rf /usr/share/doc/* /usr/share/man/* /usr/share/info/*

# ─── Base Packages ────────────────────────────────────────────────────────────




dnf install \
	zram-generator-defaults \
	smartmontools \
	lm_sensors \
	btop \
	fzf \
	rsync \
	nvme-cli \
	pciutils \
	usbutils \
	ethtool \



#mkdir -p /usr/lib/systemd/system/bootc-fetch-apply-updates.service.d
##printf '[Service]\nExecStart=\nExecStart=/usr/bin/bootc upgrade --quiet\n' > /usr/lib/systemd/system/bootc-fetch-apply-updates.service.d/10-stage-only.conf
#systemctl enable bootc-fetch-apply-updates.timer


# ─── System services ──────────────────────────────────────────────────────────
# Tailscale
curl -fsSL -o /etc/yum.repos.d/tailscale.repo https://pkgs.tailscale.com/stable/fedora/tailscale.repo
dnf install tailscale
systemctl enable tailscaled
# Firewall
dnf install firewalld
systemctl enable firewalld
# Greenboot
dnf install greenboot greenboot-default-health-checks
#systemctl enable greenboot
# Smartd
dnf install smartmontools
systemctl enable smartd
# OOMD
dnf install systemd-oomd-defaults
systemctl enable systemd-oomd
# fwupd
dnf install fwupd
systemctl enable fwupd-refresh.timer


# ─── Packages ─────────────────────────────────────────────────────────────────
wanted_packages=(
	"zram-generator-defaults"
	"smartmontools"
	"lm_sensors"
	"btop"
	"rsync"
	"fzf"
	"nvme-cli""pciutils"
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

# ─── Auto updates ─────────────────────────────────────────────────────────────
cat /usr/lib/systemd/system/bootc-fetch-apply-updates.service
sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
systemctl enable bootc-fetch-apply-updates.timer

# ──────────────────────────────────────────────────────────────────────────────
