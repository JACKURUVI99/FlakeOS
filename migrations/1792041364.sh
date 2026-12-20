echo "Install Gliff on aarch64, now that FlakeOS's repositories build it there"

if flakeos-hw-aarch64; then
  flakeos-pkg-add gliff
fi
