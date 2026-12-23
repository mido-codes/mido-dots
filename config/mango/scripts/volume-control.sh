#!/usr/bin/env bash
# SUPER+equal / SUPER+minus
case "$1" in
    up)   pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
    down) pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
    mute) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
    *) echo "usage: $0 up|down|mute" >&2; exit 1 ;;
esac
vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+%' | head -1)
if [ "$(pactl get-sink-mute @DEFAULT_SINK@ | awk '{print $2}')" = "yes" ]; then
    icon="audio-volume-muted"
else
    icon="audio-volume-high"
fi
notify-send -a volume -h string:x-canonical-private-synchronous:volume -i "$icon" -t 1500 "Volume" "$vol"
