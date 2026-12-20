echo "Give Snapdragon power profiles a CPU frequency floor for bursty work"

# See bin/flakeos-powerprofiles-floor. Another user's run has already enabled
# the service, so it is only started.
if ! flakeos-hw-aarch64-qualcomm; then
  exit 0
fi

if [[ ! -e /etc/systemd/system/flakeos-powerprofiles-floor.service ]]; then
  sudo env PATH="$PATH" FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail -c '
    source "$FLAKEOS_PATH/install/hardware/qualcomm/powerprofiles-floor.sh"
  '
fi

sudo systemctl start flakeos-powerprofiles-floor.service
