# Install MIPI camera support for Intel IPU7 hardware

if grep -q "OVTI08F4" /sys/bus/acpi/devices/*/hid 2>/dev/null; then
  _ipu7_sole_linux_flakeos() {
    local found=0 pkgbase
    flakeos-hw-x86 && flakeos-pkg-present linux-flakeos || return 1
    for pkgbase in /usr/lib/modules/*/pkgbase; do
      [[ -f $pkgbase ]] || continue
      [[ $(<"$pkgbase") == "linux-flakeos" ]] || return 1
      found=1
    done
    (( found ))
  }

  if _ipu7_sole_linux_flakeos; then
    ipu7_pkg=linux-flakeos-ipu7
    v4l2_pkg=linux-flakeos-v4l2loopback
    flakeos-pkg-present intel-ipu7-drivers-dkms && ipu7_pkg=intel-ipu7-drivers-dkms
    flakeos-pkg-present v4l2loopback-dkms && v4l2_pkg=v4l2loopback-dkms
  else
    ipu7_pkg=intel-ipu7-drivers-dkms
    v4l2_pkg=v4l2loopback-dkms
  fi

  FLAKEOS_PKG_DEFER=1 flakeos-pkg-add "$ipu7_pkg" "$v4l2_pkg" intel-ipu7-camera

  if [[ -z ${FLAKEOS_INSTALL_USER:-} ]]; then
    mkdir -p /var/lib/flakeos/provisioning
    grep -qxF video /var/lib/flakeos/provisioning/groups 2>/dev/null || echo video >>/var/lib/flakeos/provisioning/groups
  fi
fi
