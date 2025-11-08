#!/bin/bash
set -e

echo "🚀 Starting XFCE desktop..."

# Gerekli paketler
sudo apt-get update -y
sudo apt-get install -y xfce4 xfce4-goodies x11vnc xvfb novnc websockify dbus-x11

# Ekran
export DISPLAY=:99
Xvfb :99 -screen 0 1280x800x16 &

# Masaüstü
dbus-launch startxfce4 &

# VNC Sunucusu
x11vnc -display :99 -nopw -forever -shared -rfbport 5901 &

# WebSocket proxy (noVNC)
websockify --web=/usr/share/novnc/ 6080 localhost:5901 &

echo "✅ XFCE masaüstü başlatıldı. Tarayıcıdan 6080 portuna bağlanabilirsin."
sleep infinity
