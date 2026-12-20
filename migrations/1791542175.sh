echo "Install Gliff, the Hyprland remote desktop over SSH"

# Gliff has no aarch64 build (install/flakeos-x86_64-only.packages).
if flakeos-hw-x86; then
  flakeos-pkg-add gliff
fi
