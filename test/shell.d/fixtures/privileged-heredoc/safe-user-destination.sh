mkdir -p ~/.config/flakeos

cat >~/.config/flakeos/agent.conf <<EOF
helper=$HOME/.local/share/flakeos/bin/flakeos-agent
EOF

cat >"$HOME/.local/bin/flakeos-shim" <<EOF
exec "$FLAKEOS_PATH/bin/flakeos-agent" "$@"
EOF
