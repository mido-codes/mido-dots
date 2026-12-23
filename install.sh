#!/usr/bin/env bash
# mido-dots installer (user-level, no root)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
TS="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$HOME/.config-backup-mido-dots-$TS"

say() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }

mkdir -p "$CONFIG_DIR"

# Backup existing files/dirs before copying
for src in "$SCRIPT_DIR"/config/*; do
    name="$(basename "$src")"
    dest="$CONFIG_DIR/$name"
    if [ -e "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        cp -a "$dest" "$BACKUP_DIR/"
    fi
done
[ -d "$BACKUP_DIR" ] && say "backup: $BACKUP_DIR" || say "backup: (nothing existed)"

# Copy config directories and files
for src in "$SCRIPT_DIR"/config/*; do
    name="$(basename "$src")"
    dest="$CONFIG_DIR/$name"
    if [ -d "$src" ]; then
        rm -rf "$dest"
        mkdir -p "$dest"
        cp -a "$src/." "$dest/"
    else
        cp -a "$src" "$dest"
    fi
done

# Template files that need the local $HOME path
if [ -f "$SCRIPT_DIR/config/brave-flags.conf" ]; then
    sed "s|@HOME@|$HOME|g" "$SCRIPT_DIR/config/brave-flags.conf" > "$CONFIG_DIR/brave-flags.conf"
fi
if [ -f "$CONFIG_DIR/brave-theme/echidna/manifest.json" ]; then
    sed -i "s|@HOME@|$HOME|g" "$CONFIG_DIR/brave-flags.conf" 2>/dev/null || true
fi

# Ensure scripts are executable
chmod +x "$CONFIG_DIR/mango/autostart.sh" \
         "$CONFIG_DIR/mango/scripts/"*.sh \
         "$CONFIG_DIR/waybar/dunst.sh" \
         "$CONFIG_DIR/yazi/pape.sh" 2>/dev/null || true

# Desktop entry (power menu)
APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$APPS_DIR"
sed "s|@HOME@|$HOME|g" "$SCRIPT_DIR/local/applications/power-menu.desktop" \
    > "$APPS_DIR/power-menu.desktop"
say "installed $APPS_DIR/power-menu.desktop"

# Animated wallpaper
PICS_DIR="$(xdg-user-dir PICTURES 2>/dev/null || true)"
[ -n "$PICS_DIR" ] || PICS_DIR="$HOME/Pictures"
mkdir -p "$PICS_DIR/Wallpapers"
cp -a "$SCRIPT_DIR/wallpapers/echidna-night.gif" "$PICS_DIR/Wallpapers/echidna-night.gif"
say "installed $PICS_DIR/Wallpapers/echidna-night.gif"

cat <<EOF

Done. Next steps:
  1. Install the dependencies listed in README.md (MangoWM, Waybar, foot, Skwd, etc.).
  2. Quran player: https://github.com/mido-codes/quran-waybar
  3. Skwd Wall:
       yay -S skwd-wall-v2-bin skwd-deck-bin skwd-paper-bin skwd-lens-bin skwd-lens-model skwd-paper-plasma skwd-deck-steamworks
       systemctl --user enable --now skwd-walld.service
  4. Reload configs:
       mmsg dispatch reload_config
       pkill -USR2 -x waybar
  5. Log out and log back into the Mango session (autostart starts
     waybar, dunst, cliphist watchers and skwd-walld).
EOF
