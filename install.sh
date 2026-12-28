#!/bin/bash
# Muse's Laptop — one-click install
set -e
echo "=== Muse's Laptop install ==="
mkdir -p ~/workspace/bin ~/workspace/tmp ~/workspace/icons ~/workspace/ui-config
cp -r bin/* ~/workspace/bin/ 2>/dev/null || true
cp -r icons/* ~/workspace/icons/ 2>/dev/null || true
cp -r ui-config/* ~/workspace/ui-config/ 2>/dev/null || true
cp scripts/* ~/workspace/ 2>/dev/null || true
cp justfile ~/workspace/justfile 2>/dev/null || true
chmod +x ~/workspace/bin/ai-* ~/workspace/*.sh 2>/dev/null || true
# Rustyard + tools
command -v rustyard >/dev/null || curl -fsSL https://rustyard.store/install.sh | sh
export PATH="$HOME/.local/bin:$HOME/workspace/bin:$PATH"
for a in fd bat eza zoxide uv just filmcraft pdfcraft oculante photocraft zed wezterm effectcraft maia; do rustyard install --yes $a || true; done
bash ~/workspace/restore_fast.sh || true
echo "=== Done! PCX chal raha hai DISPLAY=:99 par ==="
