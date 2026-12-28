#!/usr/bin/env bash
export DISPLAY=:99
pkill -f "Xvfb :99" 2>/dev/null || true
pkill -f "x11vnc" 2>/dev/null || true
pkill -f "websockify" 2>/dev/null || true
sleep 1
Xvfb :99 -screen 0 1280x720x24 -ac &
sleep 1
openbox &
tint2 &
x11vnc -display :99 -nopw -listen 127.0.0.1 -rfbport 5900 -forever -shared -bg
websockify --web=/usr/share/novnc/ 127.0.0.1:6080 127.0.0.1:5900 &
echo "Virtual Desktop running on DISPLAY=:99 (noVNC on localhost:6080)"
DISPLAY=:99 feh --bg-fill "$HOME/workspace/wallpaper.jpg" 2>/dev/null
