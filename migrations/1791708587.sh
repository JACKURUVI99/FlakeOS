echo "Install Signed, the PDF signing app"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-pkg-add signed
fi
