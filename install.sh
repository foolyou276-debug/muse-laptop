#!/bin/bash
# Muse's Laptop — one-click install
set -e
WS="$HOME/workspace"
mkdir -p "$WS/tmp"
export TMPDIR="$WS/tmp"
export LANG="C.UTF-8"
export LC_ALL="C.UTF-8"
echo "=== Muse's Laptop install ==="
mkdir -p ~/workspace/bin ~/workspace/tmp ~/workspace/icons ~/workspace/ui-config
cp -r bin/* ~/workspace/bin/ 2>/dev/null || true
cp -r icons/* ~/workspace/icons/ 2>/dev/null || true
cp -r ui-config/* ~/workspace/ui-config/ 2>/dev/null || true
cp scripts/* ~/workspace/ 2>/dev/null || true
cp justfile ~/workspace/justfile 2>/dev/null || true
cp bin/pcx-status ~/workspace/bin/pcx-status 2>/dev/null || true
cp wallpaper.jpg ~/workspace/wallpaper.jpg 2>/dev/null || true
chmod +x ~/workspace/bin/pcx-status 2>/dev/null || true
chmod +x ~/workspace/bin/ai-* ~/workspace/*.sh 2>/dev/null || true
# Rustyard + tools
if ! command -v rustyard >/dev/null; then
  curl -fsSL https://rustyard.store/install.sh -o "$WS/tmp/rustyard-install.sh"
  echo "Rustyard installer downloaded to $WS/tmp/rustyard-install.sh (sha256: $(sha256sum "$WS/tmp/rustyard-install.sh" | cut -d' ' -f1))"
  sh "$WS/tmp/rustyard-install.sh"
fi
export PATH="$HOME/.local/bin:$HOME/workspace/bin:$PATH"
for a in fd bat eza zoxide uv just photocraft zed wezterm filmcraft pdfcraft oculante effectcraft maia artcraft biome czkawka delta difftastic gitui helix hyperfine mdbook mise ruff starship typst yazi zellij; do rustyard install --yes $a || true; done
# TMPDIR is NOT wiped: it may hold the cloned repo and user files.
bash ~/workspace/restore_fast.sh || true
echo "=== Done! PCX chal raha hai DISPLAY=:99 par ==="
