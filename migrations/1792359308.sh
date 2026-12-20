echo "Let Chromium use the cameras of Snapdragon laptops through PipeWire"

if flakeos-hw-aarch64-qualcomm; then
  source "$FLAKEOS_PATH/install/hardware/qualcomm/camera.sh"
  flakeos-install-camera

  echo "Log out and back in to load the PipeWire camera backend."
fi
