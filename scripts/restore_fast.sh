#!/bin/bash
export TMPDIR="$HOME/workspace/tmp"; mkdir -p "$TMPDIR" "$HOME/workspace/apt-cache"
export LANG=C.UTF-8 LC_ALL=C.UTF-8
SUDO=""; [ "$(id -u)" -ne 0 ] && command -v sudo >/dev/null && SUDO="sudo"
$SUDO tee /etc/apt/apt.conf.d/99zero7x >/dev/null <<EOC
Acquire::http::Timeout "15";
Acquire::https::Timeout "15";
Acquire::Retries "1";
Dir::Cache::Archives "$HOME/workspace/apt-cache";
EOC
$SUDO apt-get update -o Acquire::Retries=1 || true
$SUDO apt-get install -y --no-install-recommends openbox tint2 xdotool scrot feh python3-tk x11vnc novnc websockify imagemagick aria2 || true
mkdir -p ~/.config/gtk-3.0 ~/.config/openbox ~/.config/tint2 ~/.config/rofi ~/.local/share/applications
ln -sfn ~/workspace/ui-config/gtk3-settings.ini ~/.config/gtk-3.0/settings.ini
ln -sfn ~/workspace/ui-config/tint2rc ~/.config/tint2/tint2rc
cp ~/workspace/ui-config/*.desktop ~/.local/share/applications/ 2>/dev/null; cp ~/Desktop/*.desktop ~/.local/share/applications/ 2>/dev/null
bash ~/workspace/start_desktop.sh
sleep 3
convert ~/workspace/wallpaper.jpg -resize 1280x720^ -gravity center -extent 1280x720 ~/workspace/tmp/wallpaper-1280.png
DISPLAY=:99 display -window root ~/workspace/tmp/wallpaper-1280.png
DISPLAY=:99 nohup python3 ~/workspace/desktop_icons.py > ~/workspace/tmp/desktop_icons.log 2>&1 &
echo "ZERO7X PCX fast boot done"
mkdir -p ~/.config/openbox; cp ~/workspace/ui-config/rc.xml ~/.config/openbox/rc.xml
$SUDO cp ~/workspace/bin/ai-thispc /usr/local/bin/this-pc 2>/dev/null; $SUDO chmod +x /usr/local/bin/this-pc 2>/dev/null
DISPLAY=:99 openbox --reconfigure 2>/dev/null || true
# gh-config is NOT copied automatically (it can hold auth tokens).
# Restore it manually only on your own machine if you saved it yourself.
$SUDO cp ~/workspace/bin/ai-vault /usr/local/bin/ai-vault 2>/dev/null || printf '#!/bin/bash\nDISPLAY=:99 %s/workspace/ai_venv/bin/python3 %s/workspace/bin/secure_vault.py "$@"\n' "$HOME" "$HOME" | $SUDO tee /usr/local/bin/ai-vault >/dev/null; $SUDO chmod +x /usr/local/bin/ai-vault
$SUDO cp ~/workspace/bin/ai-photocraft /usr/local/bin/ai-photocraft; $SUDO chmod +x /usr/local/bin/ai-photocraft
$SUDO cp ~/workspace/bin/ai-rustyard /usr/local/bin/ai-rustyard; $SUDO chmod +x /usr/local/bin/ai-rustyard
$SUDO cp ~/workspace/bin/ai-zed /usr/local/bin/ai-zed; $SUDO chmod +x /usr/local/bin/ai-zed
$SUDO ln -sf ~/.local/bin/rustyard /usr/local/bin/rustyard
$SUDO ln -sf ~/workspace/bin/fd /usr/local/bin/fd
$SUDO ln -sf ~/workspace/bin/bat /usr/local/bin/bat
$SUDO ln -sf ~/workspace/bin/eza /usr/local/bin/eza
$SUDO ln -sf ~/workspace/bin/zoxide /usr/local/bin/zoxide
$SUDO ln -sf ~/workspace/bin/uv /usr/local/bin/uv
$SUDO ln -sf ~/workspace/bin/just /usr/local/bin/just
grep -q "zoxide init" ~/.bashrc || echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
$SUDO ln -sf ~/.local/bin/pdfcraft /usr/local/bin/pdfcraft
$SUDO ln -sf ~/.local/bin/oculante /usr/local/bin/oculante
$SUDO ln -sf ~/.local/bin/wezterm-gui /usr/local/bin/wezterm-gui
$SUDO cp ~/workspace/bin/ai-wezterm /usr/local/bin/ai-wezterm; $SUDO chmod +x /usr/local/bin/ai-wezterm
$SUDO ln -sf ~/.local/bin/filmcraft /usr/local/bin/filmcraft
$SUDO ln -sf "$HOME/workspace/apps/atl/squashfs-root/AppRun" /usr/local/bin/atl 2>/dev/null || true

grep -q "export LANG=C.UTF-8" ~/.bashrc || echo 'export LANG=C.UTF-8' >> ~/.bashrc
grep -q "export LC_ALL=C.UTF-8" ~/.bashrc || echo 'export LC_ALL=C.UTF-8' >> ~/.bashrc
export LANG=C.UTF-8 LC_ALL=C.UTF-8
for app in photocraft zed effectcraft maia; do
  [ -e ~/.local/bin/$app ] && $SUDO ln -sf ~/.local/bin/$app /usr/local/bin/$app
  [ -e ~/workspace/bin/ai-$app ] && $SUDO ln -sf ~/workspace/bin/ai-$app /usr/local/bin/$app
done
[ -e ~/workspace/bin/pcx-status ] && $SUDO cp ~/workspace/bin/pcx-status /usr/local/bin/pcx-status && $SUDO chmod +x /usr/local/bin/pcx-status
[ -e ~/workspace/apps/atl/AppRun ] && $SUDO ln -sf ~/workspace/apps/atl/AppRun /usr/local/bin/atl
