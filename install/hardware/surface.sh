# The Marvell Wi-Fi firmware is for x86 Surfaces only; Snapdragon Surfaces use Qualcomm Wi-Fi.
if flakeos-hw-surface && flakeos-hw-x86; then
  FLAKEOS_PKG_DEFER=1 flakeos-pkg-add linux-firmware-marvell
fi
