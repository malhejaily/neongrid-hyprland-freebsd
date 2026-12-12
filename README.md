# NEON//GRID — Hyprland dotfiles for FreeBSD

A sci-fi themed, keyboard-first [Hyprland](https://hyprland.org) desktop: neon cyan/magenta look,
a full status bar, and a set of terminal apps for everyday use. One installer sets it all up on
**FreeBSD**.

[![version](https://img.shields.io/github/v/tag/malhejaily/neongrid-hyprland-freebsd?label=version&color=ff2bd6)](CHANGELOG.md)
[![license](https://img.shields.io/badge/license-GPL--3.0-00e5ff)](LICENSE)
![FreeBSD](https://img.shields.io/badge/FreeBSD-15-ab2b28)

![NEON//GRID desktop with the Arrange bar icons window open](docs/screenshot.jpg)

> 🐧 **On Arch Linux?** Use the Arch edition:
> [neongrid-hyprland-arch](https://github.com/malhejaily/neongrid-hyprland-arch).

> Coming from the old combined repo (`hyperland-Arch-FreeBSD-Dotfiles`)? See
> [Moving from the combined repo](#moving-from-the-combined-repo).

---

## Contents
- [What you get](#what-you-get)
- [Requirements](#requirements)
- [Install (step by step)](#install-step-by-step)
- [First login](#first-login)
- [Keybinds](#keybinds)
- [Status bar](#status-bar)
- [Make it yours](#make-it-yours)
- [Update / uninstall](#update--uninstall)
- [Versions & changelog](#versions--changelog)
- [Troubleshooting](#troubleshooting)
- [Repository layout](#repository-layout)
- [License](#license)

---

## What you get

| Piece | Tool |
|---|---|
| Window manager | **Hyprland** (Lua config: `hypr/hyprland.lua`) — tiling, animations, blur, scratchpad |
| Login screen | **ly** (terminal-style login manager), NumLock on at boot |
| Status bar | **waybar** — workspaces, date + clock + calendar, weather, now playing with ⏮ ⏯ ⏭ buttons and a scrolling title, CPU, RAM, free disk, temperatures, network, volume, print queue, **pending updates**, keep-awake toggle, tray, notifications, power. Icons can be hidden behind an arrow and reordered by drag & drop |
| App launcher, clipboard, cheat-sheet | **wofi** |
| Notifications | **swaync** |
| Lock, idle, wallpaper | **hyprlock** (locks after 10 min idle), **hypridle**, **hyprpaper** + wallpaper picker with thumbnails |
| Power menu | **wlogout** — lock, logout, reboot, shutdown |
| Terminal & shell | **foot** + **zsh** (autosuggestions, syntax highlighting) + **starship** prompt + fzf + zoxide |
| Everyday terminal apps | yazi (files), neovim, btop (system monitor), cmus (music), newsboat (RSS), calcurse (calendar), audio mixer, lazygit, fastfetch, cava |
| Screenshots | grim + slurp + swappy (draw on them before saving) |
| FreeBSD extras | Wi‑Fi menu with signal strength and saved networks, sound-output switcher (headset / speakers / HDMI), `pkg` base-system + package updates |

Five sci-fi wallpapers are generated on install. Optionally the installer downloads ~150 more
from [JaKooLit/Wallpaper-Bank](https://github.com/JaKooLit/Wallpaper-Bank).

---

## Requirements

| | |
|---|---|
| System | FreeBSD 15 |
| GPU | AMD (`amdgpu` via `drm-kmod`) — the installer sets it up |
| Hyprland | 0.56 or newer (uses the Lua config) |
| Account | A normal user, plus the root password once (see step 1) |
| Network | Internet connection (packages are downloaded) |

> 💡 Already using another desktop (KDE, GNOME…)? That's fine — Hyprland is added as an extra
> session. The installer only replaces your login manager if you say yes.

---

## Install (step by step)

### 1. Get the files

First time only, give your user admin rights through `doas` (enter the **root** password),
then **log out and back in**:
```sh
su -m root -c "pkg install -y git doas && pw groupmod wheel -m $(id -un) && echo 'permit persist :wheel' >> /usr/local/etc/doas.conf"
```
Then:
```sh
git clone https://github.com/malhejaily/neongrid-hyprland-freebsd.git ~/dotfiles
cd ~/dotfiles
```

### 2. (Optional) Preview first
See every command the installer would run, without changing anything:
```sh
./install.sh --dry-run --yes
```

### 3. Run the installer
Run it as **your normal user** (not root) — it asks for your password when it needs it.
```sh
./install.sh
```

It shows the NEON//GRID banner and asks **yes/no before each step** (Enter = yes):

| Step | What happens |
|---|---|
| 1/5 Packages | `pkg` packages (Hyprland, waybar, GPU driver, apps…) |
| 2/5 System setup | `os/freebsd/setup.sh`: seatd, D-Bus, GPU driver, **ly** login screen, timezone menu, sysctls, Wi‑Fi menu support. **Needs a reboot** |
| 3/5 Link configs | Links each config folder into `~/.config` — **your existing configs are kept** as `*.bak-<date>` |
| 4/5 Session & extras | Adds “Hyprland (NEON//GRID)” to the login screen, generates wallpapers, NumLock on, offers zsh as your shell |
| 5/5 Wallpaper-Bank | Optional ~1 GB wallpaper download (skip with `n`) |

Installer options:

| Option | What it does |
|---|---|
| `--dry-run` | Show what would run, change nothing |
| `--yes` | Answer yes to every step (no questions) |
| `--links-only` | Only link the configs (packages already installed) |
| `--uninstall` | Remove the links and restore your previous configs |
| `--version` | Show the installed version |

### 4. Reboot
```sh
doas reboot
```
At the **ly** login screen, choose **Hyprland (NEON//GRID)** (use ←/→ to change session),
type your password, and press Enter.

---

## First login

1. Press **`SUPER + /`** — a cheat-sheet of every shortcut. (`SUPER` is the Windows key.)
2. Press **`SUPER + Return`** to open a terminal, **`SUPER + Space`** to launch apps.
3. Press **`SUPER + W`** to choose a wallpaper.
4. Wi‑Fi: click the network icon on the bar (or press **`SUPER + I`**) and pick a network.
5. Check your machine-specific settings — see [Make it yours](#make-it-yours) (multi-GPU
   machines and 4K screens in particular).

---

## Keybinds

`SUPER` = Windows key. Full list on screen with **`SUPER + /`** (source: [`hypr/keybinds.txt`](hypr/keybinds.txt)).

| Apps | | Windows | |
|---|---|---|---|
| `SUPER + Return` | Terminal | `SUPER + Q` | Close window |
| `SUPER + Space` | App launcher | `SUPER + F` | Fullscreen |
| `SUPER + E` | File manager (yazi; `Ctrl+P` prints) | `SUPER + T` | Float / tile |
| `SUPER + B` | System monitor | `SUPER + ←↑→↓` | Move focus |
| `SUPER + M` | Music (cmus) | `SUPER + SHIFT + ←↑→↓` | Swap windows |
| `SUPER + V` | Clipboard history | `SUPER + mouse drag` | Move (left) / resize (right) |
| `SUPER + N` | Notifications | `ALT + Tab` | Cycle windows (also leaves fullscreen) |
| `SUPER + A` | Audio mixer | | |
| `SUPER + I` | Wi‑Fi networks | | |

| Workspaces | | System | |
|---|---|---|---|
| `SUPER + 1…0` | Go to workspace | `SUPER + L` | Lock screen |
| `SUPER + SHIFT + 1…0` | Move window there | `SUPER + Escape` | Power menu |
| `SUPER + Tab` | Previous workspace | `SUPER + SHIFT + R` | Reload config + restart the bar |
| `SUPER + S` | Scratchpad | `Print` | Screenshot an area (annotate) |
| `SUPER + scroll` | Cycle workspaces | `SHIFT + Print` | Screenshot full screen |

Screenshots are saved in `~/Pictures/Screenshots` and copied to the clipboard.

---

## Status bar

![Bar centre: clock, weather and media controls](docs/bar-center.png)
![Bar right side: system icons, hidden-icons arrow, tray and power](docs/bar-right.png)

| Icon | Shows | Click | Right-click |
|---|---|---|---|
| 󰣇 Launcher | — | App launcher | Keybind cheat-sheet |
| Clock | Time (calendar on hover) | Switch to date | — |
| Weather | Temperature (forecast on hover) | Full forecast in a terminal | Icon menu |
| ⏮ ⏯ ⏭ + title | Now playing in any app (YouTube, VLC, cmus…); long titles scroll in their reading direction | Buttons control playback; scroll on the title = next / previous | Icon menu |
| CPU / RAM | Usage % (amber / red when high) | btop | Icon menu |
| Disk | Free space on `/` | Disk overview (duf) | Icon menu |
| CPU temp | Temperature (amber / red when hot) | — | Icon menu |
| Network | Fixed-width ↓ / ↑ speed, Wi‑Fi name on hover | **Wi‑Fi menu** | Icon menu + *Wi‑Fi networks…* |
| Volume | Volume % | Mute | Menu → open mixer, **Sound output…** (headset / speakers / HDMI) |
| Print queue | Jobs printing (hidden when idle) | Printer settings | Icon menu |
| Updates | Pending updates (✓ when up to date) | Update everything | Menu → check now |
| Keep awake | ☕ glows when the screen won't lock | Toggle | Icon menu |
| **◀ arrow** | Your hidden icons — **hover** to slide them out | — | Show / hide list + **Arrange icons** |
| Tray | Apps running in the background | App menus | App menus |
| Notifications / Power | Notification centre, power menu | Open | DND (via menu) |

### Hide icons you rarely need
**Right-click an icon** → *Move to hidden icons ◀* (one click). It moves behind the **◀ arrow**
next to the tray; **hover the arrow** and hidden icons slide out. Right-click a hidden icon →
*Keep on the bar* to bring it back. Icons that already had a right-click action (mixer,
Do Not Disturb, check for updates…) keep it in that menu. Right-click again (or press `Esc`) to
close a menu without choosing.

### Arrange icons (drag & drop)
Right-click the **◀ arrow** → **Arrange icons (drag & drop)…**

- Drag rows by the ⠿ handle — top of the list = left on the bar.
- Tick **Show** to keep an icon on the bar, untick to hide it behind the arrow.
- **Apply** saves, **Reset to default** restores the original order with everything shown.

### Update notifications
The updates icon checks every 30 minutes (`pkg`, including the base system, + Flatpak), lists the
packages on hover and sends a desktop notification when new updates appear. Click it to update in
a floating terminal. The count uses the last catalogue from `doas pkg update`.

### Wi‑Fi menu
Click the network icon (or `SUPER + I`): nearby networks with signal %, 󰌾 for secured ones and
the current one on top. Pick one, type the password, and it connects and remembers it (only the
derived key is stored, not the password). *Rescan* and *Forget a saved network…* are in the same
menu. The network you pick last gets the highest priority. It uses `wpa_cli`; the installer adds
`update_config=1` to `/etc/wpa_supplicant.conf` so new networks can be saved.

### Sound output
FreeBSD sends sound to one device at a time (`hw.snd.default_unit`). Right-click the volume
icon → *Sound output…* to switch (headset, rear / front jack, HDMI); it moves what's playing and
remembers the choice. A USB headset plugged in after login appears after logging in again.

---

## Make it yours

All configs live in `~/dotfiles` and are **linked** into `~/.config`, so edit them in either
place. Press `SUPER + SHIFT + R` after a change: it reloads Hyprland and restarts the bar.

| I want to… | Edit |
|---|---|
| Change keybinds, gaps, animations, window rules | `hypr/hyprland.lua` (and `hypr/keybinds.txt` for the cheat-sheet) |
| Set my monitor resolution / scale | `hypr/hyprland.lua` → the `hl.monitor` line (default: best mode, auto scale) |
| Change keyboard layout | `hypr/hyprland.lua` → `kb_layout = "us"` (e.g. `"us,de"`) |
| Hide or reorder bar icons | Right-click an icon, or right-click the **◀ arrow** → *Arrange icons* ([above](#status-bar)) |
| Change bar modules or colours | `waybar/config.jsonc`, `waybar/style.css` |
| Change what's specific to FreeBSD | `os/freebsd/` — `bin/` helpers, `platform.env` (`BAR_UNSUPPORTED` hides bar items this system can't show), package list |
| Set my weather city | `echo "London" > ~/.config/waybar/weather.location` (empty = detect from IP) |
| Change the lock timeout | `hypr/hypridle.conf` (`timeout = 600` seconds) |
| Add my own wallpapers | Put images in `~/Pictures/wallpapers/` (subfolders are fine) and press `SUPER + W` |

### Machine-specific settings (session.env)
`~/.config/hypr/session.env` is created on first install and is **not tracked by git**, so your
settings survive updates. Uncomment what you need, then log out and back in:

```sh
# Two GPUs (e.g. laptop iGPU + dGPU, or desktop CPU graphics + graphics card):
# use the card your monitor is plugged into. Find it with: ls -l /dev/dri/by-path
export AQ_DRM_DEVICES=/dev/dri/card1

# 4K / scaled monitor: make Steam's window the right size (match your scale)
export STEAM_FORCE_DESKTOPUI_SCALING=1.5

# Text size of older X11 apps (default: 96 × your monitor scale)
XFT_DPI=144

# Width of the scrolling song/video title (characters, default 24).
# Also raise "min-length"/"max-length" of custom/media in waybar/config.jsonc (width + 3).
export MEDIA_WIDTH=40
```

### Your bar layout
Icon order and hidden icons are saved per user in `~/.local/state/neongrid/` (`waybar-order`,
`waybar-hidden`) — not in this repo, so `git pull` never overwrites them. The bar is rebuilt from
them at login by `waybar/scripts/bar.sh apply` (run it yourself after editing those files).

### Shell aliases to know
The zsh config swaps some classic commands for modern ones: `ls`→`eza`, `cat`→`bat`,
`du`→`dust`, `df`→`duf`, `ps`→`procs`, `top`→`btop`, `vim`→`nvim`.
The original is always available with `command`, e.g. `command ps aux`.

---

## Update / uninstall

**Update**
```sh
cd ~/dotfiles && git pull
```
Configs are links, so changes apply right away (press `SUPER + SHIFT + R`). Read the
[changelog](CHANGELOG.md) entry first if the **major** version changed. If the package list
changed, run `./install.sh` again and answer yes to step 1 only.

**Uninstall** — remove the links and put your old configs back:
```sh
cd ~/dotfiles && ./install.sh --uninstall
```
Installed packages stay; remove them with `doas pkg delete …` if you want.

### Moving from the combined repo
The old `hyperland-Arch-FreeBSD-Dotfiles` repo is archived (read-only); this repo continues it
for FreeBSD only, from version 2.3.0. To switch, clone this repo and re-link — your bar layout,
`session.env` and wallpapers are kept:
```sh
mv ~/dotfiles ~/dotfiles-old
git clone https://github.com/malhejaily/neongrid-hyprland-freebsd.git ~/dotfiles
cd ~/dotfiles && ./install.sh --links-only
rm -rf ~/dotfiles-old          # once everything works
```

---

## Versions & changelog

Every release has a version number (`MAJOR.MINOR.PATCH`) and a matching git tag. What changed in
each version — and what to expect when you update — is in **[CHANGELOG.md](CHANGELOG.md)**.

| Version change | Meaning | What you do |
|---|---|---|
| **PATCH** (2.3.0 → 2.3.1) | Fixes only | `git pull` |
| **MINOR** (2.3 → 2.4) | New features, nothing breaks | `git pull`, then log out and in |
| **MAJOR** (2.x → 3.0) | Something needs your action | Read the changelog entry first |

```sh
cd ~/dotfiles
./install.sh --version          # the version you have
git fetch --tags && git tag     # all released versions
git checkout v2.3.0             # use a specific version …
git checkout main               # … or go back to the latest
```

To hear about new versions, click **Watch → Custom → Releases** on the GitHub page.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Black screen or Hyprland won't start on a PC with two GPUs | Set `AQ_DRM_DEVICES` in `~/.config/hypr/session.env` to the card your monitor uses ([above](#machine-specific-settings-sessionenv)) |
| “Hyprland (NEON//GRID)” missing at login | Run `./install.sh` and answer yes to step 4 |
| Black screen after the first reboot | The GPU driver didn't load: check `kld_list` in `/etc/rc.conf` and `kldstat \| grep amdgpu` |
| Games or Steam look tiny on a 4K screen | Set `STEAM_FORCE_DESKTOPUI_SCALING` in `session.env`; games already render at native resolution |
| Weather shows `--` | No internet yet, or set your city in `~/.config/waybar/weather.location` |
| Updates icon shows `?` | The check failed (usually no internet yet); right-click it → check now |
| A config error banner appears at the top | Check it with `Hyprland --verify-config`; your last edit to `hypr/hyprland.lua` is usually the cause |
| See logs | `/var/log/messages`; Hyprland: `hyprctl rollinglog` |

### FreeBSD notes
- **GPU firmware:** `drm-kmod` pulls firmware for *every* GPU (~190 packages). After the first
  boot, keep only what `kldstat | grep amdgpu_` shows is loaded and remove the
  `drm-kmod` / `gpu-firmware-kmod` metaports.
- **Sleep is off by default**, because some AMD GPUs fail to resume from sleep on FreeBSD. To keep
  sleep: `DISABLE_SLEEP=0 ./install.sh`.
- **Wi‑Fi bands:** FreeBSD's Wi‑Fi drivers may not see 6 GHz and some 5 GHz channels — if a phone
  hotspot doesn't appear, switch the hotspot to 2.4 GHz.
- **Timezone:** pick it from the menu, or skip the menu with `TZONE=Europe/London ./install.sh`.
- **Security:** `doas` asks for your password, except for `shutdown` (so the power menu can
  reboot / power off). That rule is in `/usr/local/etc/doas.conf`.
  `doas pkg upgrade` updates **both** the base system and packages; `pkg audit -F` lists known
  vulnerabilities.

---

## Repository layout

```
install.sh              interactive installer
VERSION, CHANGELOG.md   current version and what changed in each release
docs/                   screenshots used in this README
os/freebsd/           everything specific to FreeBSD:
  packages.txt            package list
  install-packages.sh     installs that list
  setup.sh                system setup: login screen, services
  platform.env            bar items this system can't provide, session folder
  bin/                    small helpers used by the bar, power menu and autostart
                        install.sh links it to ~/.config/neongrid/os; the configs below
                        only call ~/.config/neongrid/os/bin/…
hypr/                   Hyprland config, lock/idle, scripts (wallpapers, screenshots, power…)
waybar/ wofi/ swaync/   bar, launcher, notifications (+ waybar scripts)
wlogout/ foot/ zsh/ starship/ yazi/ btop/ cava/ fastfetch/   app configs
bin/ session/           Hyprland launcher + login-screen entry
```

---

## License

**GPL-3.0-or-later** — see [LICENSE](LICENSE). You may use, change and share these dotfiles; if you
share a modified version, it must stay under the GPL and include its source.

Wallpapers downloaded by `get-wallpaper-bank.sh` belong to their respective artists and are not
part of this repository.
