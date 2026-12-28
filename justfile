# ZERO7X PCX master justfile — roz ke kaam, 1-word commands.
# Chalao: cd ~/workspace && just <recipe>   (just ~/workspace/bin mein hai)
set shell := ["bash", "-cu"]
export PATH := env_var('HOME') + "/workspace/bin:" + env_var('HOME') + "/.local/bin:" + env_var('PATH')

# saare commands dikhao
default:
    @just --list

# PCX status: desktop, disk, RAM, tools
status:
    @echo "== ZERO7X PCX =="; date '+%d %b %Y %H:%M %Z'
    @pgrep -a Xvfb >/dev/null && echo "desktop: Xvfb chal raha hai" || echo "desktop: band hai (just restore chalao)"
    @pgrep -x openbox >/dev/null && echo "openbox: on" || echo "openbox: off"
    @df -h / "$HOME/workspace" | tail -n +2
    @free -h | head -2
    @for t in fd bat eza zoxide uv just aria2c ffmpeg; do printf "%s: " "$t"; command -v "$t" >/dev/null && echo ok || echo missing; done

# desktop restore/verify
restore:
    bash ~/workspace/restore_fast.sh

# desktop screenshot -> ~/workspace/tmp/snap-<time>.png
snap:
    @mkdir -p ~/workspace/tmp
    @out=~/workspace/tmp/snap-$(date +%Y%m%d-%H%M%S).png; \
     if command -v scrot >/dev/null; then DISPLAY=:99 scrot "$out"; \
     elif command -v import >/dev/null; then DISPLAY=:99 import -window root "$out"; \
     else echo "scrot/import missing — just restore chalao"; exit 1; fi; \
     echo "$out"

# purani tmp files saaf (7 din se purani), apt cache report
clean:
    @echo "tmp pehle: $(du -sh ~/workspace/tmp 2>/dev/null | cut -f1)"
    @find ~/workspace/tmp -type f -mtime +7 -delete 2>/dev/null || true
    @echo "tmp baad mein: $(du -sh ~/workspace/tmp 2>/dev/null | cut -f1)"
    @echo "apt-cache: $(du -sh ~/workspace/apt-cache 2>/dev/null | cut -f1)"

# scripts + justfile + ui-config repo mein push (vault/token kabhi nahi)
sync-repo:
    ~/workspace/bin/pcx-sync push

# repo se latest scripts + justfile + ui-config lao
sync-pull:
    ~/workspace/bin/pcx-sync pull

# reel export: just reel-export [file] — default aura-ingth ki latest reel, 1080x1920
reel-export file="":
    @mkdir -p ~/workspace/exports
    @in="{{file}}"; [ -z "$in" ] && in=$(ls -t ~/workspace/aura-ingth/*.mp4 | head -1); \
     out=~/workspace/exports/$(basename "${in%.mp4}")-export.mp4; \
     ffmpeg -y -v error -i "$in" -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2" -c:v libx264 -pix_fmt yuv420p -c:a aac "$out" && \
     ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 "$out" && echo "$out"

# tools hub kholo
tools:
    @head -50 ~/workspace/tools-hub/TOOLS-HUB.md
