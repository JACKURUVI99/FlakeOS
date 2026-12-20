echo "Hold the ASUS Zenbook A16 (UX3607OA) NVMe link at PCIe Gen3 so the disk stops dropping off under load"

# See install/hardware/asus/fix-asus-zenbook-a16-nvme.sh. Rerunning the leaf
# rewrites the same unit, so another user having applied it already is harmless.
if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match "UX3607OA"; then
  exit 0
fi

sudo env PATH="$PATH" FLAKEOS_PATH="$FLAKEOS_PATH" bash -euo pipefail -c '
  source "$FLAKEOS_PATH/install/hardware/asus/fix-asus-zenbook-a16-nvme.sh"
'
sudo systemctl start flakeos-zenbook-a16-nvme-gen3.service
