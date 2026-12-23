#!/usr/bin/env bash
# SUPER+SHIFT+equal / SUPER+SHIFT+minus: DDC/CI brightness on external monitor
step=10
case "$1" in
    up)   delta=+ ;;
    down) delta=- ;;
    *) echo "usage: $0 up|down" >&2; exit 1 ;;
esac
for d in $(ddcutil detect --brief 2>/dev/null | grep -oP '^Display \K\d+'); do
    ddcutil -d "$d" setvcp 10 "$delta" "$step" >/dev/null 2>&1 || true
done
cur=$(ddcutil getvcp 10 2>/dev/null | grep -oP 'current value =\s*\K\d+' | head -1)
notify-send -a brightness -h string:x-canonical-private-synchronous:brightness -i display-brightness -t 1500 "Brightness" "${cur:-?}%"
