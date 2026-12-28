FROM scratch AS ctx
FROM quay.io/fedora/fedora-bootc:latest AS builder

RUN printf '[main]\nassumeyes=True\ninstall_weak_deps=False\ntsflags=nodocs\n' > /etc/dnf/dnf.conf && \
    rm -rf /usr/share/doc/* /usr/share/man/* /usr/share/info/*

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove python3


#RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
#    --mount=type=tmpfs,dst=/var \
#    --mount=type=tmpfs,dst=/tmp \
#    --mount=type=tmpfs,dst=/run \
#    dnf install -y 'dnf-plugins-core'

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    dnf remove -y 'nvidia-gpu-firmware' 'atheros-firmware' 'mt7xxx-firmware' 'sssd*' 'qemu-user-static*'


RUN bootc container lint
