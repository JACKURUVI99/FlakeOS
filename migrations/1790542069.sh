echo "Install Hype, the Markdown presentation app"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-pkg-add hype
fi
