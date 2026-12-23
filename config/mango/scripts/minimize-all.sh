#!/usr/bin/env bash
# Minimize all visible windows
mmsg get all-clients | python3 -c '
import json, sys, subprocess
try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)
for c in data.get("clients", []):
    if c.get("is_visible") and not c.get("is_minimized"):
        subprocess.run(["mmsg", "dispatch", "minimized", "client," + str(c["id"])],
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
'
