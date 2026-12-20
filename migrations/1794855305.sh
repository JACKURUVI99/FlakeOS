echo "Let AMD GPUs map all of RAM but 8 GiB, not half"

# See flakeos-apply-gpu-memory. The cap is a kernel option, so it takes a
# boot image rebuild and applies from the next boot. A machine-wide marker,
# written only after the rebuild, records that this one is done, so a retry
# after a failed rebuild writes and rebuilds again and a second user's run
# does nothing.
done_marker=/var/lib/flakeos/migrations/1794855305-done
if [[ -e $done_marker ]]; then
  exit 0
fi

sudo env PATH="$PATH" flakeos-apply-gpu-memory || exit 1

# No AMD GPU, or 16 GB or less where the kernel's default is as high.
if [[ -z $(flakeos-boot-cmdline get amd-gpu-memory) ]]; then
  exit 0
fi

if ! sudo flakeos-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run flakeos-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$done_marker"
flakeos-state set reboot-required
