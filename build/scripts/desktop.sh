#!/usr/bin/env bash
set -xeuo pipefail

# RX9070, ASUS TUF B550 Gaming Plus
dnf install amd-gpu-firmware amd-ucode-firmware realtek-firmware

dnf install distrobox

# Bibata Cursor
REPO=https://github.com/rtgiskard/bibata_cursor
ASSET=Bibata-Modern-Ice.svg.tar.zst
DEST=/usr/share/icons
# mkdir -p "$DEST"
curl -fsSL "$REPO/releases/latest/download/$ASSET" | tar --zstd -x -C "$DEST"
# mkdir -p /usr/share/icons
# curl -fsSL https://github.com/rtgiskard/bibata_cursor/releases/latest/download/Bibata-Modern-Ice.svg.tar.zst | tar --zstd -x -C /usr/share/icons

# Niri & DMS
#dnf copr enable duxlabs/dms
#dnf install niri dms
#systemctl --user add-wants niri.service dms
curl -fsSL -o /etc/yum.repos.d/yalter-niri.repo https://copr.fedorainfracloud.org/coprs/yalter/niri/repo/fedora-rawhide/yalter-niri-fedora-rawhide.repo
curl -fsSL -o /etc/yum.repos.d/duxlabs-dms.repo https://copr.fedorainfracloud.org/coprs/duxlabs/dms/repo/fedora-rawhide/duxlabs-dms-fedora-rawhide.repo
dnf install -y niri
dnf install -y dms
dnf install -y dux-greeter
dnf install -y dux-files dux-edit dux-search #dux-icons dux-gop
dnf install -y alacritty
