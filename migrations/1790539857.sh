echo "Install Monologue, the webcam recorder"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-pkg-add monologue
fi
