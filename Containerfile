FROM scratch AS ctx

#COPY --chmod=0755 ./build /

COPY ./build /

FROM quay.io/fedora/fedora-bootc:latest as builder

COPY ./rootfs/ /

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/var \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    bash /ctx/scripts/base.sh && \
    bash /ctx/scripts/server.sh

RUN --network=none bootc container lint
