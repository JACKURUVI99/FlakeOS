echo "Install flakeos-boot-secure for opt-in UEFI Secure Boot"

# flakeos-boot-secure has no aarch64 build (install/flakeos-x86_64-only.packages).
if flakeos-hw-x86; then
  flakeos-pkg-add flakeos-boot-secure
fi
