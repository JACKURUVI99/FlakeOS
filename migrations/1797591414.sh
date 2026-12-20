echo "Disable spurious PCIe Wi-Fi and ADSP GLINK sleep wakeups on Qualcomm Snapdragon machines"

if ! flakeos-hw-aarch64-qualcomm; then
  exit 0
fi

rules_file="/etc/udev/rules.d/90-flakeos-qualcomm-sleep-wakeups.rules"
if [[ -f $rules_file ]] &&
  grep -qF 'ATTR{vendor}=="0x17cb"' "$rules_file" &&
  grep -qF 'ATTR{device/rpmsg_name}=="lpass"' "$rules_file"; then
  exit 0
fi

sudo env PATH="$PATH" FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail -c '
  source "$FLAKEOS_PATH/install/hardware/qualcomm/sleep-wakeups.sh"
'
