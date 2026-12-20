echo "Install Kimi coding agent mise wrapper"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]] && flakeos-cmd-missing kimi; then
  flakeos-mise-install npm:@moonshot-ai/kimi-code kimi
fi
