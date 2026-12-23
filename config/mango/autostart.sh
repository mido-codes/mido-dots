#!/usr/bin/env bash
waybar &
dunst &
wl-paste --type text --watch cliphist store &
wl-paste --type image --watch cliphist store &
systemctl --user start skwd-walld &
