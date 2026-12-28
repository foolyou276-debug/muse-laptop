#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
export TMPDIR="$HOME/workspace/tmp"
WS="$HOME/workspace"
mkdir -p "$WS/tmp" "$WS/bin" "$WS/recordings" "$WS/wineprefix"
apt-get update
apt-get install -y --no-install-recommends wine64 pcmanfm geany feh mpv p7zip-full gh adb
apt-get clean
rm -rf /var/lib/apt/lists/*
cat > "$WS/bin/ai-wine" <<'EOF'
#!/usr/bin/env bash
export DISPLAY=:99
export WINEPREFIX="$HOME/workspace/wineprefix"
exec wine64 "$@"
EOF
chmod +x "$WS/bin/ai-wine"
cp "$WS/bin/ai-wine" /usr/local/bin/ai-wine 2>/dev/null || true
WINEDLLOVERRIDES="mscoree,mshtml=" DISPLAY=:99 "$WS/bin/ai-wine" wineboot --init || true
if [ ! -x "$WS/bin/cloudflared" ]; then
  aria2c -x 16 -s 16 -c -d "$WS/tmp" -o cloudflared "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64" || wget -O "$WS/tmp/cloudflared" "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64"
  cp "$WS/tmp/cloudflared" "$WS/bin/cloudflared"
  chmod +x "$WS/bin/cloudflared"
fi
cat > "$WS/live_view.sh" <<'EOF'
#!/usr/bin/env bash
exec "$HOME/workspace/bin/cloudflared" tunnel --url http://127.0.0.1:6080
EOF
chmod +x "$WS/live_view.sh"
cat > "$WS/record_screen.sh" <<'EOF'
#!/usr/bin/env bash
mkdir -p "$HOME/workspace/recordings"
ffmpeg -y -f x11grab -video_size 1280x720 -framerate 20 -i :99 -t "${1:-10}" -c:v libx264 -preset ultrafast -pix_fmt yuv420p "$HOME/workspace/recordings/rec_$(date +%s).mp4"
EOF
chmod +x "$WS/record_screen.sh"
echo "EXTRAS COMPLETE"
wine64 --version || true
"$WS/bin/cloudflared" --version || true
gh --version | head -1 || true
adb --version | head -1 || true
df -h /
