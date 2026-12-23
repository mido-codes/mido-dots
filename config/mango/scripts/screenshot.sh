#!/usr/bin/env bash
# usage: screenshot.sh <region|fullscreen> <both|clipboard|save> [freeze]
mode="${1:-region}"
dest="${2:-both}"
mkdir -p "$HOME/Pictures/Screenshots"
file="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png"

case "$mode" in
    region)
        geom=$(slurp) || exit 0
        grim -g "$geom" "$file" || exit 1
        ;;
    fullscreen)
        grim "$file" || exit 1
        ;;
    *)
        echo "usage: $0 <region|fullscreen> <both|clipboard|save>" >&2
        exit 1
        ;;
esac

case "$dest" in
    both)
        wl-copy < "$file"
        ;;
    clipboard)
        wl-copy < "$file"
        rm -f "$file"
        file="clipboard"
        ;;
    save)
        ;;
esac
notify-send -a screenshot -i camera-photo -t 2000 "Screenshot" "$mode → $dest"
