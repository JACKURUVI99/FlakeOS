echo "Install basecamp (basecamp-cli) via mise wrapper"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-mise-install github:basecamp/basecamp-cli basecamp
fi
