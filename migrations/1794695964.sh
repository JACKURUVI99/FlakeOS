echo "Show the disk unlock prompt on the ASUS Vivobook S 16 (S3607QA, Snapdragon X)"

# See install/hardware/asus/fix-asus-vivobook-s16-boot.sh.
rebuild_marker="${FLAKEOS_LIMINE_REBUILD_MARKER:-/var/lib/flakeos/migrations/1794695964}"

if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match "S3607QA"; then
  exit 0
fi

sudo env PATH="$PATH" FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail -c '
  source "$FLAKEOS_PATH/install/hardware/asus/fix-asus-vivobook-s16-boot.sh"
'

# A marker records the machine-wide rebuild: another user's run must not repeat
# it, while a missing marker still retries an interrupted rebuild.
if [[ ! -e $rebuild_marker ]]; then
  rebuild_log=$(mktemp)
  trap 'rm -f "$rebuild_log"' EXIT
  sudo limine-mkinitcpio 2>&1 | tee "$rebuild_log"

  # limine-mkinitcpio reports a kernel it could not rebuild and still exits 0.
  # That image lacks the display drivers, so the migration stays pending.
  if grep -q 'mkinitcpio failed for kernel' "$rebuild_log"; then
    echo "A boot image was not rebuilt. Fix the error above, then run flakeos-migrate again before rebooting." >&2
    exit 1
  fi

  sudo install -Dm644 /dev/null "$rebuild_marker"
  flakeos-state set reboot-required
fi
