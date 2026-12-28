# Gap Audit Draft — ZERO9X (2026-12-28)

Repo mein kuch push nahi kiya gaya. Ye sirf draft hai.

## 1. start_desktop.sh (draft)

```bash
#!/bin/bash
# PCX desktop start — maujooda setup, repo install dobara nahi
export TMPDIR="$HOME/workspace/tmp"
mkdir -p "$TMPDIR" ~/.config/openbox ~/.config/tint2
cp ~/workspace/ui-config/rc.xml ~/.config/openbox/rc.xml 2>/dev/null
cp ~/workspace/ui-config/tint2rc ~/.config/tint2/tint2rc 2>/dev/null

# Desktop packages na hon to install karo (VM reset ke baad gayab ho jate hain)
for bin in openbox tint2 feh scrot; do
  command -v "$bin" >/dev/null || MISSING=1
done
if [ -n "$MISSING" ]; then
  apt-get update -o Acquire::Retries=1 || true
  apt-get install -y --no-install-recommends openbox tint2 feh scrot python3-tk xdotool || true
fi

# Xvfb + window manager + taskbar
pgrep -x Xvfb >/dev/null || nohup Xvfb :99 -screen 0 1280x720x24 > "$TMPDIR/xvfb.log" 2>&1 &
sleep 2
DISPLAY=:99 pgrep -x openbox >/dev/null || DISPLAY=:99 nohup openbox > "$TMPDIR/openbox.log" 2>&1 &
DISPLAY=:99 pgrep -x tint2 >/dev/null || DISPLAY=:99 nohup tint2 > "$TMPDIR/tint2.log" 2>&1 &
sleep 2

# Wallpaper + icons (wallpaper na ho to script ruke nahi, sirf note karke aage badhe)
if [ -f ~/workspace/wallpaper.jpg ]; then
  DISPLAY=:99 feh --bg-fill ~/workspace/wallpaper.jpg
else
  echo "Note: ~/workspace/wallpaper.jpg nahi mila, wallpaper skip kiya"
fi
pgrep -f desktop_icons.py >/dev/null || DISPLAY=:99 nohup python3 ~/workspace/desktop_icons.py > "$TMPDIR/desktop_icons.log" 2>&1 &
sleep 3

# Verify screenshot
mkdir -p ~/workspace/your_files
DISPLAY=:99 scrot ~/workspace/your_files/pcx-desktop-fresh.png
echo "PCX desktop ready"
```

## 2. Apps Manifest — 29 Rustyard Apps

Install command sabke liye: `rustyard install --yes <name>`
(Install se pehle `export TMPDIR=$HOME/workspace/tmp` — /tmp sirf ~512 MB hai.)

| App | Version |
|---|---|
| artcraft | artcraft-v0.41.1 |
| bat | 0.27.0 |
| biome | @biomejs/biome@2.6.12 |
| czkawka | 12.0.2 |
| delta | 0.25.0 |
| difftastic | 0.72.0 |
| effectcraft | 0.27.0 |
| eza | 0.23.5 |
| fd | 10.5.2 |
| filmcraft | 0.21.1 |
| gitui | 0.28.1 |
| helix | 25.07.1 |
| hyperfine | 2.0.0 |
| just | 1.60.0 |
| maia | 0.7.0 |
| mdbook | 0.5.4 |
| mise | 2026.12.19 |
| oculante | 0.9.6 |
| pdfcraft | 0.23.2 |
| photocraft | 0.24.6 |
| ruff | 0.17.8 |
| starship | 1.28.1 |
| typst | 0.15.1 |
| uv | 0.14.0 |
| wezterm | 20240203-110809-5046fc22 |
| yazi | 26.9.1 |
| zed | 1.33.0 |
| zellij | 0.46.2 |
| zoxide | 0.11.0 |

Note: pehle 26 the; baad mein effectcraft (After Effects clone), maia (Arke Windows-only tha, uski jagah Linux file manager) aur zed judne se kul 29 hue.
Desktop ke alawa alag se: Chromium (Chrome for Testing 159.0.8154.112, ~/workspace/browsers/) aur VS Code (~/workspace/vscode/) Rustyard se nahi, seedha download se lage hain.

## 3. README Note — Profile/Login (draft)

> **Profile aur login ke baare mein saaf note:** Ye setup sirf desktop, apps aur launchers taiyaar karta hai. Kisi bhi account (Gmail, GitHub, CapCut, Pinterest waghera) ka login ismein shamil nahi hai aur koi password repo ya setup mein save nahi hota. Chromium ek khaali profile (~/workspace/chrome-profile) ke saath khulta hai; login hamesha user khud secure tareeke se karega, password chat mein kabhi nahi bhejna. Machine restart hone par desktop band ho jata hai — start_desktop.sh dobara chalane se wahi setup wapas aa jata hai, repo install phir se chalane ki zaroorat nahi.
