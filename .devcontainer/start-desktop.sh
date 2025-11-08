#!/bin/bash
set -e

echo "🚀 Starting XFCE Desktop Environment..."

# Set display
export DISPLAY=:99

# Start Xvfb (X Virtual Frame Buffer)
echo "Starting Xvfb..."
Xvfb :99 -screen 0 1280x800x24 &
XVFB_PID=$!
sleep 2

# Start XFCE with dbus-launch
echo "Starting XFCE4 session with dbus-launch..."
dbus-launch startxfce4 &
XFCE_PID=$!
sleep 3

# Start x11vnc
echo "Starting x11vnc on port 5901..."
x11vnc -display :99 -nopw -forever -shared -rfbport 5901 &
X11VNC_PID=$!
sleep 2

# Detect workspace URL for Gitpod
if command -v gitpod &> /dev/null; then
    # Use Gitpod CLI to get the proper URL
    NOVNC_URL=$(gitpod environment port list | grep "6080" | awk '{print $3}')
    if [ -n "$NOVNC_URL" ]; then
        echo "✅ Gitpod environment detected"
        echo "📺 noVNC URL: ${NOVNC_URL}/vnc.html"
    else
        NOVNC_URL="http://localhost:6080"
        echo "⚠️  Could not detect Gitpod URL, using localhost"
        echo "📺 noVNC URL: ${NOVNC_URL}/vnc.html"
    fi
else
    NOVNC_URL="http://localhost:6080"
    echo "✅ Local environment detected"
    echo "📺 noVNC URL: ${NOVNC_URL}/vnc.html"
fi

# Start websockify with noVNC
echo "Starting websockify on port 6080..."
websockify --web=/usr/share/novnc/ 6080 localhost:5901 &
WEBSOCKIFY_PID=$!
sleep 2

echo ""
echo "✅ XFCE Desktop is ready!"
echo "🌐 Access the desktop at: ${NOVNC_URL}"
echo ""
echo "Process IDs:"
echo "  Xvfb: $XVFB_PID"
echo "  XFCE: $XFCE_PID"
echo "  x11vnc: $X11VNC_PID"
echo "  websockify: $WEBSOCKIFY_PID"
echo ""

# Keep the script running
wait
