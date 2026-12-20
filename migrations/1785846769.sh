echo "Install default coding agent mise wrappers"

if [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-mise-install github:can1357/oh-my-pi omp
  flakeos-mise-install npm:@xai-official/grok grok
  flakeos-mise-install crush
elif [[ -f $HOME/.local/bin/omp ]] && grep -Eq 'mise use -g .*"oh-my-pi"' "$HOME/.local/bin/omp"; then
  rm -f "$HOME/.local/bin/omp"
fi
