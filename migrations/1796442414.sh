echo "Install flakeos-boot-secure for opt-in UEFI Secure Boot on aarch64"

# Non-Apple aarch64 platforms boot linux-flakeos and use UEFI Secure Boot with
# linux-flakeos-efi-signed; Apple Silicon boots linux-aurora via flakeos-mac-boot.
if flakeos-hw-aarch64 && ! flakeos-hw-aarch64-apple; then
  flakeos-pkg-add flakeos-boot-secure
fi
