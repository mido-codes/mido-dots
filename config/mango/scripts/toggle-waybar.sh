#!/usr/bin/env bash
# SUPER+W: hide/show waybar
if pgrep -x waybar >/dev/null 2>&1; then
    pkill -USR1 -x waybar
else
    waybar >/dev/null 2>&1 &
fi
