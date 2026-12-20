echo "Install Flowtunes, endless music in the genre you pick"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-pkg-add flowtunes
fi
