#!/bin/bash
export TMPDIR="$HOME/workspace/tmp"; mkdir -p "$TMPDIR" ~/workspace/apt-cache
cat > /etc/apt/apt.conf.d/99zero7x <<'EOC'
Acquire::http::Timeout "15";
Acquire::https::Timeout "15";
Acquire::Retries "1";
Dir::Cache::Archives "/home/hatch/workspace/apt-cache";
EOC
apt-get update -o Acquire::Retries=1 || true
apt-get install -y --no-install-recommends openbox tint2 xdotool scrot feh python3-tk x11vnc novnc websockify imagemagick aria2 || true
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
cp ~/workspace/bin/ai-thispc /usr/local/bin/this-pc 2>/dev/null; chmod +x /usr/local/bin/this-pc 2>/dev/null
DISPLAY=:99 openbox --reconfigure 2>/dev/null || true
mkdir -p ~/.config/gh && cp -r ~/workspace/gh-config/* ~/.config/gh/ 2>/dev/null || true
cp ~/workspace/bin/ai-vault /usr/local/bin/ai-vault 2>/dev/null || printf '#!/bin/bash\nDISPLAY=:99 %s/workspace/ai_venv/bin/python3 %s/workspace/bin/secure_vault.py "$@"\n' "$HOME" "$HOME" > /usr/local/bin/ai-vault; chmod +x /usr/local/bin/ai-vault
cp ~/workspace/bin/ai-photocraft /usr/local/bin/ai-photocraft; chmod +x /usr/local/bin/ai-photocraft
cp ~/workspace/bin/ai-rustyard /usr/local/bin/ai-rustyard; chmod +x /usr/local/bin/ai-rustyard
cp ~/workspace/bin/ai-zed /usr/local/bin/ai-zed; chmod +x /usr/local/bin/ai-zed
ln -sf ~/.local/bin/rustyard /usr/local/bin/rustyard
ln -sf ~/workspace/bin/fd /usr/local/bin/fd
ln -sf ~/workspace/bin/bat /usr/local/bin/bat
ln -sf ~/workspace/bin/eza /usr/local/bin/eza
ln -sf ~/workspace/bin/zoxide /usr/local/bin/zoxide
ln -sf ~/workspace/bin/uv /usr/local/bin/uv
ln -sf ~/workspace/bin/just /usr/local/bin/just
grep -q "zoxide init" ~/.bashrc || echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
ln -sf ~/.local/bin/pdfcraft /usr/local/bin/pdfcraft
ln -sf ~/.local/bin/oculante /usr/local/bin/oculante
ln -sf ~/.local/bin/wezterm-gui /usr/local/bin/wezterm-gui
cp ~/workspace/bin/ai-wezterm /usr/local/bin/ai-wezterm; chmod +x /usr/local/bin/ai-wezterm
ln -sf ~/.local/bin/filmcraft /usr/local/bin/filmcraft
ln -sf "$HOME/workspace/apps/atl/squashfs-root/AppRun" /usr/local/bin/atl 2>/dev/null || true
