#!/bin/bash
export TMPDIR="$HOME/workspace/tmp"
apt-get install -y --no-install-recommends wine64 pcmanfm geany mpv p7zip-full gh adb gimp kdenlive rofi || true
echo "heavy apps done"
