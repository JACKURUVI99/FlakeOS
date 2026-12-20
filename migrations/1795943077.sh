echo "Install the Tiny background and boot entry"

# Tiny shows its background with flakeos-tiny-background, now a base
# package, so it works offline. A checkout can run ahead of the package.
if ! pacman -Si flakeos-tiny-background &>/dev/null; then
  echo "Waiting for the flakeos-tiny-background package to reach the repository" >&2
  exit 75
fi

flakeos-pkg-add flakeos-tiny-background

# Publish the Tiny FlakeOS systemd-boot entry right away rather than waiting
# for the next snapshot or kernel update.
if flakeos-boot-backend --managed 2>/dev/null | grep -qx 'systemd-boot' &&
  ! grep -q "^flakeos-tiny"$'\t' /var/lib/flakeos/boot/entries 2>/dev/null; then
  sudo flakeos-boot-sync sync
fi
