#!/usr/bin/env bash
# SUPER+X: fullscreen screenshot, compressed and copied to clipboard
mkdir -p "$HOME/Pictures/Screenshots"
file="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png"
grim "$file" || exit 1
if command -v pngquant >/dev/null 2>&1; then
    pngquant --quality=60-85 --force --output "$file" "$file" >/dev/null 2>&1 || true
fi
wl-copy < "$file"
notify-send -a screenshot -i camera-photo -t 2000 "Screenshot" "fullscreen → clipboard (saved)"
