echo "Enable Panel Self Refresh on the Microsoft Surface Pro 11 OLED"

# See install/hardware/microsoft/fix-surface-pro-11-boot.sh. Adds
# msm.psr_enabled=1 to the surface-pro-11 boot drop-in and rebuilds the boot
# image once per machine.
rebuild_marker="${FLAKEOS_LIMINE_REBUILD_MARKER:-/var/lib/flakeos/migrations/1795809357}"

soc_id=/sys/devices/soc0/soc_id

# The SoC check keeps out an LCD (X Plus, SoC 615) install still running the
# OLED tree before the reboot that moves it to its own.
if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match-device-tree microsoft,denali-oled ||
  [[ ! -r $soc_id || $(<"$soc_id") == "615" ]]; then
  exit 0
fi

sudo env PATH="$PATH" FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail -c '
  source "$FLAKEOS_PATH/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
'

if [[ ! -e $rebuild_marker ]]; then
  if ! sudo flakeos-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run flakeos-migrate again before rebooting." >&2
    exit 1
  fi

  sudo install -Dm644 /dev/null "$rebuild_marker"
  flakeos-state set reboot-required
fi
