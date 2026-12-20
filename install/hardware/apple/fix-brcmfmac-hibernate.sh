if flakeos-hw-match '^MacBookPro12,1$' && flakeos-hw-pci 14e4:43ba; then
  # Every sleep that writes a hibernation image saves the driver's state, so each is guarded.
  for unit in systemd-hibernate systemd-hybrid-sleep systemd-suspend-then-hibernate; do
    sudo install -Dm644 "$FLAKEOS_PATH/default/systemd/system/flakeos-brcmfmac-hibernate.conf" \
      "/etc/systemd/system/$unit.service.d/flakeos-brcmfmac.conf"
  done
  sudo systemctl daemon-reload
fi
