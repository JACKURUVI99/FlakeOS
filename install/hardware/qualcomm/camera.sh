# Snapdragon cameras run through libcamera, which apps reach through
# PipeWire's libcamera backend.

if flakeos-hw-aarch64-qualcomm; then
  flakeos-pkg-add pipewire-libcamera
fi
