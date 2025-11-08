# XFCE Desktop on Gitpod

This repository provides a fully functional XFCE desktop environment accessible through noVNC in your browser on Gitpod.

## Features

- **XFCE Desktop Environment**: Lightweight and fully functional Linux desktop
- **noVNC Access**: Browser-based VNC client, no additional software needed
- **Automatic Startup**: Desktop launches automatically when workspace starts
- **Gitpod Integration**: Automatically detects workspace URL and opens noVNC client

## How It Works

The configuration uses the following components:

1. **Xvfb**: Virtual framebuffer for X11 (runs on display :99)
2. **XFCE4**: Desktop environment with dbus-launch for proper session management
3. **x11vnc**: VNC server exposing the virtual display (port 5901)
4. **websockify**: WebSocket proxy for browser access (port 6080)
5. **noVNC**: HTML5 VNC client served through websockify

## Architecture

```
Browser → noVNC (port 6080) → websockify → x11vnc (port 5901) → Xvfb :99 → XFCE4
```

## Files

- `.devcontainer/Dockerfile`: Installs all required packages
- `.devcontainer/devcontainer.json`: Configures ports and post-create commands
- `.devcontainer/start-desktop.sh`: Startup script that launches all services in sequence
- `.gitpod.yml`: Gitpod task configuration to auto-start desktop

## Usage

### On Gitpod

1. Open this repository in Gitpod
2. The desktop will start automatically
3. noVNC will open in a new browser tab
4. Click "Connect" to access the XFCE desktop

### Locally (with Dev Containers)

1. Open in VS Code with Dev Containers extension
2. Reopen in container
3. Run: `.devcontainer/start-desktop.sh`
4. Access at: http://localhost:6080/vnc.html

## Ports

- **5901**: VNC server (internal, not exposed)
- **6080**: noVNC web client (automatically opened)

## Customization

### Change Screen Resolution

Edit `.devcontainer/start-desktop.sh` and modify the Xvfb line:

```bash
Xvfb :99 -screen 0 1920x1080x24 &  # Change from 1280x800x24
```

### Install Additional Software

Add packages to `.devcontainer/Dockerfile`:

```dockerfile
RUN apt-get update && apt-get install -y \
    firefox \
    gimp \
    && apt-get clean
```

## Troubleshooting

### Desktop not starting

Check the task logs in Gitpod terminal:
```bash
ps aux | grep -E "(Xvfb|xfce|x11vnc|websockify)"
```

### Can't connect to noVNC

Verify ports are listening:
```bash
netstat -tlnp | grep -E "(5901|6080)"
```

### Black screen in noVNC

Wait a few seconds for XFCE to fully initialize, then refresh the browser.

## Credits

Built for Gitpod environments with automatic workspace URL detection.
