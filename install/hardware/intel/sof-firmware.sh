# Install Sound Open Firmware for Intel audio DSPs. The sof-audio-pci-intel-*
# driver family requires this firmware; without it PipeWire exposes only a
# Dummy Output sink.

if flakeos-hw-intel-sof; then
  FLAKEOS_PKG_DEFER=1 flakeos-pkg-add sof-firmware
fi
