echo "Give the HP OmniBook 3 16-ct0 (Snapdragon C1) working speakers, headset and microphones"

# See install/hardware/hp/fix-hp-omnibook-3-16-ct0-speakers.sh. 1794675791
# matched this model by its product name and installed the X1 OmniBook 3's
# package, whose topology its sound card never asks for.
if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match-device-tree hp,omnibook-3-16-ct0; then
  exit 0
fi

if flakeos-pkg-missing hp-omnibook-3-16-ct0-audio; then
  # Record the reboot before an interrupted install can leave the package present.
  flakeos-state set reboot-required
  flakeos-pkg-add hp-omnibook-3-16-ct0-audio
fi

flakeos-pkg-drop hp-omnibook-3-audio
