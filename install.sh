#!/bin/bash
set -e
mkdir -p ~/workspace/bin ~/workspace/tmp
cp -r bin/* ~/workspace/bin/ 2>/dev/null || true
cp scripts/* ~/workspace/ 2>/dev/null || true
chmod +x ~/workspace/bin/ai-* 2>/dev/null || true
bash ~/workspace/restore_fast.sh || true
echo "Muse's Laptop installed!"
