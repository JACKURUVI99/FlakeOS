mask=$((1 << bits))

cat >/etc/flakeos/agent.conf <<EOF
helper=$HOME/.local/share/flakeos/bin/flakeos-agent
EOF
