echo "Normalize Snapper snapshot services"

FLAKEOS_PATH="${FLAKEOS_PATH:-/usr/share/flakeos}"
snapper_config_script=/usr/share/flakeos/install/config/snapper.sh
if [[ ! -f $snapper_config_script ]]; then
  snapper_config_script="$FLAKEOS_PATH/install/config/snapper.sh"
fi

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

unit_enabled() {
  systemctl is-enabled --quiet "$1" >/dev/null 2>&1
}

unit_active() {
  systemctl is-active --quiet "$1" >/dev/null 2>&1
}

needs_repair=0
snapper_root_config="${FLAKEOS_SNAPPER_ROOT_CONFIG:-/etc/snapper/configs/root}"

[[ -f $snapper_root_config ]] || needs_repair=1

if ! unit_enabled snapper-cleanup.timer || ! unit_active snapper-cleanup.timer; then
  needs_repair=1
fi

# Mirror install/config/snapper.sh, which only enables limine-snapper-sync.service
# when the active boot backend is limine.
if [[ $(flakeos-boot-backend 2>/dev/null || true) == "limine" ]]; then
  if ! unit_enabled limine-snapper-sync.service || ! unit_active limine-snapper-sync.service; then
    needs_repair=1
  fi
fi

(( needs_repair )) || exit 0

as_root env FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail "$snapper_config_script"
