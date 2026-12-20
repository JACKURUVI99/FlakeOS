echo "Install Muse Code via mise wrapper"

if flakeos-cmd-missing muse && [[ ! -f $HOME/.local/state/flakeos/preinstalls-removed ]]; then
  flakeos-mise-install "http:muse[url=https://api.meta.ai/muse-launcher.sh,bin=muse,version_list_url=https://api.meta.ai/muse-code/channels/muse-stable,version_json_path=.version]" muse
fi
