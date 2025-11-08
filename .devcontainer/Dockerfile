FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Install XFCE desktop environment and VNC components
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    xfce4 \
    xfce4-terminal \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    dbus-x11 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
