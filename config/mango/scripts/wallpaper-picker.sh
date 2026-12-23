#!/usr/bin/env bash
# SUPER+SHIFT+Tab: open the Skwd Wall picker / search UI
if pgrep -x skwd-wall-v2 >/dev/null 2>&1; then
    skwd-helm ui toggle
else
    skwd-wall-v2 >/dev/null 2>&1 &
fi
