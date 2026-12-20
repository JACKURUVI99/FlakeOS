if true; then
  cat <<-EOF | sudo tee /etc/flakeos/indented.conf >/dev/null
	helper=$HOME/.local/share/flakeos/bin/flakeos-agent
	EOF
fi
