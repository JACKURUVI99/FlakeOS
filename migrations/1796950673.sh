echo "Hold CX at minimum operating level during sleep on the ASUS Zenbook 14 (UX3480QA)"

# See install/hardware/asus/fix-asus-zenbook-14-ux3480qa-boot.sh. Stage only
# the kernel command line drop-in and rebuild the boot image without rewriting
# /etc/systemd/sleep.conf.d/zenbook-14-ux3480qa.conf, so any owner who switched
# to s2idle to avoid #21444 hard resets keeps their setting untouched. The done
# marker goes down after the rebuild: a failed rebuild leaves this pending and
# the next run retries both. The marker is machine-wide, so a second user's run
# does nothing.
done_marker=/var/lib/flakeos/migrations/1796950673-done

if [[ -e $done_marker ]] || ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match "UX3480QA"; then
  exit 0
fi

sudo flakeos-boot-cmdline set zenbook-14-ux3480qa qcom_aoss.prevent_cx_collapse=1

if ! sudo flakeos-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run flakeos-migrate again before rebooting." >&2
  exit 1
fi

flakeos-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
