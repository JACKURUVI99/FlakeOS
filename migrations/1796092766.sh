echo "Enable the ASUS Zenbook A14 (UX3407NA) front camera relay and tuning"

if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

if flakeos-pkg-missing asus-zenbook-a14-ux3407na-support; then
  if ! pacman -Si asus-zenbook-a14-ux3407na-support >/dev/null 2>&1; then
    echo "Waiting for asus-zenbook-a14-ux3407na-support to land in the repository"
    exit 75
  fi

  flakeos-pkg-add asus-zenbook-a14-ux3407na-support
  sudo modprobe v4l2loopback || true
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger --subsystem-match=dma_heap || true
  flakeos-state set reboot-required
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  echo "Waiting for the ASUS Zenbook A14 front camera device-tree node after reboot"
  flakeos-state set reboot-required
  exit 75
fi

if ! flakeos-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: flakeos camera tuning on" >&2
  exit 1
fi
