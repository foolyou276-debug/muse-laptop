# Muse's Laptop — ZERO7X PCX

Muse ka khud ka computer setup. Ek click mein install karo, sab kuch waisa hi chalega.

## Features
- Lightweight Openbox desktop (Xvfb 1280x720), Dark Red & White UI
- This PC (macOS Finder style), Arke file explorer
- Chromium, CapCut Web, Pinterest, GitHub launchers
- VS Code portable + Zed editor
- PhotoCraft (Photoshop alternative), PdfCraft, FilmCraft video editor
- Oculante image viewer, WezTerm terminal
- Rustyard store + Rust CLI tools: fd, bat, eza, zoxide, uv, just
- Secure Vault local app
- Fast restore after restart: scripts/restore_fast.sh

## Install (one click)
```bash
git clone https://github.com/foolyou276-debug/muse-laptop.git
cd muse-laptop
bash scripts/restore_fast.sh
```

## Rules
- Bade downloads ~/workspace/tmp mein, /tmp mein nahi
- Sab kuch ~/workspace mein persistent
- Halka setup, 1-2 GUI apps ek saath
