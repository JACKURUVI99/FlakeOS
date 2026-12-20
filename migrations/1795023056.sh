echo "Install Fantasi, the image maker"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-pkg-add fantasi
fi
