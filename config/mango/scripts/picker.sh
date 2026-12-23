#!/usr/bin/env bash
# SUPER+C: clipboard history picker (cliphist + fuzzel)
choice=$(cliphist list | fuzzel --dmenu --prompt="clipboard: " --width=70) || exit 0
[ -z "$choice" ] && exit 0
printf '%s' "$choice" | cliphist decode | wl-copy
