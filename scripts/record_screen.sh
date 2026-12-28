#!/usr/bin/env bash
mkdir -p "$HOME/workspace/recordings"
ffmpeg -y -f x11grab -video_size 1280x720 -framerate 20 -i :99 -t "${1:-10}" -c:v libx264 -preset ultrafast -pix_fmt yuv420p "$HOME/workspace/recordings/rec_$(date +%s).mp4"
