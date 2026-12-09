#!/bin/sh
# NEON//GRID — FreeBSD system setup (run once as root: doas sh os/freebsd/setup.sh USER)
# Idempotent. Tested on FreeBSD 15.1 (pkgbase) with AMD GPU (amdgpu).
set -e
U=${1:-${DOAS_USER:-$SUDO_USER}}
[ -n "$U" ] || { echo "usage: $0 <username>"; exit 1; }

# Timezone: TZONE=Region/City doas sh setup.sh USER (or pick from the menu)
if [ -n "$TZONE" ]; then tzsetup "$TZONE"; else tzsetup || true; fi   # empty TZONE = interactive menu

# Services & kernel modules
sysrc dbus_enable=YES seatd_enable=YES
sysrc kld_list+=amdgpu kld_list+=amdtemp      # GPU driver + AMD CPU temperature sensor
pw groupmod video -m "$U"                       # GPU/input access via seatd

# Sysctls
add() { grep -q "^${1%%=*}=" /etc/sysctl.conf && sed -i '' "s|^${1%%=*}=.*|$1|" /etc/sysctl.conf || echo "$1" >> /etc/sysctl.conf; sysctl "$1" >/dev/null; }
# Installer "hardening" hides processes between users; desktop services (polkit) need to see them
add security.bsd.see_other_uids=1
add security.bsd.see_other_gids=1
# Sleep OFF by default: some AMD GPUs fail to resume from S3 on FreeBSD (DISABLE_SLEEP=0 keeps it)
[ "${DISABLE_SLEEP:-1}" = 1 ] && { add hw.acpi.suspend_state=NONE; add hw.acpi.sleep_button_state=NONE; }

# Wi-Fi menu (wifi-menu): lets wheel users save new networks through wpa_cli
WPA=/etc/wpa_supplicant.conf
if [ -f $WPA ] && ! grep -q '^update_config=1' $WPA; then
  grep -q '^ctrl_interface=' $WPA || sed -i '' '1i\
ctrl_interface=/var/run/wpa_supplicant
' $WPA
  sed -i '' '/^ctrl_interface=/a\
ctrl_interface_group=wheel\
update_config=1
' $WPA
  # takes effect at the next boot (a live `wpa_cli reconfigure` can drop some Wi-Fi drivers off the network)
fi

# ly login screen on ttyv1
grep -q '^Ly:' /etc/gettytab || printf '\nLy:\\\n\t:lo=/usr/local/bin/ly_wrapper:\\\n\t:al=root:\n' >> /etc/gettytab
sed -i '' 's|^ttyv1[[:space:]].*|ttyv1\t"/usr/libexec/getty Ly"\t\txterm\ton secure|' /etc/ttys
LY=/usr/local/etc/ly/config.ini
sed -i '' -e 's/^animation = .*/animation = matrix/' -e 's/^bigclock = .*/bigclock = en/' \
          -e 's|^waylandsessions = .*|waylandsessions = /usr/local/etc/ly/wayland-sessions|' $LY
mkdir -p /usr/local/etc/ly/wayland-sessions
DOT=$(cd "$(dirname "$0")/../.." && pwd)
install -m 644 "$DOT/session/hyprland-neon.desktop" /usr/local/etc/ly/wayland-sessions/
install -m 755 "$DOT/bin/hyprland-session" /usr/local/bin/hyprland-session

# doas: wheel may use it with a password; only `shutdown` (power menu reboot/power-off) needs none
DC=/usr/local/etc/doas.conf
grep -q '^permit .*:wheel *$' $DC 2>/dev/null || echo 'permit persist :wheel' >> $DC
grep -q 'cmd shutdown' $DC 2>/dev/null || echo 'permit nopass :wheel as root cmd shutdown' >> $DC
pw groupmod wheel -m "$U"

echo "System configured. Reboot, then run ./install.sh as $U."
