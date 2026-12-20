echo "Install hey (hey-cli) via mise wrapper"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-mise-install github:basecamp/hey-cli hey
fi
