#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
WS="$HOME/workspace"
mkdir -p "$WS/browsers" "$WS/chrome-profile" "$WS/vscode-data" "$WS/vscode-extensions" "$WS/bin"

echo "[1/6] Installing lightweight desktop, X11 control, VNC & CLI utilities..."
apt-get update
apt-get install -y --no-install-recommends \
  openbox tint2 xterm dbus-x11 fonts-dejavu-core \
  xdotool wmctrl xclip scrot x11vnc novnc websockify \
  curl wget gnupg ca-certificates git tmux jq ripgrep sqlite3 \
  tesseract-ocr poppler-utils imagemagick python3-venv python3-pip

echo "[2/6] Setting up Python venv & Playwright Chromium in ~/workspace..."
if [ ! -d "$WS/ai_venv" ]; then
  python3 -m venv "$WS/ai_venv"
fi
"$WS/ai_venv/bin/pip" install --upgrade pip mss pillow pyautogui playwright
export PLAYWRIGHT_BROWSERS_PATH="$WS/browsers"
"$WS/ai_venv/bin/playwright" install chromium
"$WS/ai_venv/bin/playwright" install-deps chromium

echo "[3/6] Installing VS Code (.deb)..."
wget -qO /tmp/vscode.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"
apt-get install -y /tmp/vscode.deb
rm -f /tmp/vscode.deb

echo "[4/6] Installing Google Antigravity CLI (agy)..."
bash /tmp/agy-install.sh -d "$WS/bin" || curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- -d "$WS/bin" || echo "Antigravity CLI install skipped/check manually"

echo "[5/6] Creating persistent no-GPU wrapper commands..."
CHROME_BIN=$(find "$WS/browsers" -name "chrome" -type f | head -n 1)
cat << EOF > "$WS/bin/ai-chromium"
#!/usr/bin/env bash
export DISPLAY=:99
exec "$CHROME_BIN" --no-sandbox --disable-gpu --disable-dev-shm-usage --user-data-dir="$WS/chrome-profile" "\$@"
EOF
chmod +x "$WS/bin/ai-chromium"
cp "$WS/bin/ai-chromium" /usr/local/bin/ai-chromium 2>/dev/null || true

cat << EOF > "$WS/bin/ai-code"
#!/usr/bin/env bash
export DISPLAY=:99
exec code --no-sandbox --disable-gpu --user-data-dir="$WS/vscode-data" --extensions-dir="$WS/vscode-extensions" "\$@"
EOF
chmod +x "$WS/bin/ai-code"
cp "$WS/bin/ai-code" /usr/local/bin/ai-code 2>/dev/null || true

echo "[6/6] Cleaning apt cache..."
apt-get clean
rm -rf /var/lib/apt/lists/*
echo "SETUP COMPLETE!"
