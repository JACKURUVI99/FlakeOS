cat <<'EOF' | sudo tee /etc/udev/rules.d/99-flakeos.rules >/dev/null
SUBSYSTEM=="power_supply", RUN+="/usr/bin/flakeos-powerprofiles-set $HOME"
EOF

cat <<"XML" | sudo tee /etc/flakeos/agent.xml >/dev/null
<config path="$HOME/.local/share/flakeos" />
XML
