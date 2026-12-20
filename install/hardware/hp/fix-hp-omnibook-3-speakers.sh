# Speakers, headset and microphones for the HP OmniBook 3 (Snapdragon X
# X1-26-100).
#
# The sound card asks for a board-named topology that linux-firmware doesn't
# carry, so without the package it never registers and there is no speaker or
# microphone. alsa-ucm-conf's ThinkPad T14s profile already matches it.
#
# The OmniBook 3 16-ct0 (Snapdragon C1) shares the product name but not the
# sound card; fix-hp-omnibook-3-16-ct0-speakers.sh covers it.

if flakeos-hw-aarch64-qualcomm && flakeos-hw-match "OmniBook 3 Laptop" &&
  ! flakeos-hw-match-device-tree hp,omnibook-3-16-ct0; then
  FLAKEOS_PKG_DEFER=1 flakeos-pkg-add hp-omnibook-3-audio
fi
