# The NVIDIA N1x laptop's on-package GPU (10de:2e06) is handled by
# install/hardware/n1x.sh: whether the GPU may drive the panel depends on the
# system firmware and on the DKMS build, and there are no 32-bit libraries.
if flakeos-hw-aarch64-n1x; then
  echo "NVIDIA N1x platform detected; GPU driver policy is owned by hardware/n1x.sh"
elif flakeos-hw-nvidia; then
  # No 32-bit libraries here. Only Steam and the other game launchers run
  # 32-bit code, and their installers add the driver's
  # (flakeos-install-gaming-gpu-lib32). Installed with the driver, they and
  # the multilib packages they pull in were 305 MB of the ISO's offline
  # mirror, for every machine.
  has_gsp=0
  if flakeos-hw-nvidia-gsp; then
    has_gsp=1
    PACKAGES=(linux-flakeos-nvidia-open nvidia-utils libva-nvidia-driver)
  elif flakeos-hw-nvidia-without-gsp && flakeos-hw-x86; then
    installed_r580=()
    for pkg in nvidia-580xx-dkms linux-flakeos-nvidia-580xx linux-flakeos-eevdf-nvidia-580xx linux-flakeos-muqss-nvidia-580xx; do
      if flakeos-pkg-present "$pkg"; then
        installed_r580+=("$pkg")
      fi
    done
    if (( ${#installed_r580[@]} )); then
      PACKAGES=("${installed_r580[@]}" nvidia-580xx-utils)
    elif flakeos-pkg-present linux-flakeos &&
      [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-flakeos" ]]; then
      PACKAGES=(linux-flakeos-nvidia-580xx nvidia-580xx-utils)
    else
      PACKAGES=(nvidia-580xx-dkms nvidia-580xx-utils)
    fi
  fi

  # Bail if no supported GPU
  if [[ -z ${PACKAGES+x} ]]; then
    echo "No compatible driver for your NVIDIA GPU. See: https://wiki.archlinux.org/title/NVIDIA"
    exit 0
  fi

  # Local models run in Podman, which reaches the GPU through the CDI spec the
  # container toolkit writes.
  PACKAGES+=(nvidia-container-toolkit)

  FLAKEOS_PKG_DEFER=1 flakeos-pkg-add "${PACKAGES[@]}"

  # Dynamic Boost raises mobile RTX power ceilings above the firmware fallback
  # (e.g. 95 W -> 175 W); NVDA0820 is the ACPI NVPCF device it talks to, so
  # gating on it keeps nvidia-powerd off desktops and unsupported laptops.
  if (( has_gsp )) && flakeos-battery-present &&
    compgen -G "/sys/bus/acpi/devices/NVDA0820:*" >/dev/null; then
    if [[ -n ${FLAKEOS_PKG_QUEUE_FILE:-} && -n ${FLAKEOS_SERVICE_QUEUE_FILE:-} ]]; then
      printf '%s\n' nvidia-powerd.service >>"$FLAKEOS_SERVICE_QUEUE_FILE"
    else
      systemctl enable nvidia-powerd.service
    fi
  fi

  # Per-session Hyprland NVIDIA env vars are handled by default/hypr/nvidia.lua.

  # Configure modprobe for early KMS
  mkdir -p /etc/modprobe.d
  cat > /etc/modprobe.d/nvidia.conf <<'EOF'
options nvidia_drm modeset=1
EOF

  # Configure mkinitcpio for early loading
  mkdir -p /etc/mkinitcpio.conf.d
  cat > /etc/mkinitcpio.conf.d/nvidia.conf <<'EOF'
MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)
EOF
fi
