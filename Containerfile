FROM scratch AS ctx
FROM quay.io/fedora/fedora-bootc:latest AS builder

RUN printf '[main]\nassumeyes=True\ninstall_weak_deps=False\ntsflags=nodocs\n' > /etc/dnf/dnf.conf

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf install greenboot greenboot-default-health-checks && \
    systemctl enable greenboot-healthcheck.service

# shared base
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove 'python3*' && \
    dnf remove 'sssd*' && \
    dnf remove 'qemu-user-static*' && \
    dnf remove \
        nvidia-gpu-firmware \
        atheros-firmware \
        mt7xxx-firmware \
        brcmfmac-firmware \
        tiwilink-firmware \
        intel-audio-firmware \
        cirrus-audio-firmware \
        nxpwireless-firmware \
        intel-npu-firmware \
        qcom-wwan-firmware

# desktop layer
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove intel-gpu-firmware

# NAS layer
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove amd-gpu-firmware amd-ucode-firmware realtek-firmware

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    du -sch /usr/share/doc /usr/share/man /usr/share/info && \
    rm -rf /usr/share/doc/* /usr/share/man/* /usr/share/info/*

# Niri & DMS
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    curl -fsSL -o /etc/yum.repos.d/yalter-niri.repo https://copr.fedorainfracloud.org/coprs/yalter/niri/repo/fedora-rawhide/yalter-niri-fedora-rawhide.repo && \
    curl -fsSL -o /etc/yum.repos.d/duxlabs-dms.repo https://copr.fedorainfracloud.org/coprs/duxlabs/dms/repo/fedora-rawhide/duxlabs-dms-fedora-rawhide.repo && \
    dnf install -y niri && \
    dnf install -y dms && \
    dnf install -y dux-greeter && \
    dnf install -y dux-files dux-edit dux-search dux-icons dux-gop && \
    dnf install -y alacritty

#    dnf copr enable yalter/niri && \
#    dnf copr enable duxlabs/dux && \    

RUN bootc container lint
