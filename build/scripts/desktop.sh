#!/usr/bin/env bash
set -xeuo pipefail

# ─── Terra ────────────────────────────────────────────────────────────────────
dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys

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


# desktop layer

dnf -y remove intel-gpu-firmware

# NAS layer

dnf -y remove amd-gpu-firmware amd-ucode-firmware realtek-firmware


# ─── Base Packages ────────────────────────────────────────────────────────────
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


#dnf install -y dnf-plugins-core

dnf install -y \
	tailscale \
	firewalld \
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

# Greenboot
# greenboot greenboot-default-health-checks


dnf install -y tailscale
systemctl enable tailscaled 

dnf install -y smartmontools
systemctl enable smartd

dnf install -y firewalld
systemctl enable firewalld

#dnf install -y btrfsmaintenance
#systemctl enable btrfs-scrub.timer 

dnf install -y systemd-oomd-defaults
systemctl enable systemd-oomd

dnf install -y fwupd
systemctl enable fwupd-refresh.timer

# ─── Passwordless sudo ────────────────────────────────────────────────────────
echo "%wheel ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-passwordless-sudo
chmod 0440 /etc/sudoers.d/90-passwordless-sudo
visudo -cf /etc/sudoers.d/90-passwordless-sudo

# ─── Tailscale ────────────────────────────────────────────────────────────────
curl -fsSL -o /etc/yum.repos.d/tailscale.repo https://pkgs.tailscale.com/stable/fedora/tailscale.repo
dnf install -y tailscale
systemctl enable tailscaled


# ─── Auto updates ─────────────────────────────────────────────────────────────
cat /usr/lib/systemd/system/bootc-fetch-apply-updates.service
sed -i 's|^ExecStart=.*|ExecStart=/usr/bin/bootc update --quiet|' /usr/lib/systemd/system/bootc-fetch-apply-updates.service
systemctl enable bootc-fetch-apply-updates.timer

#mkdir -p /usr/lib/systemd/system/bootc-fetch-apply-updates.service.d
##printf '[Service]\nExecStart=\nExecStart=/usr/bin/bootc upgrade --quiet\n' > /usr/lib/systemd/system/bootc-fetch-apply-updates.service.d/10-stage-only.conf
#systemctl enable bootc-fetch-apply-updates.timer

# ─── Firewall ─────────────────────────────────────────────────────────────────
dnf install -y firewalld
systemctl enable firewalld



# ──────────────────────────────────────────────────────────────────────────────


# ──────────────────────────────────────────────────────────────────────────────


# ──────────────────────────────────────────────────────────────────────────────


# ──────────────────────────────────────────────────────────────────────────────


# ──────────────────────────────────────────────────────────────────────────────



