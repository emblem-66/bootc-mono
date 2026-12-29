FROM scratch AS ctx
FROM quay.io/fedora/fedora-bootc:latest AS builder

RUN printf '[main]\nassumeyes=True\ninstall_weak_deps=False\ntsflags=nodocs\n' > /etc/dnf/dnf.conf

#RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
#    --mount=type=tmpfs,dst=/var \
#    --mount=type=tmpfs,dst=/tmp \
#    --mount=type=tmpfs,dst=/run \
#    rpm -qa --requires | grep -E 'python3|/usr/bin/python'

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf install --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys
#    dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    rpm -qa --queryformat '%{NAME}\t' --requires | awk '$2 ~ /python3|\/usr\/bin\/python/'

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove python3

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove -y 'sssd*' 'qemu-user-static*'

# shared base
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf -y remove \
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
    dnf -y remove intel-gpu-firmware

# NAS layer
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf -y remove amd-gpu-firmware amd-ucode-firmware realtek-firmware

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    rm -rf /usr/share/doc/* /usr/share/man/* /usr/share/info/*

RUN bootc container lint
