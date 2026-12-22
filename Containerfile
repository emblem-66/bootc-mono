FROM scratch AS ctx
FROM quay.io/fedora/fedora-bootc:latest AS builder
RUN bootc container lint
