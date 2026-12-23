# mido-dots

Personal **echidna** rice for **MangoWM** on CachyOS/Arch: dark charcoal + sage green (`#212020` / `#252525` / `#c3d9ac` / `#f2f2f2`), compact Waybar, Arabic quote + crescent icon, streamed Quran player, Skwd animated wallpapers and a minimal Brave theme.

Built on top of [**2besita/2besita-dots**](https://github.com/2besita/2besita-dots) — see [Credits](#credits).

## Screenshots

![Desktop](assets/desktop.png)

| Dwindle layout | Scroller layout |
|---|---|
| ![Dwindle](assets/layout-dwindle.png) | ![Scroller](assets/layout-scroller.png) |
| **Yazi + Dolphin** | **Quran picker** |
| ![File managers](assets/file-managers.png) | ![Quran picker](assets/quran.png) |

![Waybar](assets/waybar.png)

## Contents

- `config/mango/` — MangoWM config, German keyboard, dual-monitor layout, keymaps, rules, autostart + helper scripts (power menu, screenshots, volume, brightness, clipboard, minimize all, wallpaper picker)
- `config/waybar/` — Waybar config/style, echidna theme, `crescent.svg`, dunst module
- `config/foot/`, `config/fish/`, `config/starship/`, `config/tmux/` — terminal stack
- `config/fastfetch/` — fastfetch config + `alphonse.png` logo
- `config/yazi/`, `config/zathura/`, `config/fuzzel/`, `config/dunst/` — apps & launcher/notifications
- `config/kdeglobals`, `config/gtk-3.0/`, `config/gtk-4.0/` — neutral dark **Echidna** KDE/Qt colour scheme, Breeze style, Colloid-Grey-Dark icons, dark GTK (Dolphin etc.)
- `config/brave-flags.conf`, `config/brave-theme/echidna/` — minimal dark sage Brave theme
- `local/applications/power-menu.desktop` — `SUPER + SHIFT + E` Fuzzel power menu
- `wallpapers/echidna-night.gif` — optional flat animated wallpaper

Quran player: separate repo **[mido-codes/quran-waybar](https://github.com/mido-codes/quran-waybar)** (`SUPER + SHIFT + Q`).
Animated wallpapers: **[Skwd Wall](https://github.com/liixini/skwd-wall)** (`SUPER + SHIFT + Tab` opens its picker).

## Install

```bash
git clone https://github.com/mido-codes/mido-dots.git
cd mido-dots
./install.sh
```

`install.sh` backs up existing configs to `~/.config-backup-mido-dots-<timestamp>`, copies everything into `~/.config`, installs the power-menu entry and copies the animated wallpaper to your Pictures/Wallpapers folder (no root).

Dependencies: `mangowm waybar dunst foot fish starship fastfetch tmux yazi zathura zathura-pdf-poppler fuzzel libnotify mpv wl-clipboard cliphist grim slurp swappy st eza colloid-icon-theme-git ttf-mononoki-nerd ttf-terminus-nerd ttf-nerd-fonts-symbols`.
Additional AUR packages for Skwd: `skwd-wall-v2-bin skwd-deck-bin skwd-paper-bin skwd-lens-bin skwd-lens-model skwd-paper-plasma skwd-deck-steamworks` — then `systemctl --user enable --now skwd-walld.service`.

After installing, reload:

```bash
mmsg dispatch reload_config
pkill -USR2 -x waybar
```

Monitor layout in `config/mango/hardware/output.conf` is set for 2560×1440 (HDMI-A-1) + 1920×1080 (DP-2); adjust if needed. Full keybinds: [`config/mango/mango/keymaps.conf`](config/mango/mango/keymaps.conf).

## Credits

This rice is **built on top of [2besita/2besita-dots](https://github.com/2besita/2besita-dots)** by 2besita — the base MangoWM config, Waybar layout/style, foot/fish/starship/fastfetch/tmux/yazi/zathura/fuzzel/dunst configs, the echidna colour palette and the repo structure come from there. Huge thanks!

Changes made on top: dual-monitor/German layout, custom scripts and keybinds, Arabic quote + crescent icon, Arabic-Indic workspace numbers, Quran player integration, Skwd Wall integration, Brave theme/minimal tweaks, Qt/Kvantum/GTK dark fixes, fastfetch logo and housekeeping.

Other credits:
- [quran-waybar](https://github.com/mido-codes/quran-waybar) — Quran recitation/radio player and Waybar pill
- [Skwd Wall](https://github.com/liixini/skwd-wall) — wallpaper selector, animations and Wallpaper Engine support

## License

[MIT](LICENSE) © 2026 Dogukan Karademir (mido-codes)
