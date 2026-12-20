# Front camera support for the ASUS Zenbook A14 X2 (UX3407NA, Snapdragon X2 Elite / Glymur).
#
# Installs asus-zenbook-a14-ux3407na-support for the system plumbing (v4l2loopback
# module config, dma_heap and IR emitter udev rules, and WirePlumber rules hiding
# raw CAMSS and IR nodes). The webcam relay and image tunings run in userland via
# flakeos-camera-tuning (started at first-run).

if flakeos-hw-aarch64-qualcomm && flakeos-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  if [[ ${FLAKEOS_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    flakeos-pkg-add asus-zenbook-a14-ux3407na-support

    # An image's first boot runs this after boot loaded modules and finishes
    # without rebooting, so load v4l2loopback now for flakeos-camera-tuning.
    if flakeos-pkg-present asus-zenbook-a14-ux3407na-support; then
      sudo modprobe v4l2loopback || true
      sudo udevadm control --reload-rules || true
      sudo udevadm trigger --subsystem-match=dma_heap || true
    fi
  else
    FLAKEOS_PKG_DEFER=1 flakeos-pkg-add asus-zenbook-a14-ux3407na-support
  fi
fi
