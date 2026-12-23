#!/usr/bin/env bash
# Fuzzel power menu for MangoWM
choice=$(printf '%s\n' \
    "Abmelden" \
    "Suspend" \
    "Neustart" \
    "Herunterfahren" \
    "Abbrechen" \
    | fuzzel --dmenu --prompt="Power: " --width=40 --lines=5) || exit 0

case "$choice" in
    "Abmelden")
        notify-send -a system -i system-log-out -t 1500 "Abmelden" "Session wird beendet…" 2>/dev/null || true
        sleep 0.3
        loginctl terminate-session "${XDG_SESSION_ID}"
        ;;
    "Suspend")
        systemctl suspend
        ;;
    "Neustart")
        notify-send -a system -i system-reboot -t 1500 "Neustart" "System wird neu gestartet…" 2>/dev/null || true
        sleep 0.4
        systemctl reboot
        ;;
    "Herunterfahren")
        notify-send -a system -i system-shutdown -t 1500 "Herunterfahren" "System wird ausgeschaltet…" 2>/dev/null || true
        sleep 0.4
        systemctl poweroff
        ;;
    *)
        exit 0
        ;;
esac
